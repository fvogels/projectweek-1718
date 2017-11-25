public class PasswordChecker
{
    public boolean check(String password)
    {
        StringBuilder sb = new StringBuilder(password);
        sb.reverse();

        return password.length() == 20 && sb.toString().equals(password);
    }
}
