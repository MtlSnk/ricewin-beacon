$LockWorkStation = Add-Type -Name "Win32LockWorkStation" -PassThru -MemberDefinition @"
    [DllImport("user32.dll")]
    public static extern int LockWorkStation();
"@

if (0 -eq $LockWorkStation::LockWorkStation()) {
    throw 'Failed to lock workstation'
}
