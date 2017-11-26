import * as React from 'react';
import * as Immutable from 'immutable';

import ValidatedInput from './validated-input';
import { IInput, ISubmission, getChallenge } from 'rest';
import SubmissionsView from 'view/challenge-screen/submissions-view';
import DescriptionView from 'view/challenge-screen/description-view';

interface IProps
{
    challengePath : string[];
}

interface IState
{
    description : any;
    inputs : Immutable.List<IInput>;
    pastSubmissions : Immutable.List<ISubmission>;
}

export default class ChallengeScreen extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { description: null, inputs: Immutable.List<IInput>(), pastSubmissions : Immutable.List<ISubmission>() };
    }

    componentDidMount() : void
    {
        this.fetchData( this.props.challengePath ); 
    }

    componentWillReceiveProps(nextProps : Readonly<IProps>)
    {
        this.fetchData( nextProps.challengePath );
    }

    private async fetchData(path : string[]) : Promise<void>
    {
        const challenge = await getChallenge(path);
        const { description, inputs, pastSubmissions } = challenge;
        
        this.setState({ description, inputs, pastSubmissions });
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
            let allValid = true;

            const inputs = this.state.inputs.map( (input : IInput) => {
                const { value, validator, variable: placeholder } = input;
                const valid = validator.validate(value);

                allValid = allValid && valid;

                return <ValidatedInput key={input.variable} {...{placeholder, value, valid}} onChange={(value) => this.onInputChanged(input, value)} />
            });

            const pastSubmissionsView = this.state.pastSubmissions.isEmpty ? '' : <SubmissionsView submissions={this.state.pastSubmissions} />;

            return (
                <div className="challenge-screen">
                    <DescriptionView description={description} />
                    <div className="submission">
                        {inputs}
                        <input className="submit" type="button" value="Submit" onClick={() => this.onSubmit()} disabled={!allValid} />
                    </div>
                    {pastSubmissionsView}
                </div>
            );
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

    /**
     * Executed when user clicks the submit button
     */
    private onSubmit()
    {

    }
}
