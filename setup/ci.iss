; Installer built by .github/workflows/build.yml, following CheckerBoard64.iss.
; The workflow passes /DBits, /DAppVersion and /DSourceDir.

#if Bits == "64"
  #define Name "CheckerBoard64"
  #define Exe "checkerboard64.exe"
#else
  #define Name "CheckerBoard"
  #define Exe "checkerboard.exe"
#endif

[Setup]
AppName={#Name}
AppVerName={#Name} version {#AppVersion}
AppPublisher=Martin Fierz
DefaultDirName={commonpf32}\CheckerBoard
UsePreviousAppDir=no
AppendDefaultDirName=yes
#if Bits == "64"
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
#endif
DefaultGroupName=CheckerBoard
DisableProgramGroupPage=no
OutputBaseFilename=CheckerBoardSetup{#Bits}.{#AppVersion}
Compression=lzma/ultra
SolidCompression=yes
UsedUserAreasWarning=no
DirExistsWarning=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Tasks]
Name: startmenu; Description: Create a start menu entry
Name: desktopicon; Description: Create a desktop shortcut

[Icons]
Name: "{commonprograms}\CheckerBoard\{#Name}"; Filename: "{app}\{#Exe}"; WorkingDir: "{app}"; Tasks: startmenu
Name: "{commondesktop}\{#Name}"; Filename: "{app}\{#Exe}"; WorkingDir: "{app}"; Tasks: desktopicon
