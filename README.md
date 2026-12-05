# NexusOS

**NexusOS** is an experimental lightweight Debian 13 (Trixie) live ISO for x86-64 PCs, focused on Intel Jasper Lake systems such as the Celeron N6000.

> **Status: initial prototype.** The GitHub Actions pipeline is being brought up. An artifact is not considered a usable release until the ISO has booted in QEMU and target hardware, and the installer has been tested on a disposable disk.

## Planned features

- Debian stable amd64, built with `live-build`
- LXQt + Openbox + LightDM
- Intel graphics firmware, Mesa, VA-API and Vulkan userspace
- Calamares graphical installer using Debian's packaged settings as a baseline
- Wine for compatible Windows programs (including opt-in i386 multiarch helper)
- Waydroid from Debian Trixie backports, started only when requested; Weston nested Wayland session for X11 desktops
- zstd zram, earlyoom, restrained journald storage and HDD-friendly ext4 guidance
- GitHub Actions ISO build, SHA-256 checksum and downloadable artifact

## Target hardware

- Intel Celeron N6000 / Jasper Lake, x86-64 (does **not** support AVX)
- Intel UHD integrated graphics
- 4 GB RAM
- SATA HDD around 500 GB

## Important limitations

- Windows programs that require AVX or unsupported Windows APIs will not run under Wine. Wine is compatibility software, not a Windows virtual machine.
- Waydroid is a Linux container running Android userspace, not an Android emulator. It needs working Binder support, a Wayland compositor and graphics compatibility. Some APKs are ARM-only, require Play Integrity/Google services, or may not work on this machine.
- Waydroid can use several GB of RAM. It is intentionally not auto-started.
- An idle RAM goal below 700 MB is a tuning target, not a promise; measure after boot.
- Calamares is included with Debian's settings baseline. NexusOS-specific branding and a fully tested install profile are still future work. Use manual partitioning: suggested UEFI layout is EFI system partition + 60 GB ext4 `/` + remaining space ext4 `/home`; back up data first.
- The ISO build does not test physical hardware or perform an install. Never use an installer on a disk containing important data until the install path has been tested and backups exist.

## Build via GitHub Actions

1. Open the repository's **Actions** tab.
2. Select **Build NexusOS ISO**.
3. Press **Run workflow**.
4. When it completes, download the `nexusos-iso` artifact and `SHA256SUMS` from the run.

The runner uses Debian Trixie amd64 and `live-build`. Build output is uploaded as an Actions artifact rather than committed to Git. Artifacts expire according to workflow retention settings.

## Local build (Debian Trixie amd64)

```bash
sudo apt update
sudo apt install live-build debootstrap xorriso squashfs-tools grub-pc-bin grub-efi-amd64-bin mtools dosfstools syslinux-utils isolinux
sudo chmod +x config/hooks/*.hook.chroot
sudo bash ./scripts/build-iso.sh
```

The build needs a reliable internet connection, several GB of free space, and root privileges for live-build. Do not run it on a low-space system.

## Scripts

- `scripts/build-iso.sh` — configure and build the ISO
- `scripts/waydroid-start.sh` — start Waydroid with a nested Weston session
- `scripts/waydroid-stop.sh` — stop Waydroid and the nested compositor
- `scripts/install-waydroid.sh` — install/initialize Waydroid after install if missing
- `scripts/enable-wine32.sh` — opt-in i386 architecture + Wine 32-bit support

## Testing checklist

- [ ] GitHub Actions build completes and ISO checksum verifies
- [ ] QEMU UEFI boot reaches LXQt desktop
- [ ] QEMU legacy BIOS boot (if enabled by bootloader config)
- [ ] Live desktop on Celeron N6000 / Intel UHD
- [ ] Calamares launches and completes install to disposable virtual disk
- [ ] Installed system boots with working Wi-Fi/audio/video
- [ ] Idle RAM, zram and swap behavior recorded
- [ ] VA-API checked with `vainfo` and video playback
- [ ] Wine tested with a simple non-AVX Windows app
- [ ] Waydroid start/stop and Android app launch confirmed

## Legal

NexusOS includes redistributable packages from Debian repositories. It does not bundle proprietary Windows software, Google Play, paid apps, or copyrighted game/app payloads. Debian and upstream project trademarks belong to their respective owners.
