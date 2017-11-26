import * as React from 'react';
import * as Immutable from 'immutable';

import * as Rest from '../../rest';
import ChallengeTableView from './challenge-table-view';

type IEntry = Rest.ChallengeOverview.IEntry;
type IChallenge = Rest.ChallengeOverview.IChallenge;
type ICategory = Rest.ChallengeOverview.ICategory;


interface IProps
{
    name : string;
    category : ICategory;
}

interface IState
{

}


export default class SubcategoryView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { };
    }

    render() : JSX.Element
    {
        const { categories, challenges } = this.separateCategoriesFromChallenges(this.props.category.children);

        if ( !categories.isEmpty() )
        {
            console.log("Error: subsubcategories not supported");
        }

        return (
            <section className="subcategory">
                <header>
                    <h1>{this.props.name}</h1>
                </header>
                <ChallengeTableView challenges={Immutable.List(challenges.values())} />
            </section>
        );
    }

    private separateCategoriesFromChallenges(entries : Immutable.Map<string, IEntry>) : { categories : Immutable.Map<string, ICategory>, challenges : Immutable.Map<string, IChallenge> }
    {
        const categories = entries.filter( (entry) => entry.isCategory() ).map( (entry) => entry as ICategory );
        const challenges = entries.filter( (entry) => !entry.isCategory() ).map( (entry) => entry as IChallenge );

        return { categories, challenges };
    }
}
