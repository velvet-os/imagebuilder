#!/bin/bash

echo ""
echo "resizing root filesystem"
echo ""

ROOTDEVICE=$(mount | grep 'on / type' | awk '{print $1}' | sed 's,^/dev/,,g')
ROOTFSTYPE=$(mount | grep 'on / type' | awk '{print $5}')

ROOTDEVICEBASE=$(echo $ROOTDEVICE | grep "mmcblk" | sed 's,p.*,,g')
ROOTDEVICEPARTNUMBER=$(echo $ROOTDEVICE | sed 's,mmcblk.p,,g')
# the above is for the mmcblkx case - below is for the sdx case
if [ "$ROOTDEVICEBASE" = "" ]; then
  ROOTDEVICEBASE=$(echo $ROOTDEVICE | grep "sd" | head -c 3)
  ROOTDEVICEPARTNUMBER=$(echo $ROOTDEVICE | sed 's,sd.,,g')
fi
# and this is for the nvme case
if [ "$ROOTDEVICEBASE" = "" ]; then
  ROOTDEVICEBASE=$(echo $ROOTDEVICE | grep "nvme" | head -c 7)
  ROOTDEVICEPARTNUMBER=$(echo $ROOTDEVICE | sed 's,nvme.n.p,,g')
fi
# in case we cannot determine the root device base
if [ "$ROOTDEVICEBASE" = "" ]; then
  echo ""
  echo "cannot determine the root device base - giving up"
  echo ""
  exit 1
fi

PARTITIONTYPE=$(fdisk -l /dev/${ROOTDEVICEBASE} | grep "Disklabel type" | awk -F: '{print $2}' | sed 's,^ ,,g')

# fdisk rounds the end of a partition down to a full megabyte - a partition which
# already goes up to the end of the disk would get smaller this way and its
# filesystem might not mount anymore, so only recreate it if it can grow
# (all values are in 512 byte sectors)
DISKSIZE=$(cat /sys/class/block/$ROOTDEVICEBASE/size)
ROOTSTART=$(cat /sys/class/block/$ROOTDEVICE/start)
ROOTSIZE=$(cat /sys/class/block/$ROOTDEVICE/size)
if [ $(($DISKSIZE - $ROOTSTART - $ROOTSIZE)) -lt 4096 ]; then
  echo "the root partition already has its full size - not changing it"
  PARTITIONTYPE="full"
fi

if [ "$PARTITIONTYPE" = "dos" ]; then
  ROOTPARTITIONSTART=$(sfdisk -d /dev/$ROOTDEVICEBASE | grep $ROOTDEVICE | awk '{print $4}' | sed 's/,//g')
  fdisk /dev/$ROOTDEVICEBASE << EOF
d
$ROOTDEVICEPARTNUMBER
n
p
$ROOTDEVICEPARTNUMBER
$ROOTPARTITIONSTART

p
w

EOF
elif [ "$PARTITIONTYPE" = "gpt" ]; then
  # keep the partuuid as some systems use it to find the root partition
  ROOTPARTUUID=$(sfdisk --part-uuid /dev/$ROOTDEVICEBASE $ROOTDEVICEPARTNUMBER)
  ROOTPARTITIONSTART=$(sfdisk -d /dev/$ROOTDEVICEBASE | grep $ROOTDEVICE | awk '{print $4}' | sed 's/,//g')
  fdisk /dev/$ROOTDEVICEBASE << EOF
d
$ROOTDEVICEPARTNUMBER
n
$ROOTDEVICEPARTNUMBER
$ROOTPARTITIONSTART

x
u
$ROOTDEVICEPARTNUMBER
$ROOTPARTUUID
r
p
w

EOF
fi

partprobe /dev/$ROOTDEVICE

if [ "$ROOTFSTYPE" = "btrfs" ]; then
  btrfs filesystem resize max /
else
  resize2fs /dev/$ROOTDEVICE
fi
