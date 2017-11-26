import * as React from 'react';

import { getChallengeOverview } from '../../rest';
import * as Rest from '../../rest';
import CategoryView from './category-view';

type ICategory = Rest.ChallengeOverview.ICategory;


interface IProps
{
}

interface IState
{
    overview : ICategory | null;
}


export default class ChallengeOverview extends React.Component<IProps, IState>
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

        if ( !overview )
        {
            return <p>Loading</p>;
        }
        else
        {
            const children = overview.children.toArray().map( ([name, child]) => {
                return <CategoryView key={name} name={name} category={child as ICategory} />
            });
    
            return (
                <section className="challenge-overview">
                    <header>
                        <h1>Challenges</h1>
                    </header>
                    {children}
                </section>
            );
        }
    }
}
