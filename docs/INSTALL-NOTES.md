# NexusOS installation notes

## Before installing

1. Back up every file you need from the target HDD.
2. Boot the live ISO and check Wi-Fi, sound, display resolution, suspend and video playback.
3. Use Calamares only after verifying the destination disk by model and capacity.
4. Prefer manual partitioning during this prototype phase. Do not rely on unattended partition recipes.

## Suggested partitioning

For UEFI boot on a 500 GB disk:
- EFI System Partition: 512 MiB FAT32, mounted at `/boot/efi`
- Root: 60 GiB ext4, mounted at `/`
- Home: remaining disk space ext4, mounted at `/home`

For ext4 on a mechanical HDD, the installer can use `noatime` in mount options to reduce metadata writes. This is a user-selectable install setting; the live ISO cannot safely rewrite an existing disk's fstab.

Legacy BIOS/MBR partitioning differs; use Calamares/manual installer guidance and verify boot mode before partitioning.

## Post-install

- Check that the Intel firmware and Mesa packages are present.
- Check zram with `zramctl`, swap with `swapon --show`, and memory with `free -h`.
- Check video acceleration with `vainfo`.
- Run `nexusos-enable-wine32` only if a Windows app needs 32-bit Wine components.
- Run `nexusos-waydroid-install` to initialize the Android image; it downloads a sizable system image. Then launch/stop Waydroid from the desktop shortcuts or helper commands.

## Safety

Installation and partitioning can erase data. Always use a disposable QEMU disk for initial testing and keep an independent backup of important files.
