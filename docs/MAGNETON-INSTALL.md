# Native installation: Magneton

Status: planning guide; not yet tested by this fork. Do not use a custom fork image for the first install until the baseline image has booted successfully.

1. Verify the board is Magneton using ChromeOS diagnostics or chrome://system. Back up files and create correct ChromeOS recovery media. Keep the charger connected.
2. Follow [upstream documentation](https://velvet-os.github.io/) and [Magneton notes](https://velvet-os.github.io/chromebooks/systems/corsola/magneton.html). Update ChromeOS before entering developer mode (which wipes local data). Confirm external boot works.
3. Download a Corsola image from [upstream releases](https://github.com/velvet-os/imagebuilder-testimages/releases). Verify provenance and checksum if published. Write it to verified removable media using a trusted imaging tool; do not overwrite internal storage.
4. Boot the removable image with the documented Developer Mode external boot path. Change any default password. Run the baseline tests in HARDWARE.md. Keep audio disabled until the known noise issue is addressed.
5. Before replacing ChromeOS, verify persistent developer boot settings and the exact board's firmware write-protection procedure from authoritative documentation. Never assume a battery-disconnect method applies. Back up firmware securely if changes are required.
6. Verify the actual internal eMMC device and current root device using lsblk and findmnt; audit the installer version and its target selection. Do not assume mmcblk0. Follow upstream internal installation instructions only after checking recovery and obtaining explicit approval to erase the identified device.
7. Boot without removable media, validate the hardware matrix, and test kernel update and rollback before treating this as a daily driver.

No firmware writes or destructive disk commands are automated in this fork. The exact internal install command and persistent boot procedure remain to be verified on this hardware. Do not assume a generic ARM64 Debian ISO, GRUB or PC UEFI works.
