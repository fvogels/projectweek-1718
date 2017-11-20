import * as React from 'react';
import {BrowserRouter as Router, Route, withRouter}  from 'react-router-dom';
import {render} from 'react-dom';

import ChallengeScreen from './challenge-screen';
import Header from './header';
import './app.css';




class App extends React.Component<any, any>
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
                    </div>
               </Router>;
    }

    private renderChallenge(args : any)
    {
        const challengePath = this.parseChallengePath(args.match.params[0]);

        return <ChallengeScreen challengePath={challengePath} />;
    }

    private parseChallengePath(str : string) : string[]
    {
        return str.split('/').filter((x : string) => x.length > 0);
    }
}

render(<App />, document.getElementById('app'));
