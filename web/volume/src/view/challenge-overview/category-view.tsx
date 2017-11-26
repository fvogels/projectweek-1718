import * as React from 'react';
import * as Immutable from 'immutable';

import * as Rest from '../../rest';
import SubcategoryView from './subcategory-view';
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


export default class CategoryView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { };
    }

    render() : JSX.Element
    {
        const { categories: subcategories, challenges } = this.separateCategoriesFromChallenges(this.props.category.children);

        const subcategoryViews = subcategories.toArray().map( ([ name, subcategory ]) => {
            return (
                <SubcategoryView key={name} name={name} category={subcategory as ICategory} />
            );
        });

        const challengeTable = <ChallengeTableView challenges={Immutable.List(challenges.values())} />;

        return (
            <section className="category">
                <header>
                    <h1>{this.props.name}</h1>
                </header>
                {subcategoryViews}
                {challengeTable}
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
