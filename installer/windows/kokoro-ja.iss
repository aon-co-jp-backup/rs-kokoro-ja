; kokoro-ja Windows installer (Inno Setup, per user, no administrator rights).
; Keep AppId unchanged: installing a newer version then replaces the older one in place.
; Build: put the built files in a folder and run  ISCC /DMyAppVersion=1.2.3 /DSrcDir=<folder> this.iss
#define MyAppName "kokoro-ja"
#ifndef MyAppVersion
  #define MyAppVersion "0.0.0"
#endif
#ifndef SrcDir
  #define SrcDir "..\..\target\release"
#endif

[Setup]
#ifdef IsArm64
ArchitecturesAllowed=arm64
#endif
AppId={{954FF895-4D5F-5597-9B85-F8A44081CC6B}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher=aon-co-jp
AppPublisherURL=https://github.com/aon-co-jp/rs-kokoro-ja
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
PrivilegesRequired=lowest
ArchitecturesInstallIn64BitMode=x64compatible
DisableProgramGroupPage=yes
Compression=lzma2
SolidCompression=yes
OutputDir=dist
OutputBaseFilename={#MyAppName}-setup
UninstallDisplayIcon={app}\kokoro-ja.exe

[Languages]
Name: "japanese"; MessagesFile: "compiler:Languages\Japanese.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "{#SrcDir}\kokoro-ja.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SrcDir}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SrcDir}\NOTICE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#SrcDir}\README.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName} folder"; Filename: "{app}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
