#/bin/bash

latest=$(find . -type f -name "*.zig" -printf '%T@ %p\n' \
    | sort -n \
    | tail -1 \
    | cut -d' ' -f2-)

zig build-exe "$latest" --name val

./val

rm -f val
