#!/usr/bin/pkexec bash

echo "What to do after updating?"
read -p "nothing, power-off, reboot [N,p,r]" after_update

dnf distro-sync --refresh -y
flatpak update --system -y

case $after_update in
  p|P)
    poweroff
    ;;
  r|R)
    reboot
    ;;
  *|n|N)
    read -p "Updates finished."
    ;;
esac
