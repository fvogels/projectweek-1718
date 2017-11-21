import * as React from 'react';
import { ISubmission } from '../rest';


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

    render()
    {
        const { submission } = this.props;
        const { timestamp, data } = submission;
        const { collapsed } = this.state;
        const header = timestamp.toLocaleString();

        const dataViews = [];

        console.log(data);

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

        return (
            <div className="past-submission">                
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
