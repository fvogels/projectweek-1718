import * as React from 'react';
import * as Immutable from 'immutable';
import { Collapse } from 'react-collapse';

import * as Rest from 'rest';
import SubcategoryView from 'view/challenge-overview/subcategory-view';
import ChallengeTableView from 'view/challenge-overview/challenge-table-view';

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
    collapsed : boolean;
}


export default class CategoryView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { collapsed: true };
    }

    render() : JSX.Element
    {
        const { categories: subcategories, challenges } = this.separateCategoriesFromChallenges(this.props.category.children);

        const subcategoryViews =  subcategories.toArray().sort( ( [n1, _c1], [n2, _c2]) => n1.localeCompare(n2) ).map( ([ name, subcategory ]) => {
            return (
                <SubcategoryView key={name} name={name} category={subcategory as ICategory} />
            );
        });

        const challengeTable = <ChallengeTableView key='challenge-table' challenges={Immutable.List(challenges.values())} />;

        return (
            <section className="category">
                <header onClick={() => this.toggleCollapse()}>
                    <h1>{this.props.name}</h1>
                    <div className="challenge-counts">
                        <span className="solved count">{this.props.category.solvedChallengeCount}</span>
                        <span className="total count">{this.props.category.challengeCount}</span>
                    </div>
                </header>
                <Collapse isOpened={!this.state.collapsed}>
                    {subcategoryViews}
                    {challengeTable}
                </Collapse>
            </section>
        );
    }

    private separateCategoriesFromChallenges(entries : Immutable.Map<string, IEntry>) : { categories : Immutable.Map<string, ICategory>, challenges : Immutable.Map<string, IChallenge> }
    {
        const categories = entries.filter( (entry) => entry.isCategory() ).map( (entry) => entry as ICategory );
        const challenges = entries.filter( (entry) => !entry.isCategory() ).map( (entry) => entry as IChallenge );

        return { categories, challenges };
    }

    private toggleCollapse() : void
    {
        const collapsed = !this.state.collapsed;

        this.setState( {collapsed} );
    }
}
