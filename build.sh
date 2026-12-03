#!/bin/bash

BUILD=build

mkdir -p ${BUILD}
cd ${BUILD}

cmake ..

make
