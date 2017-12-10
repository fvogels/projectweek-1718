import * as React from 'react';
import { withRouter } from 'react-router-dom';

import { login } from 'rest';


interface IProps
{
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
        const Button = withRouter( ({history}) => {
            return <input type="button" value="Ok" onClick={() => this.onLogin(history)} />;
        } );

        return (
            <div className="login-screen">
                <div className="header">
                    Projectweek 2017
                </div>
                <div className="controls">
                    <input type="text" value={this.state.login} placeholder="r-nummer" onChange={(e) => this.onLoginChanged(e.currentTarget.value)} />
                    <input type="password" value={this.state.password} placeholder="paswoord" onChange={(e) => this.onPasswordChanged(e.currentTarget.value)} />
                    <Button />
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

    private async onLogin(history : any) : Promise<void>
    {
        console.debug(this.props);

        const result = await login(this.state.login, this.state.password);
        console.debug(result);

        if ( result )
        {
            history.push('/challenges');
        }
        else
        {
            alert("Wrong!");
        }
    }
}
