import * as React from 'react';
import {Link} from 'react-router-dom';

import ChallengeOverview from 'view/challenge-overview/challenge-overview';
import Header from 'view/sidebar/header';


interface IProps
{
}

interface IState
{
}

export default class Sidebar extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { };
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
                <Header />
                <Link to="/logout">Afmelden</Link>
                {scoresLink}
                <ChallengeOverview />
            </div>
        );
    }
}
