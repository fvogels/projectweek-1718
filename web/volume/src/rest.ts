import * as Immutable from 'immutable';

import * as Validators from 'validators';
import { IValidator } from 'validators';
import { rank } from 'rank';


export namespace Challenges
{
    export interface IRawChallenge
    {
        readonly description : any;
        readonly inputs : IRawInput[];
        readonly pastSubmissions : IRawSubmission[];
        readonly status : "unanswered" | "valid" | "invalid";
        readonly score : number | null;
        readonly nextScore : number;
        readonly nSolved : number;
    }
    
    export interface IRawInput
    {
        readonly variable : string;
        readonly validator : IRawValidator;
    }
    
    export interface IRawValidator
    {
        readonly type : string;
        readonly options : any;
    }
    
    export interface IRawSubmission
    {
        readonly data : any;
        readonly timestamp : string;
        readonly status : "unjudged" | "judging" | "judging";
    }

    export interface IInput
    {
        readonly variable : string;
        readonly validator : IValidator;
        readonly value : string;
    }
    
    export interface ISubmission
    {
        readonly data : any;
        readonly timestamp : Date;
        readonly status : "unjudged" | "judging" | "judging";
    }
    
    export type ChallengeStatus = "unanswered" | "valid" | "invalid";

    export interface IChallenge
    {
        readonly description : any;
        readonly inputs : Immutable.List<IInput>;
        readonly pastSubmissions : Immutable.List<ISubmission>;
        readonly status : ChallengeStatus;
        readonly score : number | null;
        readonly nextScore : number;
        readonly nSolved : number;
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
        const { data, timestamp: timestampString, status } = rawSubmission;
        const timestamp = new Date(timestampString);
        
        return { data, timestamp, status };
    }

    function parseSubmissions(rawSubmissions : IRawSubmission[]) : Immutable.List<ISubmission>
    {
        return Immutable.List( rawSubmissions.map( parseSubmission ) );
    }

    export async function getChallenge(path : string[]) : Promise<IChallenge> // TODO: change path's type to List<string>
    {
        const url = getRestChallengeUrl(Immutable.List<string>(path));
        const rawChallengeString = await fetch(url, {credentials: 'include'});
        const rawChallenge : IRawChallenge = await rawChallengeString.json();
    
        const { description, status, score, nextScore, nSolved } = rawChallenge;
        const inputs = parseInputs( rawChallenge.inputs );
        const pastSubmissions = parseSubmissions( rawChallenge.pastSubmissions );
    
        return { description, inputs, pastSubmissions, status, score, nextScore, nSolved };
    }
}

export namespace ChallengeOverview
{
    export interface IRawChallenge
    {
        readonly path : string;
        readonly score : number | null;
        readonly nextScore : number;
        readonly nSolved : number;
    }

    export interface IRawOverview
    {
        readonly challenges : IRawChallenge[];
    }

    export interface IEntry
    {
        isCategory() : this is ICategory;
    }

    export interface IChallenge extends IEntry
    {
        readonly path : Immutable.List<string>;
        readonly score : number | null;
        readonly nextScore : number;
        readonly nSolved : number;
    }

    export interface ICategory extends IEntry
    {
        readonly children : Immutable.Map<string, IEntry>;
        readonly challengeCount : number;
        readonly solvedChallengeCount : number;
    }

    abstract class Entry implements IEntry
    {
        abstract isCategory() : boolean;
    }

    class Challenge extends Entry implements IChallenge
    {
        public readonly path : Immutable.List<string>;
        public readonly score : number | null;
        public readonly nextScore : number;
        public readonly nSolved : number;

        constructor(rawChallenge : IRawChallenge)
        {
            super();

            this.path = Immutable.List<string>( rawChallenge.path.split('/') );
            this.score = rawChallenge.score;
            this.nextScore = rawChallenge.nextScore;
            this.nSolved = rawChallenge.nSolved;
        }

        isCategory()
        {
            return false;
        }
    }

    class Category extends Entry implements ICategory
    {
        private _children : Immutable.Map<string, IEntry>;

        constructor()
        {
            super();

            this._children = Immutable.Map<string, IEntry>();
        }

        get children()
        {
            return this._children;
        }

        get challengeCount() : number
        {
            let count = 0;

            for ( let entry of this._children.values() )
            {
                if ( entry instanceof Category )
                {
                    count += entry.challengeCount;
                }
                else if ( entry instanceof Challenge )
                {
                    count++;
                }
            }

            return count;
        }

        get solvedChallengeCount() : number
        {
            let count = 0;
            
            for ( let entry of this._children.values() )
            {
                if ( entry instanceof Category )
                {
                    count += entry.solvedChallengeCount;
                }
                else if ( entry instanceof Challenge )
                {
                    if ( entry.score && entry.score > 0 )
                    {
                        count++;
                    }
                }
            }

            return count;
        }

        addChallenge(rawChallenge : IRawChallenge) : void
        {
            this.add(rawChallenge.path.split('/'), rawChallenge);
        }

        private add(path : string[], rawChallenge : IRawChallenge) : void
        {
            if ( path.length === 1 )
            {
                const challenge = new Challenge(rawChallenge);
                this._children = this._children.set(path[0], challenge);
            }
            else
            {
                let r = this._children.get(path[0], null);
                let category : Category;

                if ( r === null )
                {
                    category = new Category();
                    
                    this._children = this._children.set(path[0], category);
                }
                else
                {
                    category = r as Category;
                }

                category.add(path.slice(1), rawChallenge);
            }
        }

        isCategory()
        {
            return true;
        }
    }

    function cook(rawChallenges : IRawChallenge[]) : ICategory
    {
        const root = new Category();

        for ( let rawChallenge of rawChallenges )
        {
            root.addChallenge(rawChallenge);
        }

        return root;
    }

    export async function getChallengeOverview() : Promise<ChallengeOverview.ICategory>
    {
        const url = `/api/v1/challenges`;
        const rawChallengeOverviewString = await fetch(url, {credentials: 'include'});
        const rawChallengeOverview : ChallengeOverview.IRawOverview = await rawChallengeOverviewString.json();
        
        return cook(rawChallengeOverview.challenges);
    }
}

namespace PostChallenge
{
    interface IRawPostChallengeResponse
    {
        status: "ok" | "nok";
        messages : string[];
    }
    
    export async function postChallenge(path : string[], inputs : any) : Promise<Immutable.List<string>> // TODO: change path's type to List<string>
    {
        const url = getRestChallengeUrl(Immutable.List<string>(path));
        const method = 'POST';
        const body = JSON.stringify(inputs);
    
        const headers = new Headers();
        headers.set('Accept', 'application/json');
        headers.set('Content-Type', 'application/json');
        
        const rawResponse = await fetch(url, { headers, method, body, credentials: 'include' });
        const response : IRawPostChallengeResponse = await rawResponse.json();
     
        return Immutable.List<string>(response.messages);
    }
}

namespace ScoreOverview
{
    interface IRawStudentScore
    {
        student_id : string;
        first_name : string;
        last_name : string;
        total_score : number;
    }

    export interface IStudentScore
    {
        studentId : string;
        firstName : string;
        lastName : string;
        totalScore : number;
        rank : number;
    }

    class StudentScore implements IStudentScore
    {
        constructor(public studentId : string, public firstName : string, public lastName : string, public totalScore : number, public rank : number)
        {
            // NOP
        }

        compareScore(that : IStudentScore) : number
        {
            return this.totalScore - that.totalScore;
        }

        compareScoreAndName(that : IStudentScore) : number
        {
            let scoreComparison = that.totalScore - this.totalScore;
        
            if ( scoreComparison !== 0 )
            {
                return scoreComparison;
            }
            else
            {
                let lastNameComparison = this.lastName.localeCompare(that.lastName);

                if ( lastNameComparison !== 0 )
                {
                    return lastNameComparison;
                }
                else
                {
                    return this.firstName.localeCompare(that.firstName);
                }
            }
        }
    }

    /**
     * Returns the score overview in sorted order.
     */
    export async function getScoreOverview() : Promise<IStudentScore[]>
    {
        const url = `/api/v1/scores`;
        const rawScoresString = await fetch(url, {credentials: 'include'});
        const rawScores : IRawStudentScore[] = await rawScoresString.json();
        const scores = rawScores.map( (rawScore) => {
            const { student_id : studentId, first_name: firstName, last_name: lastName, total_score: totalScore } = rawScore;

            return new StudentScore( studentId, firstName, lastName, totalScore, 0 );
        });

        scores.sort( (x, y) => x.compareScoreAndName(y) );
        rank(scores, (x : StudentScore, y : StudentScore) => x.compareScore(y) === 0);

        return scores;
    }
}

namespace Login
{
    interface IRawLoginResult
    {
        success: boolean;
        first_name? : string;
        last_name? : string;
        reason? : string;
    }

    export class StudentInformation
    {
        constructor(public firstName : string, public lastName : string) { }
    }

    export async function login(login : string, password : string) : Promise<StudentInformation | string>
    {
        const url = '/login';
        const method = 'POST';
        const body = JSON.stringify( { login, password } );
    
        const headers = new Headers();
        headers.set('Accept', 'application/json');
        headers.set('Content-Type', 'application/json');
        
        const rawResponse = await fetch(url, { headers, method, body, credentials: 'include' });
        const response : IRawLoginResult = await rawResponse.json();
     
        if ( response.success )
        {
            return new StudentInformation(response.first_name, response.last_name);
        }
        else
        {
            return response.reason;
        }
    }
}

export type ChallengeStatus = Challenges.ChallengeStatus;
export type ISubmission = Challenges.ISubmission;
export type IInput = Challenges.IInput;
export type IChallenge = Challenges.IChallenge;
export type IStudentScore = ScoreOverview.IStudentScore;

export const getChallenge = Challenges.getChallenge;
export const getChallengeOverview = ChallengeOverview.getChallengeOverview;
export const postChallenge = PostChallenge.postChallenge;
export const getScoreOverview = ScoreOverview.getScoreOverview;
export const login = Login.login;
export const StudentInformation = Login.StudentInformation;

export function getHtmlChallengeUrl(path : Immutable.List<string>) : string
{
    return `/challenges/${path.join('/')}/index.html`;
}

export function getRestChallengeUrl(path : Immutable.List<string>) : string
{
    return `/api/v1/challenges/${path.join('/')}`;
}
