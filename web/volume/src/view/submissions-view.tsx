import * as React from 'react';
import * as Immutable from 'immutable';

import { ISubmission } from '../rest';
import SubmissionView from './submission-view';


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
        // const { collapsed } = this.state;

        const pastSubmissions = submissions.map( (pastSubmission : ISubmission) => {
            return <SubmissionView key={pastSubmission.timestamp.toUTCString()} submission={pastSubmission} />
        });
   

        return (
            <section className="past-submissions">
                <header><h1>Vorige Inzendingen</h1></header>
                {pastSubmissions}
          </section>
        );
    }

    // private toggleCollapse()
    // {
    //     this.setState( { collapsed: !this.state.collapsed } );
    // }
}
