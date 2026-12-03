#define PublishPath AddBackslash(SourcePath) + "bin\publish\DeWitsAIRA"
#define ApplicationName PublishPath + "\DeWitsAIRA.exe"
#define ApplicationVersion GetFileVersion(ApplicationName)
#define ApplicationIcon AddBackslash(SourcePath) + "DeWit.ico"

[Setup]
AppId={{62cdcada-e7b9-4b61-9f8d-c13d98c74480}
AppName=DeWit's Awesome iRacing App
AppVersion={#ApplicationVersion}
AppCopyright=Based on the original work by Marvin Herbold
AppPublisher=DeWit
WizardStyle=modern
DefaultDirName={autopf}\DeWitsAIRA
DefaultGroupName=DeWitsAIRA
UninstallDisplayIcon={app}\DeWitsAIRA.exe
Compression=lzma2
SolidCompression=yes
OutputBaseFilename=DeWitsAIRA-Setup-{#ApplicationVersion}
OutputDir=userdocs:DeWitsAIRA-Installer
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
SetupIconFile="{#ApplicationIcon}"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}";

[Files]
Source: "{#PublishPath}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\DeWit's Awesome iRacing App"; Filename: "{app}\DeWitsAIRA.exe"
Name: "{userdesktop}\DeWit's Awesome iRacing App"; Filename: "{app}\DeWitsAIRA.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\DeWitsAIRA.exe"; Description: "{cm:LaunchProgram,{cm:AppName}}"; Flags: nowait postinstall skipifsilent

[CustomMessages]
LaunchProgram=Start DeWit's Awesome iRacing App
