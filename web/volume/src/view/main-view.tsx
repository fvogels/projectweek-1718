import * as React from 'react';
import {BrowserRouter as Router, Route}  from 'react-router-dom';

import ChallengeScreen from './challenge-screen';
import ChallengeOverviewScreen from './challenge-overview/challenge-overview-screen';
import Header from './header';
import './app.css';


export default  class MainView extends React.Component<any, any>
{
    constructor(props : any)
    {
        super(props);

        this.state = { studentId: null, sessionId: null };
    }

    render()
    {
        return <Router>
                    <div>
                        <Header student_id="Jan" />
                        <Route path="/challenges/(.*)" component={this.renderChallenge.bind(this)} />
                        <Route path="/challenges" component={this.renderChallengeOverview.bind(this)} />
                    </div>
               </Router>;
    }

    private renderChallenge(args : any)
    {
        const challengePath = this.parseChallengePath(args.match.params[0]);

        return <ChallengeScreen challengePath={challengePath} />;
    }

    private renderChallengeOverview(_args : any)
    {
        return <ChallengeOverviewScreen />;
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
