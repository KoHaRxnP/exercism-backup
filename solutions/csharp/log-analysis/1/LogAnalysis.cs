public static class LogAnalysis 
{
    public static string SubstringAfter(this string log, string split)
    {
        return log.Split(split)[1];
    }

    public static string SubstringBetween(this string log, string previous, string forward)
    {
        return log[(log.IndexOf(previous) + previous.Length)..log.IndexOf(forward)];
    }
    
    public static string Message(this string log)
    {
        return log.SubstringAfter(": ");
    }

    public static string LogLevel(this string log)
    {
        return log.SubstringBetween("[", "]");
    }
}