import * as React from 'react';
import { Collapse } from 'react-collapse';

import { getChallengeOverview } from 'rest';
import * as Rest from 'rest';
import CategoryView from 'view/challenge-overview/category-view';

type ICategory = Rest.ChallengeOverview.ICategory;


interface IProps
{
}

interface IState
{
    overview : ICategory | null;
    collapsed : boolean;
}


export default class ChallengeOverview extends React.Component<IProps, IState>
{
    private timerId : NodeJS.Timer | null;

    constructor(props : any)
    {
        super(props);

        this.state = { overview: null, collapsed: false };
    }

    componentDidMount() : void
    {
        this.fetchData();
        this.startTimer();
    }

    private startTimer() : void
    {
        this.timerId = setInterval( () => this.onTick(), 60 * 1000 );
    }

    private onTick() : void
    {
        if ( this.timerId )
        {
            this.fetchData();
        }
    }

    componentWillUnmount()
    {
        clearInterval(this.timerId);
    }

    private async fetchData() : Promise<void>
    {
        const overview = await getChallengeOverview();
        
        this.setState( { overview } );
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
            const children = overview.children.toArray().sort( ( [n1, _c1], [n2, _c2]) => n1.localeCompare(n2) ).map( ([name, child]) => {
                return <CategoryView key={name} name={name} category={child as ICategory} />
            });
    
            return (
                <section className="challenge-overview">
                    <header onClick={() => this.toggleCollapsed()}>
                        <h1>Challenges</h1>
                    </header>
                    <Collapse isOpened={!this.state.collapsed}>
                        <div className="refresh" onClick={() => this.onRefresh()}>Refresh</div>
                        {children}
                    </Collapse>
                </section>
            );
        }
    }

    private toggleCollapsed() : void
    {
        const collapsed = !this.state.collapsed;
        
        this.setState( {collapsed} );
    }

    private onRefresh() : void
    {
        this.fetchData();
    }
}
