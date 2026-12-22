# Run as Administrator on SRV-WSUS.Lab-test.local
Install-WindowsFeature -Name UpdateServices, UpdateServices-WidDB, UpdateServices-Services, UpdateServices-RSAT, UpdateServices-API, UpdateServices-UI -IncludeManagementTools

# Create dedicated storage directory on E: drive and run post-install configuration
New-Item -Path "E:\WSUS" -ItemType Directory -Force
& "C:\Program Files\Update Services\Tools\wsusutil.exe" postinstall CONTENT_DIR=E:\WSUS
