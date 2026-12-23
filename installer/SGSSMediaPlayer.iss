#define MyAppName "SGSS Media Player"
#define MyAppPublisher "SGSS"
#define MyAppURL "https://github.com/English-Hub1/SGSS-Media-Player"
#define MyAppSupportURL "https://discord.gg/sRdgEJmDwp"
#define MyAppUpdatesURL "https://github.com/English-Hub1/SGSS-Media-Player/releases"
#ifndef MyAppVersion
  #define MyAppVersion "1.0.0"
#endif

[Setup]
AppId={{A8FC34AE-5D00-43AF-BA88-C42030D296EF}}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppSupportURL}
AppUpdatesURL={#MyAppUpdatesURL}
DefaultDirName={autopf}\SGSS Media Player
DefaultGroupName=SGSS Media Player
DisableProgramGroupPage=yes
PrivilegesRequired=admin
OutputDir=output
OutputBaseFilename=SGSS-Media-Player-Setup
SetupIconFile=..\Screenbox\Assets\AppIcon.ico
UninstallDisplayIcon={app}\AppIcon.ico
Compression=lzma2/normal
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Files]
Source: "stage\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "Install-SGSSMediaPlayer.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "Uninstall-SGSSMediaPlayer.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "Launch-SGSSMediaPlayer.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\Screenbox\Assets\AppIcon.ico"; DestDir: "{app}"; Flags: ignoreversion

[Run]
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\Install-SGSSMediaPlayer.ps1"" -AppDir ""{app}"""; StatusMsg: "Installing SGSS Media Player package..."; Flags: waituntilterminated runhidden
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\Launch-SGSSMediaPlayer.ps1"""; Description: "Launch SGSS Media Player"; Flags: nowait postinstall skipifsilent runhidden

[UninstallRun]
Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -File ""{app}\Uninstall-SGSSMediaPlayer.ps1"" -AppDir ""{app}"""; Flags: waituntilterminated runhidden; RunOnceId: "UninstallSGSSMediaPlayer"
