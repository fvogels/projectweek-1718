import * as Immutable from 'immutable';

import * as Validators from './validators';
import {IValidator} from './validators';


interface IRawChallenge
{
    readonly description : any;
    readonly inputs : IRawInput[];
    readonly pastSubmissions : IRawSubmission[];
}

interface IRawInput
{
    readonly variable : string;
    readonly validator : IRawValidator;
}

interface IRawValidator
{
    readonly type : string;
    readonly options : any;
}

interface IRawSubmission
{
    readonly data : any;
    readonly timestamp : string;
}


export interface IInput
{
    readonly variable : string;
    readonly validator : IValidator;
    readonly value : string;
}

export interface ISubmission
{
    readonly timestamp : Date;
    readonly data : any;
}

export interface IChallenge
{
    readonly description : any;
    readonly inputs : Immutable.List<IInput>;
    readonly pastSubmissions : Immutable.List<ISubmission>;
}

function parseInput(data : any) : IInput
{
    const { variable, validator: validatorData } = data;
    const validator = Validators.parse(validatorData);
    const value = '';

    return { variable, validator, value };
}

function parseInputs(rawInputs : IRawInput[]) : Immutable.List<IInput>
{
    return Immutable.List( rawInputs.map( parseInput ) );
}

function parseSubmission(rawSubmission : IRawSubmission) : ISubmission
{
    const { data: dataString, timestamp: timestampString } = rawSubmission;
    const timestamp = new Date(timestampString);
    const data = JSON.parse(dataString);
    
    return { data, timestamp };
}

function parseSubmissions(rawSubmissions : IRawSubmission[]) : Immutable.List<ISubmission>
{
    return Immutable.List( rawSubmissions.map( parseSubmission ) );
}

export async function getChallenge(path : string[]) : Promise<IChallenge>
{
    const url = `/api/v1/challenges/${path.join('/')}`;
    const rawChallengeString = await fetch(url);
    const rawChallenge : IRawChallenge = await rawChallengeString.json();

    const description = rawChallenge.description;
    const inputs = parseInputs( rawChallenge.inputs );
    const pastSubmissions = parseSubmissions( rawChallenge.pastSubmissions );

    return { description, inputs, pastSubmissions };
}
