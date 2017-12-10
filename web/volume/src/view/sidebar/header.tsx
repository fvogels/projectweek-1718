import * as React from 'react';
import {Link} from 'react-router-dom';


interface IProps
{
    studentName : string;
    onLoggedOut : () => void;
}

interface IState
{
}

export default class Header extends React.Component<IProps, IState>
{
    constructor(props : IProps)
    {
        super(props);
    }

    render()
    {
        return (
            <div className="projectweek-header">
                <span className="projectweek">Projectweek 2017</span>
                <span className="student-name">{this.props.studentName}</span>
                <Link className="logout" to="/logout" onClick={() => this.props.onLoggedOut()}>Afmelden</Link>
            </div>
        );
    }
}
