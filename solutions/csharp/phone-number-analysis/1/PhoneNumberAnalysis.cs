public static class PhoneNumber
{
    public static (bool IsNewYork, bool IsFake, string LocalNumber) Analyze(string phoneNumber)
    {
        return (
            IsNewYork: phoneNumber.StartsWith("212"),
            IsFake: phoneNumber[4..7] == "555",
            LocalNumber: phoneNumber[^4..]
        );
    }

    public static bool IsFake((bool IsNewYork, bool IsFake, string LocalNumber) phoneNumberInfo)
    {
        return phoneNumberInfo.IsFake;
    }
}
