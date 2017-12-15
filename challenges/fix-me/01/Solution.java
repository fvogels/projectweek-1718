import java.util.Random;


class Solution
{
    public static void main(String[] args)
    {
        Random random = new Random(48153);
        int result = 0;

        for ( int i = 0; i != 1000; ++i )
        {
            int a = random.nextInt(2000000000);
            int b = random.nextInt(2000000000);

            result ^= middle(a, b);
        }

        System.out.println(result);
    }

    public static long middle(long a, long b)
    {
        return (a + b) / 2;
    }
}