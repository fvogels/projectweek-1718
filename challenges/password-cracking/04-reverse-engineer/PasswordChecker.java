public class PasswordChecker
{
    public boolean check(String password)
    {
        if ( password.length() != 16 )
            return false;
        
        if ( password.charAt(0) != 'e' )
            return false;
        
        for ( int i = 1; i < password.length(); ++i )
        {
            if ( password.charAt(i - 1) + 1 != password.charAt(i) )
                return false;
        }

        return true;
    }
}
