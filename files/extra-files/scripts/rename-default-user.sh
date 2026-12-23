#!/bin/bash

DEFAULT_USERNAME=linux

if [ "$#" != "1" ]; then
  echo ""
  echo "usage: $0 <new-username>"
  echo ""
  echo "new-username should be a normal and simple string"
  echo "example: $0 joe"
  echo ""
  exit 1
fi

if [ ! -d /home/${DEFAULT_USERNAME} ]; then
  echo ""
  echo "looks like this user does not exist (no /home/${DEFAULT_USERNAME}) - so nothing to do"
  echo ""
  exit 1
fi

groupmod -n ${1} ${DEFAULT_USERNAME}
usermod -c ${1} -d /home/${1} -m -g ${1} -l ${1} ${DEFAULT_USERNAME}

# xfce saves absolute paths in the settings of the user at the first login (for
# example the folder menu in the panel), so adjust them to the new home directory
for i in /home/${1}/.config/xfce4/xfconf/xfce-perchannel-xml/*.xml; do
  if [ -f "${i}" ]; then
    sed -i "s,\"/home/${DEFAULT_USERNAME}\([/\"]\),\"/home/${1}\1,g" "${i}"
  fi
done
