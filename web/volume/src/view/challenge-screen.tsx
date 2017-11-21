import * as React from 'react';
import * as Markdown from 'react-markdown';
import * as Immutable from 'immutable';

import ValidatedInput from './validated-input';
import SubmissionView from './submission-view';
import { IInput, ISubmission, getChallenge } from '../rest';


interface IProps
{
    challengePath : string[];
}

interface IState
{
    description : string | null;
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
        this.fetchData(); 
    }

    private async fetchData() : Promise<void>
    {
        const challenge = await getChallenge(this.props.challengePath);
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
            const inputs = this.state.inputs.map( (input : IInput) => {
                return <ValidatedInput key={input.variable} placeholder={input.variable} value={input.value} validator={input.validator} onChange={(value) => this.onInputChanged(input, value)} />
            });

            const pastSubmissions = this.state.pastSubmissions.map( (pastSubmission : ISubmission) => {
                return <SubmissionView key={pastSubmission.timestamp.toUTCString()} submission={pastSubmission} />
            });

            return <div className="challenge-screen">
                     <Markdown className="description" source={description} />
                     <div className="submission">
                        {inputs}
                        <input className="submit" type="button" value="Submit" />
                     </div>
                     <section className="past-submissions">
                       <header>
                            <h1>Vorige Inzendingen</h1>
                        </header>
                       {pastSubmissions}
                     </section>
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
