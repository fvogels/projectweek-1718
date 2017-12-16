import * as React from 'react';

import { ChallengeStatus } from "rest";


interface IProps
{
    status: ChallengeStatus | null;
    score : number | null;
    nextScore : number | null;
    nSolved : number | null;
}

interface IState
{

}

export default class StatusView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);
    }

    render()
    {
        if ( this.props.score && this.props.score > 0 )
        {
            return (
                <table className="correct status">
                    <tbody>
                        <tr>
                            <th>Behaalde punten:</th>
                            <td>{this.props.score}</td>
                        </tr>
                        <tr>
                            <th>Aantal Correcte Inzendingen:</th>
                            <td>{this.props.nSolved}</td>
                        </tr>
                    </tbody>
                </table>
            );
        }
        else
        {
            return (
                <table className="incorrect status">
                    <tbody>
                        <tr>
                            <th>Te behalen punten:</th>
                            <td>{this.props.nextScore}</td>
                        </tr>
                        <tr>
                            <th>Aantal Correcte Inzendingen:</th>
                            <td>{this.props.nSolved}</td>
                        </tr>
                    </tbody>
                </table>
            );
        }
    }
}
