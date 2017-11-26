import * as React from 'react';

import ChallengeOverviewScreen from './challenge-overview/challenge-overview';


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
        return <ChallengeOverviewScreen />;
    }
}
