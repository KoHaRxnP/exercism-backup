static class LogLine
{
    public static string Message(string logLine)
    {
        string trimed = logLine.Trim();
        if (trimed.StartsWith("[ERROR]:"))
        {
            return trimed[8..].Trim();
        } else if (trimed.StartsWith("[WARNING]:"))
        {
            return trimed[10..].Trim();
        } else if (trimed.StartsWith("[INFO]:"))
        {
            return trimed[7..].Trim();
        } else
        {
            return logLine.Trim();
        }
    }

    public static string LogLevel(string logLine)
    {
        string trimed = logLine.Trim();
        if (trimed.StartsWith("[ERROR]:"))
        {
            return "error";
        } else if (trimed.StartsWith("[WARNING]:"))
        {
            return "warning";
        } else if (trimed.StartsWith("[INFO]:"))
        {
            return "info";
        } else
        {
            return "";
        }
    }

    public static string Reformat(string logLine)
    {
        return $"{Message(logLine)} ({LogLevel(logLine)})";
    }
}
