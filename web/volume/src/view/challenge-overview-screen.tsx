import * as React from 'react';

import { getChallengeOverview } from '../rest';
import * as Rest from '../rest';
import CategoryView from './challenge-overview/category-view';

// type IEntry = Rest.ChallengeOverview.IEntry;
// type IChallenge = Rest.ChallengeOverview.IChallenge;
type ICategory = Rest.ChallengeOverview.ICategory;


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
            return this.renderOverview(overview);
        }
    }

    private renderOverview(overview : ICategory) : JSX.Element
    {
        const children = overview.children.toArray().map( ([name, child]) => {
            return <CategoryView name={name} category={child as ICategory} />
        });

        return <div className="challenge-overview-screen">{children}</div>;
    }
}
