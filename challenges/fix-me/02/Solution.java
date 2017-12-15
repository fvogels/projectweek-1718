class Solution
{
    public static void main(String[] args)
    {
        double result = sum(0, 100, 1.0 / 5.0);

        System.out.println(Math.round(result));
    }

    public static double sum(double a, double b, double step)
    {
        double total = 0;

        while ( a < b + step / 2 )
        {
            total += a;
            a += step;
        }

        return total;
    }
}