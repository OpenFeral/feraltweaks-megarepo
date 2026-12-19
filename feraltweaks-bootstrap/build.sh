#!/bin/bash

# Build and produce artifacts
dotnet build

#
# Win64
#

# Copy build
mkdir -p build/win64/FeralTweaks
cp -rfv run/FeralTweaks/*.dll build/win64/FeralTweaks

# Copy blobs
cp -rfv buildlibs/win64/coreclr/. build/win64/CoreCLR
cp -rfv buildlibs/win64/funchook/. build/win64/.
cp -rfv buildlibs/win64/doorstop/. build/win64/.

#
# OSX
#

# Copy build
mkdir -p build/osx/FeralTweaks
cp -rfv run/FeralTweaks/*.dll build/osx/FeralTweaks

# Copy blobs
cp -rfv buildlibs/osx/coreclr/. build/osx/CoreCLR
cp -rfv buildlibs/osx/funchook/. build/osx/.
cp -rfv buildlibs/osx/doorstop/. build/osx/.
