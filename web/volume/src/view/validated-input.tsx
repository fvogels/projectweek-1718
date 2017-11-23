import * as React from 'react';
import {IValidator} from '../validators';


interface IProps
{
    value : string;
    onChange : (value : string) => void;
    validator : IValidator;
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
        const { value, validator } = this.props;
        const valid = validator.validate(value);
        const className = "variable-value " + (valid ? 'valid' : 'invalid');

        return <input className={className} type="text" value={this.props.value} placeholder={this.props.placeholder} onChange={(e) => this.onChange(e.target.value)} />;
    }

    private onChange(newValue : string) : void
    {
        this.setState({value: newValue});
        this.props.onChange(newValue);
    }
}
