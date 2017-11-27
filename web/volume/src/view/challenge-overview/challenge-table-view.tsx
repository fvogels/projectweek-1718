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
            const url = Rest.getHtmlChallengeUrl(challenge.path);

            return (
                <tr key={challenge.path.join("/")}>
                    <td><Link to={url} className="challenge-link">{challenge.path.last()}</Link></td>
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
}
