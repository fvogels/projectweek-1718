public class PasswordChecker
{
    public boolean check(String password)
    {
        String pw = "F1sMJjqK";

        return password.length() == 16 && 
            password.startsWith(pw) &&
            password.endsWith(pw);
    }
}
