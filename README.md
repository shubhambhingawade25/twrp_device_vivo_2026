# TWRP Device Tree for vivo Y20s (`2026` / `PD2036F_EX` / `mt6765`)

## Device Specifications (Observed via ADB)
- **Manufacturer / Brand:** `vivo`
- **Model:** `vivo Y20s` (`PD2036F_EX`)
- **Device Codename:** `2026`
- **Platform / SoC:** MediaTek `mt6765` (`arm64-v8a`)
- **Android Version:** `10` (SDK `29`, Security Patch `2020-11-01`)
- **Kernel:** `4.9.190+` (`aarch64`)
- **Screen:** `720x1600`, `300` dpi (`portrait_hdpi`)
- **Partitioning:** A-only, Dynamic Partitions (`super`), dedicated `/recovery` (`/dev/block/mmcblk0p2`), `dtbo`, `vbmeta`, `vbmeta_system`, `vbmeta_vendor`
- **Encryption:** FBE (`fileencryption=aes-256-xts`)

## Before Building (Required!)
This scaffold contains the device Makefiles, `recovery.fstab`, `twrp.flags`, and GitHub Actions workflow, **except** the stock prebuilt kernel binary and exact boot image offsets (which must be extracted from your stock `recovery.img` or `boot.img`):

1. Obtain your stock `recovery.img` for `PD2036F_EX`.
2. Unpack it (e.g., using `unpackbootimg` or `twrpdtgen`) and place the extracted kernel at:
   ```
   prebuilt/Image.gz-dtb
   ```
   (If your stock `recovery.img` includes a separate `dtb.img` or `dtbo.img`, place them in `prebuilt/` and uncomment `TARGET_PREBUILT_DTB` / `BOARD_PREBUILT_DTBOIMAGE` in `BoardConfig.mk`.)
3. Verify and update `BoardConfig.mk` with the exact values from your unpacked `recovery.img`:
   - `BOARD_KERNEL_CMDLINE`
   - `BOARD_KERNEL_BASE`, `BOARD_KERNEL_PAGESIZE`, `BOARD_RAMDISK_OFFSET`, `BOARD_KERNEL_TAGS_OFFSET`
   - `BOARD_BOOTIMG_HEADER_VERSION`
   - `BOARD_RECOVERYIMAGE_PARTITION_SIZE`
   - `BOARD_SUPER_PARTITION_SIZE` / `BOARD_MAIN_SIZE`

## Building on GitHub Actions
1. Push this directory as a GitHub repository.
2. Go to the **Actions** tab -> **Build TWRP for vivo Y20s (2026 / PD2036F_EX)** -> **Run workflow**.
3. Download the compiled `recovery.img` from the workflow's **Artifacts** section.
