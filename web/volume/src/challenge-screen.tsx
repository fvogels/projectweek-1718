import * as React from 'react';
import * as Markdown from 'react-markdown';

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
    inputs : Input[];
}

class Input
{
    constructor(public variable : string, public validator : IValidator)
    {
        // NOP
    }
}

export default class ChallengeScreen extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { description: null, inputs: [] };
    }

    componentDidMount() : void
    {
        this.fetchData(); 
    }

    private constructUrl() : string
    {
        return `/api/v1/challenges/${this.props.challengePath.join('/')}`;
    }

    private parseInput(data : any) : Input
    {
        const { variable, validator: validatorData } = data;
        const validator = Validators.parse(validatorData);

        return new Input(variable, validator);
    }

    private parseInputs(data : any[]) : Input[]
    {
        return data.map( datum => this.parseInput(datum) );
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
            const inputs = this.state.inputs.map( input => {
                return <ValidatedInput key={input.variable} value='xyz' validator={input.validator} onChange={(value) => this.onInputChanged(input.variable, value)} />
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

    private onInputChanged(variable : string, value : string)
    {

    }
}
