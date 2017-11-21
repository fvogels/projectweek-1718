import * as React from 'react';
import { ISubmission } from '../rest';


interface IProps
{
    submission : ISubmission;
}

interface IState
{

}

export default class SubmissionView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);
    }

    render()
    {
        const { submission } = this.props;
        const { timestamp, data } = submission;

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
                <span className="timestamp">{timestamp.toUTCString()}</span>
                <table className="variables">
                    <tbody>
                        <tr><th>Variabele</th><th>Waarde</th></tr>
                        {dataViews}
                    </tbody>
                </table>
            </div>
        );
    }
}
