#!/bin/bash

set -e

patches=$1

cd $1
# for patches in treble_DerpFest_GSI/patches/*;do
for project in *; do
    p="$(tr _ / <<<$project |sed -e 's;platform/;;g')"
    [ "$p" = build ] && p=build/make
    [ "$p" = treble/app ] && p=treble_app
    [ "$p" = vendor/hardware/overlay ] && p=vendor/hardware_overlay
    cd DerpFest/$p
    for patch in $patches/$project/*.patch; do
        git am $patch || { echo -e "\e[31mFailed to apply patch: $patch\e[0m"; code $patch; exit; }
    done
    cd $patches
done
# done
