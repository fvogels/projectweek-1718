import * as React from 'react';

import { IStudentScore, getScoreOverview } from 'rest';


interface IProps
{
}

interface IState
{
    scores : IStudentScore[];
}

export default class ScoresScreen extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { scores: [] };
    }

    componentDidMount() : void
    {
        this.fetchData();
    }

    private async fetchData() : Promise<void>
    {
        const scores = await getScoreOverview();
        
        this.setState( { scores } );
    }

    render()
    {
        const scoreRows = this.state.scores.map( (score : IStudentScore) => {
            return (
                <tr key={score.studentId} className="student-row">
                    <td className="rank">{score.rank}</td>
                    <td className="name">{score.firstName} {score.lastName}</td>
                    <td className="total-score">{score.totalScore}</td>
                </tr>
            );
        });

        return (
            <div className="score-screen">
                <table className="scores">
                    <tbody>
                        <tr>
                            <th className="rank">#</th>
                            <th className="name">Naam</th>
                            <th className="total-score">Totaalscore</th>
                        </tr>
                        {scoreRows}
                    </tbody>
                </table>
            </div>
        );
    }
}
