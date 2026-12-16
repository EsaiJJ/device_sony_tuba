# Sony Xperia XA (tubass, F3111) - LineageOS 16.0 (Android 9.0 Pie) Porting Notes

## Target / constraints (confirmed)
- Device: Sony Xperia XA F3111 (single SIM), board `tubass`
- SoC: MediaTek MT6755 (Helio P10), GPU Mali-T860MP2
- LOS target: **LineageOS 16.0 (Android 9.0 Pie)** (NOT Android 11)
- Tree style: **non-Treble / legacy** (`TARGET_COPY_OUT_VENDOR := system/vendor`, no `BOARD_VENDORIMAGE_*`, no separate vendor partition)
- Build profile: **no-telephony test build** — no calls, SMS/MMS, mobile data, RIL, modem boot, LTE, or IMS. Wi-Fi/BT-only target for development/testing.
- Kernel base: **Sony `kernel_sony_tuba` (3.18, los-14.1)** for board-specific DTS/drivers (LCM/touch/battery/camera). Meizu `android_kernel_meizu_mt6755` (lineage-16.0) is reference-only for Pie/3.18 backports.
- Connectivity: **MT6630 WCN combo** (Wi-Fi/BT/GPS/FM) via `wmt_drv/stp` + `wmt_loader` userspace. **Not MT7603**.
- Partitions (F3111): boot/recovery 16MB, system ~2.6GB, cache ~256MB, userdata ~11.4GB, no dedicated `/vendor`.

## Current status
| Subsystem | Status | Notes |
|---|---|---|
| Repo manifest / local sources | WIP (sync in progress) | `android-los16/.repo/local_manifests/local_manifests.xml` points to EsaiJJ forks (`lineage-16.0`) + Meizu refs. Full LOS 16.0 sync started locally (large). |
| Device tree (tubass) | WIP/boot-bringup skeleton | Ported from `SonyCustoms/device_sony_tuba` los-14.1 to `device/sony/tubass` lineage-16.0 naming; Pie-era makefiles/props/HIDL manifest; legacy vendor-in-system. Not build-tested yet. |
| Vendor tree (tubass) | WIP | Forked from `SonyCustoms/vendor_sony_tuba`; renamed make includes to `tubass-vendor*.mk` and paths to `vendor/sony/tubass`. Blob compatibility with Pie still unverified. |
| Kernel (Sony 3.18 base) | WIP | Using Sony `kernel_sony_tuba` los-14.1 as base (has `tubass_defconfig`/MT6755 DTS). `android_kernel_meizu_mt6755` (lineage-16.0) cloned as reference for binder/netfilter/selinux/backports only. No Pie-kernel patches applied yet. |
| Display / graphics (Mali-T860MP2 / MTK HWC) | Not tested | Legacy MTK HWC flags kept; HIDL allocator/mapper/composer declared. Needs blob+HWC validation. |
| Audio (MT6351) | Not tested | audio@2.0 HIDL declared; legacy XML/config copied; MTK audio HAL blobs/service bringup pending. |
| Wi-Fi (MT6630) | Not tested | Kept MT6630/wmt mt66xx stack (not MT7603). wifi@1.0/supplicant@1.0 manifest for bringup; needs wmt_loader/conn launcher + firmware validation. |
| Bluetooth (MT6630) | Not tested | BT 1.0 HIDL declared; MT6630 combo via stp/wmt assumed. |
| Modem/RIL (MTK) | Disabled by request | No RIL/call/SMS/4G stack. Telephony packages and RIL/modem props/blobs/init removed; `ro.radio.noril=true`. |
| Sensors | Not tested | sensors@1.0 declared; legacy blobs present in vendor. |
| Camera | Not tested | camera.provider@2.4 legacy/0 declared; Sony sensor/blob bringup pending. |
| Fingerprint | Unknown/WIP | Fingerprint blobs/nodes present in vendor/ueventd; HAL not wired (add only if hardware confirmed). |
| SELinux | Permissive | `androidboot.selinux=permissive`, `SELINUX_IGNORE_NEVERALLOWS := true` for bringup. |

## Key fixes applied (vs original plan)
- Corrected LOS 16.0 to **Android 9.0 Pie** (removed Android 11 assumptions).
- Kept **Sony MT6755 kernel base** instead of Meizu kernel base (Meizu kept as reference only).
- Kept **MT6630 WCN** (not MT7603).
- Kept **non-Treble/no vendor partition** layout.
- Use `lunch lineage_tubass-userdebug` / `breakfast tubass`. This target is intentionally no-telephony.

## Next build steps (on a full LOS 16.0 tree)
```bash
source build/envsetup.sh
lunch lineage_tubass-userdebug
mka bacon -j$(nproc)
```

## Known risks / TODO
- Full `repo sync` for lineage-16.0 is complete locally.
- MTK legacy HALs (camera/audio/GPS) may need Pie HIDL service wrappers or shim libraries (`TARGET_LD_SHIM_LIBS`). RIL is intentionally disabled.
- Kernel 3.18 may need Pie backports (binder, netfilter, selinux, pstore, ashmem) — reference `ReMeizu/android_kernel_meizu_mt6755` lineage-16.0 commits.
- Verify fstab/partition sizes against actual F3111 partition table before flashing.
- Move from permissive SELinux to enforcing after boot.


## Host build-environment fixes (local tree only)

- LOS 16.0 prebuilt clang needs `libtinfo.so.5`. Copy the library from the AOSP
  host sysroot into a separate directory and set `LD_LIBRARY_PATH` to that dir.
- LOS 16.0 contains Python 2 build scripts. On Python 3-only hosts, port these
  locally: `build/make/tools/check_radio_versions.py`,
  `build/make/tools/post_process_props.py`, `external/clang/clang-version-inc.py`,
  `bionic/libc/fs_config_generator.py`, and `system/sepolicy/build/file_utils.py`.
  Switch `system/sepolicy/build/Android.bp` to `py3` for `build_sepolicy`.
- The GCC wrapper scripts use `/usr/bin/python`; repoint their shebang to
  `#!/usr/bin/env python3` locally.
- Put the in-tree GCC and JDK 8 directories on `PATH` after `lunch`.
- Sony 3.18 kbuild needs `HOSTCFLAGS=-fcommon` on modern hosts; this is set via
  `TARGET_KERNEL_ADDITIONAL_FLAGS` in `BoardConfig.mk`.

## Build status

- `lunch lineage_tubass-userdebug` passes.
- `mka -j8 bootimage` completed successfully on 2026-12-15.
- `mka -j8 recoveryimage` completed successfully on 2026-12-16.
- Output: `out/target/product/tubass/boot.img` (with Sony 3.18.35 kernel and
  `Image.gz-dtb`).
- `depmod` warnings about missing `modules.builtin.modinfo` and empty vendor
  depmod inputs are non-fatal for this bring-up build.
- Recovery output: `out/target/product/tubass/recovery.img` (built from the same
  Sony 3.18 kernel and tubass device tree). Use `fastboot boot`, not flash, for
  bring-up.
- Next milestone: full `mka bacon` and first boot test; subsystem validation is
  still pending.
