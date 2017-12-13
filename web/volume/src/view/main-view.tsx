import * as React from 'react';
import {BrowserRouter as Router, Route}  from 'react-router-dom';
import ReactSidebar from 'react-sidebar';
import {Link} from 'react-router-dom';

import Sidebar from 'view/sidebar/sidebar';
import ChallengeScreen from 'view/challenge-screen/challenge-screen';
import ScoresScreen from 'view/scores-screen/scores-screen';
import LoginScreen from 'view/login-screen/login-screen';
import 'view/app.css';


interface IProps
{

}

interface IState
{
    limitedSpace : boolean;
    studentName : string | null;
}


export default class MainView extends React.Component<IProps, IState>
{
    private readonly matchMedia : MediaQueryList;

    constructor(props : any)
    {
        super(props);

        this.matchMedia = window.matchMedia("(min-width: 800px");
        this.matchMedia.addListener(this.onWindowResized.bind(this));

        this.state = { limitedSpace: !this.matchMedia.matches, studentName: null };
    }

    private onWindowResized()
    {
        const limitedSpace = !this.matchMedia.matches;

        this.setState( { limitedSpace } );
    }

    render()
    {
        return (
            <Router>
                <div>
                    <Route path="/login" render={this.renderLogin.bind(this)} />
                    <Route path="/logout" component={this.renderLogout.bind(this)} />
                    <Route path="/challenges" component={this.renderContestArea.bind(this)} />
                    <Route path="/scores" component={this.renderContestArea.bind(this)} />
                </div>
            </Router>
        );
    }

    private renderContestArea()
    {
        const sidebar = (
            <Sidebar onLoggedOut={() => this.resetCredentials()} studentName={this.state.studentName} />
        );

        return (
            <ReactSidebar sidebar={sidebar} docked={!this.state.limitedSpace} open={false} touch={false} transitions={false} sidebarClassName='sidebar'>
                <div>
                    <Route path="/challenges/(.*)" component={this.renderChallenge.bind(this)} />
                    <Route path="/scores" component={this.renderStudents.bind(this)} />
                </div>
            </ReactSidebar>
        );
    }

    private resetCredentials() : void
    {
        this.setState( { studentName: null } );
    }

    private renderLogin(args : any)
    {
        const history : any = args.history;
        const self = this;

        return <LoginScreen onLogin={(studentId, firstName, lastName) => onLoggedIn(studentId, firstName, lastName)} />;


        function onLoggedIn(_studentId : string, firstName : string, lastName : string) : void
        {
            const studentName = `${firstName} ${lastName}`;
            console.debug(studentName);
            self.setState( { studentName } );

            history.push('/challenges');
        }
    }

    private renderLogout()
    {
        return <Link to="/login">Terug inloggen</Link>;
    }

    private renderChallenge(args : any)
    {
        const challengePath = this.parseChallengePath(args.match.params[0]);

        return <ChallengeScreen challengePath={challengePath} />;
    }

    private renderStudents()
    {
        return <ScoresScreen />;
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
