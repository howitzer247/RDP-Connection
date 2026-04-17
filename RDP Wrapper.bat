RDP Wrapper 

Package
https://github.com/stascorp/rdpwrap/releases/tag/v1.6.2

ini patch
https://github.com/sebaxakerhtc/rdpwrap.ini

Follow The Command Line 

reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services" /v fSingleSessionPerUser /t REG_DWORD /d 0 /f

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fSingleSessionPerUser /t REG_DWORD /d 0 /f

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v MaxInstanceCount /t REG_DWORD /d 50 /f

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server\WinStations\RDP-Tcp" /v MaxConnections /t REG_DWORD /d 50 /f

sc config TermService type= own

net stop termservice
net start termservice


DONE
