# Installing Suzerain Access: the mod-only package

You have the mod-only download. Read this file, not the instructions for the complete
download, because the two packages are built differently.

**What is in this package**
- `BepInEx\plugins\SuzerainAccess.dll`, the mod itself.
- `UniversalSpeech.dll`, `JawsBridge32.exe` and, usually, `nvdaControllerClient.dll`, the speech files.
- `Install.cmd` and `install.ps1`, an installer.
- `KEYBOARD.md`, this file, and a `SuzerainAccess-licenses` folder.

**What is NOT in this package**
- There is **no folder named `files`**. That folder exists only in the complete download. This
  package is laid out as the game folder itself, so `BepInEx\plugins` is already at its top level.
- There is **no BepInEx**. You have to install BepInEx yourself, or use the complete download
  instead, which contains it.

**Requirements**
- The Steam version of Suzerain, build 4.0.0.1.215. This is the build the mod was made for; after
  a game update the mod may need an update too.
- BepInEx 6 for Unity IL2CPP, Windows x64, already installed in the game folder (see below).
- A screen reader (NVDA or JAWS), or the Windows voice.

## 1. Make sure BepInEx is installed

Look in the Suzerain game folder, the one that contains `Suzerain.exe`. If it already contains a
`BepInEx` folder, a `dotnet` folder, `winhttp.dll` and `doorstop_config.ini`, BepInEx is installed
and you can go to step 2.

If it does not, either download `SuzerainAccess-<version>-complete.zip` instead, which installs
everything in one step, or install BepInEx by hand:

1. Get **BepInEx 6 for Unity IL2CPP, Windows x64**. The mod was tested with bleeding-edge build
   **788** (6.0.0-be.788). The download is named like
   `BepInEx-Unity.IL2CPP-win-x64-6.0.0-be.788+5b766a3.zip`. BepInEx 5 and the Mono editions of
   BepInEx do **not** work with Suzerain.
2. Extract that zip into the game folder.
3. Start the game once and wait for the main menu. The first start takes several minutes while
   BepInEx prepares the game's code. The game may seem frozen; do not close it. Then close it.

## 2. Install the mod, either way

**With the installer:** extract this whole zip to any folder, for example Downloads, then open the
extracted folder and run **Install.cmd** (select it and press Enter). It finds your Suzerain folder,
checks that BepInEx is there, and copies the mod and the speech files in, reporting each step as
text your screen reader reads. If it says copying failed, run Install.cmd as administrator.

Extract the zip first. If you run Install.cmd from inside the zip window, Windows unpacks only that
one file and the installer cannot find anything to copy.

**By hand:** extract this whole zip straight into the game folder and allow Windows to replace
files. Every file lands where it belongs, because the zip is laid out as the game folder.

## 3. Start the game

Start Suzerain **and wait**. If this is the first start after installing BepInEx or after a game
update, it takes much longer than usual, often several minutes. The game may seem frozen; do not
close it. When the main menu is ready you will hear "Suzerain Access loaded. Press F1 for help,
F9 for settings." Later starts are fast.

NVDA users: if this package does not contain `nvdaControllerClient.dll`, put the 64-bit one from
NV Access's NVDA Controller Client package next to `Suzerain.exe`.

JAWS users: if JAWS is silent inside the game, open JAWS Settings Center, choose Unity Player, go to
Miscellaneous and set Sleep Mode to disabled.

## Checking that it worked

Open `BepInEx\LogOutput.log` in the game folder. It should contain `Loading [Suzerain Access`
followed by the version number. If the file does not exist, BepInEx did not start: check that
`winhttp.dll` is next to `Suzerain.exe`.

## Uninstalling

- To turn off only the mod: delete `BepInEx\plugins\SuzerainAccess.dll`.
- To remove BepInEx completely: delete `winhttp.dll`, `doorstop_config.ini`, and the `BepInEx` and
  `dotnet` folders.

Keys: see `KEYBOARD.md`. Press F1 in the game to hear all of them.
