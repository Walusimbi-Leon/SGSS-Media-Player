param(
    [Parameter(Mandatory = $true)]
    [string]$AppDir
)

$ErrorActionPreference = "Stop"

$certFile = Get-ChildItem -Path $AppDir -Filter "*.cer" | Select-Object -First 1
if (-not $certFile) {
    throw "Signing certificate (.cer) not found in $AppDir"
}

Write-Host "Installing certificate $($certFile.Name) into LocalMachine\TrustedPeople and LocalMachine\Root..."
Import-Certificate -FilePath $certFile.FullName -CertStoreLocation "Cert:\LocalMachine\TrustedPeople" | Out-Null
Import-Certificate -FilePath $certFile.FullName -CertStoreLocation "Cert:\LocalMachine\Root" | Out-Null

$depPaths = @()
$depsDir = Join-Path $AppDir "Dependencies"
if (Test-Path $depsDir) {
    $depPaths = Get-ChildItem -Path $depsDir -Recurse -File |
        Where-Object { $_.Extension -in ".appx", ".msix" } |
        Select-Object -ExpandProperty FullName
}

$msixFile = Get-ChildItem -Path $AppDir -File |
    Where-Object { $_.Extension -in ".msix", ".msixbundle" } |
    Select-Object -First 1

if (-not $msixFile) {
    throw "App package (.msix/.msixbundle) not found in $AppDir"
}

Write-Host "Installing SGSS Media Player package $($msixFile.Name)..."
if ($depPaths.Count -gt 0) {
    Add-AppxPackage -Path $msixFile.FullName -DependencyPath $depPaths -ForceApplicationShutdown -ErrorAction Stop
} else {
    Add-AppxPackage -Path $msixFile.FullName -ForceApplicationShutdown -ErrorAction Stop
}

$pkg = Get-AppxPackage -Name "SGSS.MediaPlayer" | Select-Object -First 1
if ($pkg) {
    $shell = New-Object -ComObject WScript.Shell
    $shortcutPath = Join-Path ([Environment]::GetFolderPath("CommonPrograms")) "SGSS Media Player.lnk"
    $shortcut = $shell.CreateShortcut($shortcutPath)
    $shortcut.TargetPath = "explorer.exe"
    $shortcut.Arguments = "shell:AppsFolder\$($pkg.PackageFamilyName)!App"
    $shortcut.IconLocation = Join-Path $AppDir "AppIcon.ico"
    $shortcut.Save()
}

Write-Host "SGSS Media Player installed successfully!"
