NKPatcher 1.2 (U25): changes from NKPatcher 11 U04

soilengreen and Claude (Anthropic) 2026

Settings file: E:\NKP12\nkpatcher.ini
Read at boot, before anything else is patched. NKPatcher reads up to 8 KB of it.
Keys: LED, FAN, VIDEO (default / force 480p / VGA), FLICKER, SHADOWC, HDD (F or F+G), BIOSCHECK, DASH, DUALBOOT, LED_DUALBOOT, DASH_DUALBOOT, IGR_DASH, IGR_GAME, IGR_FULL and REPEATMODE.
Missing or invalid values fall back to config.inc.
Paths can use C: E: F: G: X: Y: Z: or \Device\..., up to 127 characters.
The file is not shipped in the pack. NKPConfig, the on-console editor, writes it complete and commented.
Original BIOS check
Runs first at boot. NKPatcher reads the 1 MB flash the way EvoX backs it up and compares its CRC32 with the 9 Microsoft retail BIOSes (3944 to 5838).
Non-original BIOS (Cerbios, X2…): NKPatcher patches nothing and only launches the dashboards, keeping dual boot.
BIOSCHECK = 0 skips the check and always patches.
CCI support (compressed ISO, Repackinator / Cerbios format)
The virtual DVD drive mounts .cci images as well as ISO. Sectors are decompressed with LZ4 as they are read, and split images (name.1.cci, name.2.cci) work.
CCI reads run on a dedicated kernel thread. Requests are queued and completed asynchronously, so they also work when they arrive at raised IRQL. This fixed games that froze, such as Frogger: Ancient Shadow at "Press Start".
A loader patch (PC .bat, or NKPConfig on the console) lets the Repackinator Hermes loader accept .cci under NKPatcher. The original is kept as default.xbe.cerbios.
Video fixes (in-memory game patches by Title ID; files on disk are never touched)
REPEATMODE (U25, on by default). On a v1.6 Xbox, some games in 480p (Serious Sam, Fable, Panzer Dragoon Orta…) showed a scrambled picture when launched from a dashboard, yet looked right after an IGR back to the game.
Cause: the game asks for exactly the same video mode both times. From the dashboard the kernel does a full mode change; after the IGR it takes its "same mode" short path.
Fix: NKPatcher now calls AvSetDisplayMode twice with the same values, so the second call takes the short path.
Result: Rocky5's "480p Game Loaders" are no longer needed. Tested with 480p and 720p enabled, with a 720p game, and with Kung Fu Chaos (unchanged).
Per-game flags in the patch table:
GPF_NOFORCE lets the game choose its own mode instead of forced 480p.
GPF_FULLMODE makes the kernel always do the full mode change for that game.
GPF_FIELD answers the "which field is shown" query from the video chip.

Kung Fu Chaos (NTSC) uses GPF_NOFORCE and plays correctly in 480i.

Bugs fixed:
The flicker filter was always on.
The Macrovision patch also cancelled MACROVISION_COMMIT.
The IGR hook changed the ECX and EDX registers.
With VIDEO = 1 the console got stuck in a reboot loop.

All of these could corrupt the picture or block booting.

In-Game Reset (configured like Cerbios)
Three button combinations, set in the ini: quick reboot to the dashboard, quick reboot back to the running game, or full reboot.
Dashboards and boot
Dashboard lists: three normal dashes and three tray-open (dual boot) dashes, plus three rescue dashes with their own LED colour. NKPatcher launches the first one that exists.
CLOCK_MIN: if the clock is set earlier than this date, it is moved forward to it.
ernie.asm: a list of fallback dashboards.
Removed
Removed:
runtime config;
PATCH_BACK;
Xbox Live block;
virtual EEPROM;
tri boot and king boot;
clock.xbe check;
the old .bin settings files.
Debug options (compile-time, for tests only)
CCI_DEBUG_LOG writes cci_log.txt, a ring buffer of CCI activity.
GAME_DEBUG writes video_log.txt, with every XBE started, each AvSetDisplayMode call and each XC_VIDEO read.
KERNEL_DUMP saves the kernel in memory to disk.
DEBUG_LED shows boot progress on the LED.
Build
Built with NASM 0.98 (make_nkp12.bat); all short and near jumps are checked.
The output is evoxdash.xbe, habibi-signed. The XBE title is NKP-V12_U25.
Credits
rmenhal (NKPatcher, UDE/UXE/ndure exploits)
Team EvolutionX (EvoX, M7, M8+, BIOS backup method)
oz_paulb (LBA48)
Xman954 (1.1)
DUS
Team Cerbios (IGR config, Macrovision, GPF_FULLMODE/GPF_FIELD ideas)
Team Resurgent (CCI and Hermes loader)
Yann Collet (LZ4)
XBpartitioner, Phoenix Bios Loader
soilengreen and Claude (Anthropic) (1.2)

Rocky5 is not in the readme's credits. Since his loaders led to finding the REPEATMODE fix, it may be fair to add him as "Rocky5 (480p Game Loaders, which led to REPEATMODE)". Tell me if you want me to add him in the readme too.
