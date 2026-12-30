#!/bin/bash

# install the camera packages for the scarlet tablets from the velvet repo - they
# are for debian trixie only as they replace the libcamera packages of that release
if [ "${3}" = "trixie" ]; then
  # the velvet repo was added after the last update of the package lists
  apt-get update
  apt-get -y install vt-camera-desktop
fi
