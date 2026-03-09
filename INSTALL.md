# LFS

## Préparer hôte

- Installer debian
- Executer le script version_check.sh pour vérifier la compatibilitée du système
- Faire un lien symbolique de /usr/bin/yacc vers bison
- Faire un lien symbolique de /usr/bin/sh vers bash
- Préparer la clef USB
- Utiliser cfdisk :
    - Partition /boot 500M
    - Partition / 20G
    - Partition /swap 14G (double de la ram physique)
    - Partition /home place restante
    - sudo mkfs -v -t ext4 {/ /boot /home}
    - sudo mkswap {/swap}
- export LFS=/mnt/lfs && umask 022 dans .bashrc
- umask 022 dans /root/.bash_profile

### Monter le disque

- sudo mount -v -t ext4 /dev/sda1 $LFS
- sudo mkdir -p $LFS/boot && sudo mount -v -t ext4 /dev/sda3 $LFS/boot
- sudo mkdir -p $LFS/home && sudo mount -v -t ext4 /dev/sda4 $LFS/home
- sudo chown root:root $LFS
- sudo chmod 755 $LFS
- sudo swapon -v /dev/sda2

### Préparer les paquets

- sudo apt install wget
- sudo mkdir -vp $LFS/sources
- cd /tmp
- wget https://mirror.koddos.net/lfs/lfs-packages/lfs-packages-12.4.tar
- sudo tar -xf lfs-packages-12.4.tar
- cd 12.4-rc1/
- sudo mv * $LFS/sources/
- sudo chmod -v a+wt $LFS/sources
- Executer md5-check-sources.sh 
- sudo chown root:root $LFS/sources/*

### Préparer les outils temporaires

- Executer le script generate-dir-struct.sh
- mkdir -pv $LFS/tools

### Utilisateur LFS

- groupadd lfs
- useradd -s /bin/bash -g lfs -m -k /dev/null lfs
- sudo passwd lfs
- Executer chown-lfs-user.sh

#### Environnement

- .bashrc_profile du user lfs :
exec env -i HOME=$HOME TERM=$TERM PS1='\u:\w\$ ' /bin/bash
- .bashrc du user lfs :
set +h
umask 022
LFS=/mnt/lfs
LC_ALL=POSIX
LFS_TGT=$(uname -m)-lfs-linux-gnu
PATH=/usr/bin
if [ ! -L /bin ]; then PATH=/bin:$PATH; fi
PATH=$LFS/tools/bin:$PATH
CONFIG_SITE=$LFS/usr/share/config.site
export LFS LC_ALL LFS_TGT PATH CONFIG_SITE
export MAKEFLAGS=-j$(nproc)
- source ~/.bash_profile

## Relancer LFS après reboot

### Monter le disque

- sudo mount -v -t ext4 /dev/sda1 $LFS
- sudo mount -v -t ext4 /dev/sda3 $LFS/boot
- sudo mount -v -t ext4 /dev/sda4 $LFS/home
- sudo swapon -v /dev/sda2
