import * as React from 'react';

import ChallengeOverview from './challenge-overview/challenge-overview';
import Header from './header';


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
        return (
            <div>
                <Header />
                <ChallengeOverview />
            </div>
        );
    }
}
