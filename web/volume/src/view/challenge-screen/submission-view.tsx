import * as React from 'react';

import { ISubmission } from 'rest';


interface IProps
{
    submission : ISubmission;
}

interface IState
{
    collapsed : boolean;
}

export default class SubmissionView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { collapsed: false };
    }

    private formatStatus(status : "unjudged" | "judging" | "judged")
    {
        if ( status === "unjudged" )
        {
            return "Nog niet beoordeeld";
        }
        else if ( status === "judging" )
        {
            return "Wordt momenteel beoordeeld";
        }
        else
        {
            return "Beoordeeld";
        }
    }

    render()
    {
        const { submission } = this.props;
        const { timestamp, data } = submission;
        const { collapsed } = this.state;
        const dateString = timestamp.toLocaleString();
        const statusString = this.formatStatus(this.props.submission.status);
        const header = `${statusString} (${dateString})`;

        const dataViews = [];

        for ( let variable in data )
        {
            const value = data[variable];

            dataViews.push(
                <tr key={variable}>
                    <td className="variable">{variable}</td>
                    <td className="value">{value}</td>
                </tr>
            );
        }

        const className = `past-submission ${this.props.submission.status}`;

        return (
            <div className={className}>
                <span className="header" onClick={() => this.toggleCollapse()}>{header}</span>
                <table className={"variables" + (collapsed ? " collapsed" : "")}>
                    <tbody>
                        <tr><th>Variabele</th><th>Waarde</th></tr>
                        {dataViews}
                    </tbody>
                </table>
            </div>
        );
    }

    private toggleCollapse()
    {
        this.setState( { collapsed: !this.state.collapsed } );
    }
}
