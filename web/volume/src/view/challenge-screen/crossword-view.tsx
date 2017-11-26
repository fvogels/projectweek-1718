import * as React from 'react';


interface IProps
{
    rowHeaders : string[];
    columnHeaders : string[];
}

interface IState
{

}

export default class CrosswordView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);
    }

    render()
    {
        const rowHeaders = this.props.rowHeaders.map( (rowHeader : string) => {
            return <th><div><span>{rowHeader}</span></div></th>;
        } );

        const columnHeaders = this.props.columnHeaders.map( (columnHeader : string) => {
            return <th><div><span>{columnHeader}</span></div></th>;
        } );

        const rows = [];

        rows.push(
            <tr>
                <th />
                {columnHeaders}
            </tr>
        )

        for ( let rowHeader of rowHeaders )
        {
            let row = [ rowHeader ];

            for ( let _ of columnHeaders )
            {
                row.push(<td />);
            }

            rows.push(<tr>{row}</tr>);
        }

        return (
            <table className="crossword">
                <tbody>
                    {rows}
                </tbody>
            </table>
        );
    }
}
