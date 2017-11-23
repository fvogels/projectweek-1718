import * as React from 'react';
import * as Markdown from 'react-markdown';


interface IProps
{
    description : any;
}

interface IState
{
}

export interface IDescription
{
    type: string;
}

export interface IMarkdown extends IDescription
{
    type: "markdown",
    contents: string
}

export default class DescriptionView extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);
    }

    render()
    {
        const { description } = this.props;

        return (
            <div className="description">
                {this.renderData(description)}
            </div>
        );
    }

    private renderData(data : any) : JSX.Element
    {
        if ( this.isArray(data) )
        {
            return this.renderArray(data);
        }
        else if ( this.isMarkdown(data) )
        {
            return this.renderMarkdown(data);
        }
        else
        {
            return this.renderUnknown(data);
        }
    }

    private renderArray(xs : any[]) : JSX.Element
    {
        return (
            <div>
                {xs.map( (x : any) => this.renderData(x) )}
            </div>
        );
    }

    private renderMarkdown(markdown : IMarkdown) : JSX.Element
    {
        const { contents } = markdown;

        return <Markdown source={contents} />;
    }

    private renderUnknown(x : any) : JSX.Element
    {
        return <p>Bug: unknown {JSON.stringify(x)}</p>;
    }

    private isArray(x : any) : boolean
    {
        return Array.isArray(x);
    }

    private isDescription(x : any) : x is IDescription
    {
        return typeof x === 'object';
    }

    private isMarkdown(x : any) : x is IMarkdown
    {
        return this.isDescription(x) && x.type === 'markdown';
    }
}
