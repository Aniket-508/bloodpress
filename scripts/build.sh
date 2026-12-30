#!/bin/sh
# Builds the program into `build/bin`, with the files it needs in `build/share/bloodpress`.
set -eu
cd "$(dirname "$0")/.."
share=build/share/bloodpress
mkdir -p build/bin "$share"
blood build bloodpress.finder.bw_call -o "$share/finder.wasm" --emit cdylib --target wasm32-unknown-unknown --opt z --lto full
blood build bloodpress.cli.main -o build/bin/bloodpress --release
cp assets/* vendor/blood-web/js/* "$share/"
