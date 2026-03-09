#!/bin/bash

export LFS="/mnt/lfs"

pushd $LFS/sources
  md5sum -c md5sums
popd
