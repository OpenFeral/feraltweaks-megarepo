#!/bin/bash

# Prepare build libs
rm -rf buildlibs/win64/doorstop
rm -rf buildlibs/win64/coreclr
rm -rf buildlibs/win64/funchook
rm -rf buildlibs/osx/doorstop
rm -rf buildlibs/osx/coreclr
rm -rf buildlibs/osx/funchook
mkdir -p buildlibs/win64
mkdir -p buildlibs/osx


#
# Win64
#

# Enter buildlibs
cd buildlibs/win64

# Prepare work
mkdir -p build/work

# Download CoreCLR (emits to build/work/coreclr)
bash ../../scripts/build-crosscompile-win64/coreclr.sh || exit 1

# Move CoreCLR
mv build/work/coreclr coreclr
rm -rf build

# Download doorstop (emits to doorstop)
bash ../../scripts/build-crosscompile-win64/doorstop.sh || exit 1

# Return
cd ../..

# Copy local blobs
cp -rfv ../buildlibs/doorstop/win64/. buildlibs/win64/doorstop
cp -rfv ../buildlibs/funchook/win64/. buildlibs/win64/funchook


#
# Macos
#

# Enter buildlibs
cd buildlibs/osx

# Prepare work
mkdir -p build/work

# Download CoreCLR (emits to build/work/coreclr)
bash ../../scripts/build-osx/coreclr.sh || exit 1

# Move CoreCLR
mv build/work/coreclr coreclr
rm -rf build

# Download doorstop (emits to doorstop)
bash ../../scripts/build-osx/doorstop.sh || exit 1

# Return
cd ../..

# Copy local blobs
cp -rfv ../buildlibs/doorstop/osx/. buildlibs/osx/doorstop
cp -rfv ../buildlibs/funchook/osx/. buildlibs/osx/funchook

# Copy these blobs to run (win64 only)
mkdir -p run
cp -rfv buildlibs/win64/coreclr/. run/CoreCLR
cp -rfv buildlibs/win64/funchook/. run/.
cp -rfv buildlibs/win64/doorstop/. run/.
