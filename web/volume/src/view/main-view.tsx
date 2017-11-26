import * as React from 'react';
import {BrowserRouter as Router, Route}  from 'react-router-dom';
import ReactSidebar from 'react-sidebar';


import Sidebar from './sidebar';
import ChallengeScreen from './challenge-screen';
import './app.css';


interface IProps
{

}

interface IState
{
    isSidebarOpen : boolean;
}


export default  class MainView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { isSidebarOpen: true };
    }

    render()
    {
        const sidebar = (
            <Sidebar />
        );

        return (
            <Router>
                <ReactSidebar sidebar={sidebar} docked={true} open={this.state.isSidebarOpen} touch={false} transitions={false} sidebarClassName='sidebar'>
                    <div>
                        <Route path="/challenges/(.*)" component={this.renderChallenge.bind(this)} />
                    </div>
                </ReactSidebar>
            </Router>
        );
    }

    private renderChallenge(args : any)
    {
        const challengePath = this.parseChallengePath(args.match.params[0]);

        return <ChallengeScreen challengePath={challengePath} />;
    }

    private parseChallengePath(str : string) : string[]
    {
        if ( str.endsWith("index.html") )
        {
            const parts = str.split('/');
            parts.pop();

            return parts;
        }
        else
        {
            throw `Invalid path {str}`;
        }
    }
}
