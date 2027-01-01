#!/bin/bash

echo "PreInstall Linux for FUSE_PKG=${FUSE_PKG}"
sudo apt-get update -y -qq

# From Ubuntu 26.04 the 'fuse' package is a transitional package for fuse3, so Fuse2 needs libfuse2t64 explicitly
# (fusermount is then provided by fuse3 as a symlink to fusermount3)
declare -A PKGS=([fuse]="fuse libfuse2t64" [fuse3]="fuse3")
sudo apt-get -q -y install pkg-config ${PKGS[${FUSE_PKG}]} libffi-dev gcc make
sudo modprobe -v fuse
sudo chmod 666 /dev/fuse && ls -l /dev/fuse
sudo chown root:$USER /etc/fuse.conf && ls -l /etc/fuse.conf

# libfuse3 soname is libfuse3.so.4 from 3.17.1, previously libfuse3.so.3
declare -A LIBS=([fuse]="libfuse\.so\.2" [fuse3]="libfuse3\.so\.[0-9]+")
LIBFUSE=$(ldconfig -p | grep -oE "${LIBS[${FUSE_PKG}]}\b" | sort -V | tail -1)
if [ -z "${LIBFUSE}" ]; then
  echo "No library matching ${LIBS[${FUSE_PKG}]} found" >&2
  exit 1
fi

echo "LIBFUSE=${LIBFUSE}" | tee -a ${GITHUB_ENV}
