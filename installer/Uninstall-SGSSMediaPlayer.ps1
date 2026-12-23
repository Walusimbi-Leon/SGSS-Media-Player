param(
    [Parameter(Mandatory = $true)]
    [string]$AppDir
)

$ErrorActionPreference = "Continue"

Write-Host "Removing SGSS.MediaPlayer AppX package..."
Get-AppxPackage -Name "SGSS.MediaPlayer" -AllUsers | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
Get-AppxPackage -Name "SGSS.MediaPlayer" | Remove-AppxPackage -ErrorAction SilentlyContinue

$shortcutPath = Join-Path ([Environment]::GetFolderPath("CommonPrograms")) "SGSS Media Player.lnk"
if (Test-Path $shortcutPath) {
    Remove-Item -Path $shortcutPath -Force -ErrorAction SilentlyContinue
}

$certFile = Get-ChildItem -Path $AppDir -Filter "*.cer" | Select-Object -First 1
if ($certFile) {
    $cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2($certFile.FullName)
    foreach ($storeName in @("TrustedPeople", "Root")) {
        $storePath = "Cert:\LocalMachine\$storeName\$($cert.Thumbprint)"
        if (Test-Path $storePath) {
            Remove-Item -Path $storePath -Force -ErrorAction SilentlyContinue
        }
    }
}
