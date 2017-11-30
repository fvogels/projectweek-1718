import java.security.*;

// P1f7
public class PasswordChecker
{
    public boolean check(String password) throws Exception
    {
        return password.length() == 4 && hash(password).equals("9B5D186C636452258E2E2C4D39470F3BF00A503B");
    }

    private String hash(String string) throws Exception
    {
        try
        {
            MessageDigest sha = MessageDigest.getInstance("SHA-1");

            return toHex(sha.digest(string.getBytes()));
        }
        catch ( NoSuchAlgorithmException e )
        {
            throw new RuntimeException(e);
        }
    }
    
    private String toHex(byte[] bytes)
    {
        return javax.xml.bind.DatatypeConverter.printHexBinary(bytes);
    }
}
