#!/bin/bash

export LFS=/mnt/lfs

chown --from lfs -R root:root $LFS/{usr,var,etc,tools}
chown --from lfs -R root:root $LFS/lib64
