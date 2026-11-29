# Droidspaces Kernel for Samsung Galaxy S20 FE 5G

![Version](https://img.shields.io/badge/version-v1.1.0-blue)
![Android](https://img.shields.io/badge/Android-17-green)
![Kernel](https://img.shields.io/badge/Linux-4.19.325-orange)
![Droidspaces](https://img.shields.io/badge/Droidspaces-All%20Checks%20Passed-brightgreen)
![Status](https://img.shields.io/badge/Status-Device%20Tested-brightgreen)

A custom LineageOS-based kernel for the Samsung Galaxy S20 FE 5G
(r8q), designed to provide native Linux container support using
Droidspaces.

## Status

Version 1.1.0 has been successfully tested on physical hardware.

Android boots successfully, every Droidspaces requirement check
passes, and Linux containers start and operate successfully.

This is the second release of the project and supersedes the
initial experimental v1.0.0 build.

## Tested device

| Component | Details |
| --- | --- |
| Device | Samsung Galaxy S20 FE 5G |
| Model | SM-G781B |
| Codename | r8q |
| Processor | Qualcomm Snapdragon 865 |
| GPU | Adreno 650 |
| Architecture | ARM64 |
| Android | 17 |
| ROM | LineageOS 24.0 |
| Kernel | Linux 4.19.325-cip136-st20 |
| Upstream commit | 2f12e199eb71 |
| Compiler | Android Clang 22.0.2 |
| Root | Magisk |
| Boot layout | Non-A/B |

## Testing results

- [x] Kernel compilation successful
- [x] ARM64 kernel linking successful
- [x] Android boot image reconstruction
- [x] AVB metadata verification
- [x] Original Magisk ramdisk preserved
- [x] Original device trees preserved
- [x] Installation through Magisk
- [x] Successful Android boot
- [x] All Droidspaces requirement checks passed
- [x] Linux container startup successful
- [x] Functional Linux container

## Kernel improvements

- Expanded Linux namespace support.
- PID, IPC and user namespaces.
- System V IPC and POSIX message queues.
- Device and PID cgroup controllers.
- Fair group scheduling and CFS bandwidth support.
- Droidspaces cgroup compatibility changes.
- Devtmpfs support.
- Bridge netfilter and MACVLAN.
- Expanded nftables and IP set support.
- Additional IPv4 and IPv6 NAT support.
- Connection tracking and masquerading.
- Backported faccessat2 syscall.
- Updated ARM64 and ARM32 syscall tables.
- USB Attached SCSI support.
- Preserved Samsung's exFAT driver.
- Retained LTO, CFI, MODVERSIONS and SELinux support.

The complete configuration changes are available in
configs/config-diff.txt.

## Magisk

The successful physical device test used a Magisk-installable
ZIP containing an already Magisk-patched boot image.

Magisk was therefore already present in the tested boot image,
and the existing root installation was preserved.

The personal test installer is specific to the original
boot partition checksum and ROM build.

The public Kernel.zip contains the compiled kernel, not the
personal Magisk ramdisk. It is not directly flashable.

A portable installer must preserve the user's own boot ramdisk,
device trees and compatible boot metadata.

## Compatibility

Confirmed on SM-G781B running LineageOS 24.0 and Android 17.

Other r8q variants and ROM versions have not been independently
tested.

Do not install this kernel on Exynos S20 FE devices.

## Downloads

See the GitHub Releases section.

- Kernel.zip: compiled ARM64 kernel and configuration.
- Source.tar.gz: corresponding patched kernel source.
- SHA256SUMS.txt: release integrity checksums.

## Building from source

See BUILD.md for build instructions.

The exact upstream commit, compiler information, source patch
and kernel configuration are included in this repository.

## Future development

- systemd runtime compatibility testing.
- Docker and Podman.
- Advanced Linux container networking.
- Adreno 650 hardware acceleration.
- Turnip and VirGL.
- KDE Plasma Desktop.
- KDE Plasma Mobile.
- Extended stability, battery and thermal testing.

These features require separate runtime verification.

## Credits

- ravindu644 and Droidspaces contributors:
  https://github.com/ravindu644/Droidspaces-OSS

- LineageOS developers and maintainers:
  https://github.com/LineageOS/android_kernel_samsung_sm8250

- zicstardust and the earlier SM8250 community kernel project.

- Reddit user u/h3lls_itch for earlier community contributions.

- topjohnwu and Magisk contributors:
  https://github.com/topjohnwu/Magisk

- Samsung, Qualcomm, Google and the Linux kernel community.

This is an independent community project and is not an
official LineageOS or Droidspaces kernel release.

## License

The Linux kernel and its modifications retain their applicable
upstream GPL-2.0 licensing terms.

See COPYING and the original source file license notices.

## Disclaimer

Kernel installation modifies the Android boot partition.
An incompatible kernel may prevent Android from booting.

Removing a kernel installer from Magisk does not restore
the previous kernel.
