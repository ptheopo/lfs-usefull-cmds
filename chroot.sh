#!/bin/sh

export LFS="/mnt/lfs"

echo "Please be root"

mkdir -pv $LFS/{dev,proc,sys,run}
mkdir -pv $LFS/dev/shm
mount -vt tmpfs -o nosuid,nodev tmpfs $LFS/dev/shm

chroot "$LFS" /usr/bin/env -i   \
    HOME=/root                  \
    TERM="$TERM"                \
    PS1='LFS $> ' \
    PATH=/usr/bin:/usr/sbin     \
    MAKEFLAGS="-j$(nproc)"      \
    TESTSUITEFLAGS="-j$(nproc)" \
    /bin/bash --login
