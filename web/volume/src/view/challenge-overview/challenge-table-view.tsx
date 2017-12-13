import * as React from 'react';
import {Link} from 'react-router-dom';
import * as Immutable from 'immutable';

import * as Rest from 'rest';

// type IEntry = Rest.ChallengeOverview.IEntry;
type IChallenge = Rest.ChallengeOverview.IChallenge;
// type ICategory = Rest.ChallengeOverview.ICategory;


interface IProps
{
    challenges : Immutable.List<IChallenge>;
}

interface IState
{

}


export default class ChallengeTableView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { };
    }

    render() : JSX.Element
    {
        const challengeRows = this.props.challenges.toArray().sort( (c1, c2) => c1.path.last().localeCompare(c2.path.last())).map( (challenge) => {
            
            return (
                <tr key={challenge.path.join("/")}>
                    {this.renderPathTableCell(challenge.path)}
                    {this.renderScoreTableCell(challenge)}
                </tr>
            );
        });

        return (
            <table className="challenges">
                <tbody>
                    {challengeRows}
                </tbody>
            </table>
        );
    }

    private renderPathTableCell(path : Immutable.List<string>) : JSX.Element
    {
        const url = Rest.getHtmlChallengeUrl(path);

        return <td><Link to={url} className="challenge-link">{path.last()}</Link></td>;
    }

    private renderScoreTableCell(challenge : IChallenge) : JSX.Element | null
    {
        const { score, nextScore } = challenge;

        if ( score === null )
        {
            return <td className="score to-be-gained" title="Te verdienen punten">{nextScore}</td>;
        }
        else
        {
            const className = score > 0 ? "score correct" : "score incorrect";

            return <td className={className} title="Gewonnen aantal punten">{score}</td>;
        }
    }
}
