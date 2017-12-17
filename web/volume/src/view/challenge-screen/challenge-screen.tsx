import * as React from 'react';
import * as Immutable from 'immutable';

import ValidatedInput from 'view/challenge-screen/validated-input';
import { IInput, ISubmission, getChallenge, postChallenge } from 'rest';
import SubmissionsView from 'view/challenge-screen/submissions-view';
import DescriptionView from 'view/challenge-screen/description-view';
import StatusView from 'view/challenge-screen/status-view';
import { ChallengeStatus } from 'rest';


interface IProps
{
    challengePath : string[];
}

interface IState
{
    description : any;
    inputs : Immutable.List<IInput>;
    pastSubmissions : Immutable.List<ISubmission>;
    feedback: Immutable.List<string>;
    status: ChallengeStatus | null;
    score : number | null;
    nextScore : number | null;
    nSolved : number | null;
}

export default class ChallengeScreen extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = this.initialState();
    }

    private initialState() : IState
    {
        return {
            description: null,
            inputs: Immutable.List<IInput>(),
            pastSubmissions : Immutable.List<ISubmission>(),
            feedback: Immutable.List<string>(),
            status: null,
            score : null,
            nextScore : null,
            nSolved : null
        };
    }

    componentDidMount() : void
    {
        this.fetchData( this.props.challengePath ); 
    }

    componentWillReceiveProps(nextProps : Readonly<IProps>)
    {
        this.setState( this.initialState() );
        this.fetchData( nextProps.challengePath );
    }

    private async fetchData(path : string[]) : Promise<void>
    {
        const challenge = await getChallenge(path);
        const { description, inputs, pastSubmissions, status, score, nextScore, nSolved } = challenge;

        this.setState({ description, inputs, pastSubmissions, status, score, nextScore, nSolved });
    }

    private async updatePastSubmissions() : Promise<void>
    {
        const path = this.props.challengePath;
        const challenge = await getChallenge(path);
        const { pastSubmissions } = challenge;

        this.setState({ pastSubmissions });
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

            const feedback = this.renderFeedback();
            const pastSubmissionsView = this.state.pastSubmissions.isEmpty() ? '' : <SubmissionsView submissions={this.state.pastSubmissions} />;
            const key = this.props.challengePath.join('/');

            return (
                <div className="challenge-screen" key={key}>
                    <DescriptionView description={description} />
                    <div className="submission">
                        {inputs}
                        <input className="submit" type="button" value="Submit" onClick={() => this.onSubmit()} disabled={!allValid} />
                    </div>
                    <StatusView status={this.state.status} score={this.state.score} nextScore={this.state.nextScore} nSolved={this.state.nSolved} />
                    {feedback}
                    {pastSubmissionsView}
                </div>
            );
        }
    }

    private renderFeedback() : JSX.Element
    {
        const messageRenderings = this.state.feedback.map( (str : string) => {
            return <p key="str">{str}</p>;
        } );

        return (
            <div className="feedback">
                {messageRenderings}
            </div>
        );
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
     * Executed when user clicks the submit button. Can assume inputs are valid (because button is disabled if that is not the case.)
     */
    private async onSubmit() : Promise<void>
    {
        const inputs : any = {};

        for ( let input of this.state.inputs )
        {
            inputs[input.variable] = input.value;
        }

        const feedback = await postChallenge(this.props.challengePath, inputs);
        this.setState( { feedback } );
        //this.fetchData( this.props.challengePath );
        this.updatePastSubmissions();
    }
}
