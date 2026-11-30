# Magneton hardware and test matrix

Target: Lenovo IdeaPad Slim 3 Chromebook 14M868 (Magneton, Corsola, MediaTek MT8186, ARM64). Expected Mali-G52 graphics; 8 GB RAM and 128 GB eMMC are reported configuration details, not verified by this repository.

References: [upstream Corsola README](https://github.com/velvet-os/imagebuilder/blob/main/systems/chromebook_corsola/readme.md), [Magneton documentation](https://velvet-os.github.io/chromebooks/systems/corsola/magneton.html), [upstream issue 228](https://github.com/velvet-os/imagebuilder/issues/228).

Upstream lists the Lenovo MT8186 model as working and notes that most hardware works to some extent. No physical tests have yet been recorded in this fork.

| Component | Fork status | Test |
|---|---|---|
| Board and memory | Pending | Device tree model, lscpu, free -h |
| External and internal boot | Pending | Cold boot/reboot, identify boot device |
| eMMC | Pending | lsblk, findmnt; non-destructive checks |
| Panfrost GPU | Pending | DRM nodes, kernel log, glxinfo -B; confirm non-software renderer |
| Wayland / Vulkan | Pending | Session type; vulkaninfo --summary; verify real renderer |
| Video decoding | Pending | Determine actual V4L2/VA-API capabilities and test playback |
| Wi-Fi, Bluetooth | Pending | Connect and reconnect |
| Keyboard, touchpad, USB-C | Pending | Manual functional tests |
| Audio | Disabled upstream | Investigate noise warning before enabling |
| Webcam | Pending | Capture test |
| Battery, suspend and thermals | Pending | Baseline power, wake, temperature and charge checks |
| Kernel update / rollback | Pending | Boot new and known-good kernel |

## Read-only baseline commands (native Debian)

Run `make hardware-report` from the development checkout for a passive, minimal inventory. Review before sharing; it does not perform graphics or boot tests.
Run as a normal user except where permissions require sudo. Some tools are optional; record missing tools rather than interpreting them as hardware failures.

```bash
tr -d '\000' </proc/device-tree/model; echo
uname -a
cat /etc/os-release
lscpu
free -h
lsblk -o NAME,SIZE,TYPE,MODEL,RM,TRAN,MOUNTPOINTS
findmnt /
ls -l /dev/dri
glxinfo -B
vulkaninfo --summary
sudo dmesg | grep -Ei 'panfrost|drm|mt8186'
```

Record date, image SHA256, kernel, Mesa, firmware, result and relevant redacted logs for every test. Do not publish serial numbers, MAC addresses or other personal identifiers.
