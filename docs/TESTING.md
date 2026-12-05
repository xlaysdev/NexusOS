# NexusOS validation report template

Record results here after testing a generated ISO. Do not mark tests passed without running them.

## GitHub Actions

- Workflow run URL:
- Commit:
- Result:
- ISO size:
- SHA-256:
- Build errors/warnings:

## QEMU

- UEFI boot:
- BIOS boot:
- Live desktop:
- Installer launch:
- Install to disposable virtual disk:
- Installed boot:

## Celeron N6000 target

- CPU / kernel:
- Intel graphics driver:
- Wi-Fi:
- Audio:
- Display resolution:
- VA-API `vainfo`:
- Video playback:
- Idle RAM after 5 minutes:
- zram (`zramctl`):
- swap (`swapon --show`):
- HDD scheduler:
- Windows app tested with Wine:
- Waydroid image initialized:
- Android app tested:
- Waydroid start/stop:

## Known issues

List exact logs, steps to reproduce, and whether the issue occurs in live mode or installed mode.
