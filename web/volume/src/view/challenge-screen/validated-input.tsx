import * as React from 'react';


interface IProps
{
    value : string;
    onChange : (value : string) => void;
    valid : boolean;
    placeholder : string;
}

interface IState
{

}

export default class ValidatedInput extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);
    }

    render()
    {
        const { value, valid, placeholder } = this.props;
        const className = "variable-value " + (valid ? 'valid' : 'invalid');

        return <input className={className} type="text" {...{value, placeholder}} onChange={(e) => this.onChange(e.target.value)} />;
    }

    private onChange(newValue : string) : void
    {
        this.setState({value: newValue});
        this.props.onChange(newValue);
    }
}
