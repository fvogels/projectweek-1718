import * as React from 'react';
import * as Markdown from 'react-markdown';
import * as Immutable from 'immutable';

import {IValidator} from './validators';
import * as Validators from './validators';
import ValidatedInput from './validated-input';


interface IProps
{
    challengePath : string[];
}

interface IState
{
    description : string | null;

    inputs : Immutable.List<IInput>;
}

interface IInput
{
    readonly variable : string;

    readonly validator : IValidator;

    readonly value : string;
}


export default class ChallengeScreen extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { description: null, inputs: Immutable.List<IInput>() };
    }

    componentDidMount() : void
    {
        this.fetchData(); 
    }

    private constructUrl() : string
    {
        return `/api/v1/challenges/${this.props.challengePath.join('/')}`;
    }

    private parseInput(data : any) : IInput
    {
        const { variable, validator: validatorData } = data;
        const validator = Validators.parse(validatorData);
        const value = '';

        return { variable, validator, value };
    }

    private parseInputs(data : any[]) : Immutable.List<IInput>
    {
        return Immutable.List( data.map( datum => this.parseInput(datum) ) );
    }

    private async fetchData() : Promise<void>
    {
        const url = this.constructUrl();
        const raw = await fetch(url);
        const parsed = await raw.json();
        const { description, inputs: inputsData } = parsed;
        const inputs = this.parseInputs(inputsData);
        
        this.setState({ description, inputs });
    }

    render()
    {
        const description = this.state.description;

        if ( description === null )
        {
            return <p>Loading</p>;
        }
        else
        {
            const inputs = this.state.inputs.map( (input : IInput) => {
                return <ValidatedInput key={input.variable} placeholder={input.variable} value={input.value} validator={input.validator} onChange={(value) => this.onInputChanged(input, value)} />
            });

            return <div className="challenge-screen">
                     <Markdown className="description" source={description} />
                     <div className="submission">
                        {inputs}
                        <input className="submit" type="button" value="Submit" />
                     </div>
                   </div>;
        }
    }

    private indexOfInput(variable : string) : number
    {
        return this.state.inputs.findIndex((x : IInput) => x.variable === variable);
    }

    private onInputChanged(input : IInput, value : string) : void
    {
        const updatedInput : IInput = { ...input, value };
        const inputIndex = this.indexOfInput(input.variable);
        const inputs = this.state.inputs.setIn([inputIndex], updatedInput);

        this.setState({ inputs });
    }
}
