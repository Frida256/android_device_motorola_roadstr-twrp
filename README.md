# OrangeFox Recovery for Motorola Edge 70

## Device specifications

- Codename: roadstr
- Platform: Qualcomm SM8750 (sun)
- Architecture: ARM64
- Kernel: Linux 6.6 GKI
- Boot header version: 4
- Partition scheme: A/B with dedicated recovery
- Ramdisk compression: Legacy LZ4
- Recovery base: OrangeFox fox_16.0

## Development

This tree is being developed from scratch using
the working LineageOS-based device configuration
and verified ROM boot images.

Initial bring-up targets:
- Recovery boot
- Display
- ADB
- Touchscreen

Decryption and installer support will be implemented
after successful initial bring-up.
