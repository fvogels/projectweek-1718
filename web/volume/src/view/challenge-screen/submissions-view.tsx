import * as React from 'react';
import * as Immutable from 'immutable';
import { Collapse } from 'react-collapse';

import { ISubmission } from 'rest';
import SubmissionView from 'view/challenge-screen/submission-view';


interface IProps
{
    submissions : Immutable.List<ISubmission>;
}

interface IState
{
    collapsed : boolean;
}

export default class SubmissionsView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { collapsed: true };
    }

    render()
    {
        const { submissions } = this.props;
        const { collapsed } = this.state;

        const pastSubmissions = submissions.sort( (x : ISubmission, y : ISubmission) => y.timestamp.getTime() - x.timestamp.getTime() ).map( (pastSubmission : ISubmission) => {
            return <SubmissionView key={pastSubmission.timestamp.toUTCString()} submission={pastSubmission} />
        });

        return (
            <section className="past-submissions">
                <header><h1 onClick={() => this.toggleCollapse()}>Vorige Inzendingen</h1></header>
                <Collapse isOpened={!collapsed}>
                    <div>
                        {pastSubmissions}
                    </div>
                </Collapse>
          </section>
        );
    }

    private toggleCollapse()
    {
        this.setState( { collapsed: !this.state.collapsed } );
    }
}
