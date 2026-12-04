#!/bin/bash

BUILD=build

mkdir -p ${BUILD}
cd ${BUILD}

cmake ..

make
[ $? -ne 0 ] && exit

cd ..

DEST=PCSXR

echo "Copying pcsxr to ${DEST}"
mkdir -p ${DEST}
cp ${BUILD}/gui/pcsxr ${DEST}
cp gui/data/pcsxr.ui ${DEST}
cp -r gui/data/pixmaps ${DEST}

PLUGINS="${DEST}/plugins"

mkdir -p ${PLUGINS}

function plugin()
{
    echo "Copying ${1} files to ${PLUGINS}"
    cp ${BUILD}/plugins/${1}/cfg${2} ${PLUGINS}
    cp ${BUILD}/plugins/${1}/lib${2}.so ${PLUGINS}
    cp plugins/${1}/${3}.ui ${PLUGINS}
}

plugin bladesio1 BladeSio1 sio1
plugin dfcdrom DFCdrom cdrcfg-0.1df/dfcdrom
plugin dfinput DFInput dfinput
plugin dfnet DFNet dfnet
plugin dfsound DFSound spucfg-0.1df/dfsound
plugin dfxvideo DFXVideo gpucfg-0.1df/dfxvideo

echo "Copying nullsio1 files to ${PLUGINS}"
cp ${BUILD}/plugins/nullsio1/libNullSio1.so ${PLUGINS}

plugin peopsxgl peopsxgl gpucfg/peopsxgl
