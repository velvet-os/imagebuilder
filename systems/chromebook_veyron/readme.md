# chromebook veyron

## bootable sd card images

- https://github.com/velvet-os/imagebuilder-testimages/releases/tag/spring-2026-testimages
- https://github.com/velvet-os/imagebuilder/releases/tag/251115-02
- https://github.com/velvet-os/imagebuilder-testimages/releases/tag/spring-release-2025-testimages-round-02 (testimage)
- https://github.com/velvet-os/imagebuilder/releases/tag/231001-02
- https://github.com/velvet-os/imagebuilder/releases/tag/230218-05
- https://github.com/velvet-os/imagebuilder/releases/tag/220820-01
- https://github.com/velvet-os/imagebuilder/releases/tag/220611-02
- https://github.com/velvet-os/imagebuilder/releases/tag/210731-01
- https://github.com/velvet-os/imagebuilder/releases/tag/210613-03
- https://github.com/velvet-os/imagebuilder/releases/tag/210321-01
- https://github.com/velvet-os/imagebuilder/releases/tag/200526-01

## tested systems - working

- medion chromebook s2013 - jaq
- medion chromebook s2015 - mighty
- asus chromebook c201 - speedy
- asus chromebook c100 - minnie
  - see also: https://github.com/velvet-os/imagebuilder/issues/16
- hisense chromebook 11 - jerry
- edugear chromebook m series - mighty (but it needs the minnie u-boot, see "u-boot and boot entry" below)
  - see also: https://github.com/velvet-os/imagebuilder/issues/110
- asus chromebit cs10 - mickey
  - u-boot not working yet: https://github.com/velvet-os/imagebuilder/issues/130#issuecomment-1454334195

see also https://github.com/velvet-os/imagebuilder/issues/81 for all above

## untested systems

(list below from: https://www.chromium.org/chromium-os/tpm_firmware_update?tmpl=/system/app/templates/print/&showPrintDialog=1)

- haier chromebook 11 -jaq
- true idc chromebook 11 - jaq
- xolo chromebook - jaq
- ctl j2 / j4 chromebook for education - jerry
- edugear chromebook k series - jerry
- epik 11.6" chromebook elb1101 - jerry
- mecer chromebook - jerry
- ncomputing chromebook cx100 - jerry
- poin2 chromebook 11 - jerry
- positivo chromebook ch1190 - jerry
- videonet chromebook bl10 - jerry
- chromebook pcm-116e - mighty
- haier chromebook 11e - mighty
- lumos education chromebook - mighty
- nexian chromebook 11.6-inch - mighty
- prowise 11.6" entry line chromebook - mighty
- sector 5 e1 rugged chromebook - mighty
- viglen chromebook 11 - mighty

## u-boot and boot entry

by default the image has the jerry u-boot on the first partition and boots the mighty entry of the boot menu - this works for most mighty systems, but others need a different u-boot and/or boot entry:

| system | u-boot | boot entry |
|---|---|---|
| mighty | jerry (default) | linux-mighty (default) |
| edugear chromebook m series (mighty) | minnie | linux-mighty (default) |
| jaq | jerry (default) | linux-jaq |
| jerry | jerry (default) | linux-jerry |
| speedy | speedy | linux-speedy |
| minnie | minnie | linux-minnie |

all u-boot files are in the "extra" dir of the third partition of the image (/boot/extra in the running system) and the boot entry is set in extlinux/extlinux.conf on the same partition - after writing the image to an sd card (/dev/sdX here, please check the name with lsblk - on some systems an sd card appears as /dev/mmcblkX instead, then the partitions are /dev/mmcblkXp1 and /dev/mmcblkXp3):

```
sudo mount /dev/sdX3 /mnt
# the u-boot - for example minnie
sudo dd if=/mnt/extra/uboot.kpart.cbr-minnie of=/dev/sdX1 conv=fsync
# the boot entry - for example linux-minnie, not required for mighty
sudo sed -i -e 's/^DEFAULT/#DEFAULT/' -e 's/^#DEFAULT linux-minnie$/DEFAULT linux-minnie/' /mnt/extlinux/extlinux.conf
sudo umount /mnt
```

if there is already a linux installed on the emmc, then u-boot will boot that one first - to boot from the sd card, stop the u-boot countdown by pressing space and enter "run bootcmd_mmc1" (tested with the minnie u-boot on the edugear chromebook m series)

## generic mainline linux on arm chromebook notes

- https://github.com/hexdump0815/linux-mainline-on-arm-chromebooks/blob/main/readme.md

## kernel build notes

- https://github.com/hexdump0815/linux-mainline-and-mali-generic-stable-kernel/blob/master/readme.cbr

## u-boot build notes

- https://github.com/hexdump0815/u-boot-chainloading-for-arm-chromebooks/blob/master/readme.cbr

## mesa build notes

- https://github.com/hexdump0815/mesa-etc-build/blob/master/mesa-build.txt

## priority

- medium: will be worked on and improved from time to time

## special notes

- the veyron chromebooks seem to not boot properly with all sd cards (and as it seems not at all from usb devices) ... if booting does not work it might be worth to try different sd cards ... older and smaller ones seem to have the higher chance to work well
  - usb was tested with the minnie u-boot on an edugear chromebook m series: the firmware starts u-boot from the usb device, but u-boot does not find any usb storage device then
- for all images starting with 210731-01 full deep suspend/resume seems to be working, but sometimes maybe not that reliable (it might be considered to switch to s2idle for suspend in /etc/rc.local in case it should be too unreliable)
- for some strange reason the sound output will be set to headphone by default after the first boot and needs to be switched to speakers manually once
- sound seems to be gone after resume from suspend, if it is really required it might be considered to switch to s2idle for suspend in
/etc/rc.local
- by default the image will boot on most veyron mighty systems, for all others see "u-boot and boot entry" above
- deep suspend is a bit limited with a mainline kernel
  - see: https://irclog.whitequark.org/linux-rockchip/2018-04-03#21712549 - "for suspend/resume but at least between ChromeOS 3.14 and mainline there is a huge difference in handling of ddr self-refresh (not done in mainline at all, so you only get a light suspend)" - would need uboot or lower level support for more
  - it uses about 1.5-2% of the battery capacity per hour, so should keep the system alive for quite a while (more than a day) in suspend mode
- in the past (up to including debian bullseye and ubuntu focal) display gamma and color profile settings (night/red shift mode, display color calibration etc.) were not working at all on arm systems and it seems like starting with debian bookworm it is now working on systems with the proper support for it - luckily on this system it seems to be supported now
- the emmc handling on veyron is a bit special and the area where the primary gpt partition table is being written is blocked due to some security issue, so do not be surprised when you have problems partitioning the emmc - for more details see:
  - https://www.osfc.io/2023/talks/when-boot-security-goes-wrong-the-story-of-the-ignoreme-gpt/
  - https://vimeo.com/877825172
