import java.util.Random;

// E8tMukNUhp93HTIV
public class PasswordChecker
{
    public boolean check(String password)
    {
        if ( password.length() != 16 )
            return false;

        String alphabet = "abcdefghijklmnopqrstuvwxyzQBCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        Random random = new Random(78132);

        for ( int i = 0; i != password.length(); ++i )
        {
            int index = Math.abs(random.nextInt()) % alphabet.length();
            char c = alphabet.charAt(index);

            if ( password.charAt(i) != c )
                return false;
        }

        return true;
    }
}
