; Inno Setup script for Echo Desktop (Windows x64)
; Build locally after `flutter build windows --release`:
;   iscc windows\installer\echo.iss

#ifndef MyAppVersion
  #define MyAppVersion "0.1.0"
#endif

#ifndef MySourceDir
  #define MySourceDir "..\..\build\windows\x64\runner\Release"
#endif

#ifndef MyOutputDir
  #define MyOutputDir "..\..\dist\desktop"
#endif

#ifndef MyOutputBaseFilename
  #define MyOutputBaseFilename "echo-desktop-windows-x64-setup"
#endif

[Setup]
AppId={{8E7C4D3B-4A6E-4B1E-9C35-2F7E4A6D8E10}
AppName=Echo
AppVersion={#MyAppVersion}
AppVerName=Echo {#MyAppVersion}
AppPublisher=Echo
AppMutex=Local\EchoDesktopAppSingleInstanceMutex
DefaultDirName={autopf}\Echo
DefaultGroupName=Echo
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
OutputDir={#MyOutputDir}
OutputBaseFilename={#MyOutputBaseFilename}
SetupIconFile=..\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\echo.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#MySourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Echo"; Filename: "{app}\echo.exe"
Name: "{group}\Uninstall Echo"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Echo"; Filename: "{app}\echo.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\echo.exe"; Description: "{cm:LaunchProgram,Echo}"; Flags: nowait postinstall skipifsilent
