#!/bin/bash

# Build and produce artifacts
dotnet build

# Copy build
mkdir -p build/FeralTweaks
cp -rfv run/FeralTweaks/*.dll build/FeralTweaks

# Copy blobs
cp -rfv buildlibs/coreclr/. build/CoreCLR
cp -rfv buildlibs/funchook/. build/.
cp -rfv buildlibs/doorstop/. build/.
