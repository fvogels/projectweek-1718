import * as React from 'react';


interface IProps
{
    student_id? : string;
}

export default class Header extends React.Component<IProps, any>
{
    constructor(props : IProps)
    {
        super(props);
    }

    render()
    {
        return (
            <div id="projectweek-header">
                <span className="projectweek">Projectweek 2017</span>
                <span className="student-id">{this.props.student_id}</span>
            </div>
        );
    }
}
