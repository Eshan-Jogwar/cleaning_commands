# you can safely just copy paste this in powershell nothing bad will happen
# 1. Clear User Temp Files
Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

# 2. Clear Windows System Temp Files
Remove-Item -Path "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue

# 3. Clear App Launch Cache (Prefetch)
Remove-Item -Path "C:\Windows\Prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue

# 4. Clear Windows Update Peer-to-Peer Cache
Remove-Item -Path "$env:windir\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "Trash cleared." -ForegroundColor Green

