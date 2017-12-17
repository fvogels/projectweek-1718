import * as React from 'react';

import { login, StudentInformation } from 'rest';


interface IProps
{
    onLogin(studentId : string, firstName : string, lastName : string) : void;
}

interface IState
{
    login: string;
    password: string;
}

export default class LoginScreen extends React.Component<IProps, IState>
{
    constructor(props : any)
    {
        super(props);

        this.state = { login: "", password: "" };
    }

    render()
    {
        return (
            <div className="login-screen">
                <div className="header">
                    Projectweek 2017
                </div>
                <div className="controls">
                    <input type="text" value={this.state.login} placeholder="r-nummer" onChange={(e) => this.onLoginChanged(e.currentTarget.value)} />
                    <input type="password" value={this.state.password} placeholder="paswoord" onChange={(e) => this.onPasswordChanged(e.currentTarget.value)} />
                    <input type="button" value="Ok" onClick={() => this.onLogin()} />
                </div>
            </div>
        );
    }

    private onLoginChanged(login : string) : void
    {
        this.setState( { login } );
    }

    private onPasswordChanged(password : string) : void
    {
        this.setState( { password } );
    }

    private async onLogin() : Promise<void>
    {
        const result = await login(this.state.login, this.state.password);

        if ( result instanceof StudentInformation )
        {
            this.props.onLogin(this.state.login, result.firstName, result.lastName);
        }
        else
        {
            alert(result);
        }
    }
}
