#!/bin/bash

# Prepare build libs
rm -rf buildlibs/coreclr
rm -rf buildlibs/doorstop
mkdir -p buildlibs

# Enter buildlibs
cd buildlibs

# Prepare work
mkdir -p build/work

# Download CoreCLR (emits to build/work/coreclr)
bash ../scripts/build-crosscompile-win64/coreclr.sh || exit 1

# Move CoreCLR
mv build/work/coreclr coreclr
rm -rf build

# Download doorstop (emits to doorstop)
bash ../scripts/build-crosscompile-win64/doorstop.sh || exit 1

# Return
cd ..

# Copy local blobs
cp -rfv ../buildlibs/doorstop/win64/. buildlibs/doorstop
cp -rfv ../buildlibs/funchook/win64/. buildlibs/funchook

# Copy these blobs to run
cp -rfv buildlibs/coreclr/. run/CoreCLR
cp -rfv buildlibs/funchook/. run/.
cp -rfv buildlibs/doorstop/. run/.
