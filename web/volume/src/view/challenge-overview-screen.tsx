import * as React from 'react';

import { getChallengeOverview } from '../rest';
import * as Rest from '../rest';


type IEntry = Rest.ChallengeOverview.IEntry;
type ICategory = Rest.ChallengeOverview.ICategory;
type IChallenge = Rest.ChallengeOverview.IChallenge;


interface IProps
{
}

interface IState
{
    overview : ICategory | null;
}


export default class ChallengeOverviewScreen extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { overview: null };
    }

    componentDidMount() : void
    {
        this.fetchData(); 
    }

    private async fetchData() : Promise<void>
    {
        const overview = await getChallengeOverview();
        
        this.setState( { overview} );
    }

    render() : JSX.Element
    {
        const overview = this.state.overview;

        console.log(overview);

        if ( !overview )
        {
            return <p>Loading</p>;
        }
        else
        {
            return <ul>{this.renderCategory(overview)}</ul>;
        }
    }

    private renderCategory(category : ICategory) : JSX.Element
    {
        console.log(category.children.toArray());

        const children = category.children.toArray().map( ([_name, child]) => {
            return this.renderEntry(child);
        } );
        
        return <li><ul>{children}</ul></li>;
    }

    private renderChallenge(challenge : IChallenge) : JSX.Element
    {
        return <li key={challenge.path.join('/')}>{challenge.path.join('/')}</li>;
    }

    private renderEntry(entry : IEntry) : JSX.Element
    {
        if ( entry.isCategory() )
        {
            return this.renderCategory(entry);
        }
        else
        {
            return this.renderChallenge(entry as IChallenge);
        }
    }
}
