$pkg = Get-AppxPackage -Name "SGSS.MediaPlayer" | Select-Object -First 1
if ($pkg) {
    Start-Process "shell:AppsFolder\$($pkg.PackageFamilyName)!App"
}
