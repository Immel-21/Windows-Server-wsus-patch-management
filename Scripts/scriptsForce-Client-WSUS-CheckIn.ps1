# Run as Administrator on CLIENT01.Lab-test.local
gpupdate /force

# Verify WSUS GPO Registry Keys
Get-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" |
    Select-Object WUServer, WUStatusServer, TargetGroup

# Trigger Windows Update detection and reporting to SRV-WSUS
UsoClient StartScan
