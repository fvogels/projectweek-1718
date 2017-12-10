import * as React from 'react';
import {Link} from 'react-router-dom';

import ChallengeOverview from 'view/challenge-overview/challenge-overview';
import Header from 'view/sidebar/header';


interface IProps
{
    studentName : string;
    onLoggedOut : () => void;
}

interface IState
{
}

export default class Sidebar extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);
    }

    render() : JSX.Element
    {
        const scoresLink = (
            <div className="view-scores">
                <Link to="/scores">Scores</Link>
            </div>
        );

        return (
            <div>
                <Header studentName={this.props.studentName} onLoggedOut={this.props.onLoggedOut} />
                {scoresLink}
                <ChallengeOverview />
            </div>
        );
    }
}
