#!/usr/bin/env bash
set -Eeuo pipefail
readonly workspace="$PWD"
readonly project_dir="$workspace/bachata-runtime-core"
readonly output_dir="$workspace/runtime-output"
readonly source_revision=be6bc2e9c60799e071dd2fafa6216e8d80ec619c
mkdir -p "$output_dir"
exec > >(tee "$output_dir/runtime-build.log") 2>&1

git init "$project_dir"
git -C "$project_dir" remote add origin https://github.com/zenithblue-oss/shadps4-arm64.git
git -C "$project_dir" fetch --depth 1 origin "$source_revision"
git -C "$project_dir" checkout --detach FETCH_HEAD
cd "$project_dir"
export BACHATA_INSIDE_DEBIAN_CONTAINER=1
bash runtime/scripts/install-debian-runtime-deps.sh

python3 - "$workspace/core-input" <<'PY'
import hashlib, json, pathlib, sys
root = pathlib.Path(sys.argv[1])
metadata = json.loads((root / 'provenance.json').read_text())
assert metadata['commit'] == 'be6bc2e9c60799e071dd2fafa6216e8d80ec619c'
for line in (root / 'SHA256SUMS.txt').read_text().splitlines():
    digest, name = line.split(None, 1)
    source = root / pathlib.PurePosixPath(name.strip()).name
    with source.open('rb') as data:
        assert hashlib.file_digest(data, 'sha256').hexdigest() == digest
print('All core and FEX input hashes verified')
PY

mkdir -p runtime/build/shadps4-arm64-stage/bin runtime/build/fexcore-smoke-stage/bin
cp "$workspace/core-input/shadps4-arm64" runtime/build/shadps4-arm64-stage/bin/
cp "$workspace/core-input/needed.txt" runtime/build/shadps4-arm64-stage/
cp "$workspace/core-input/fexcore-smoke" "$workspace/core-input/fexcore-guest-harness" \
  runtime/build/fexcore-smoke-stage/bin/

# Use pinned Khronos headers for the public runtime's generic Vulkan-header path.
git submodule update --init --depth 1 externals/vulkan-headers
mkdir -p runtime/sources/mesa
ln -s "$(realpath externals/vulkan-headers/include)" runtime/sources/mesa/include
bash runtime/scripts/vendor-vortek.sh
bash runtime/scripts/build-vortek-client.sh
node runtime/scripts/stage-debian-runtime.mjs
node runtime/scripts/package-runtime.mjs "$output_dir/runtime"
cp runtime/build/rootfs/host/ld-linux-aarch64.so.1 "$output_dir/libowl_bachata_loader.so"
cp runtime/locks/components.lock.json runtime/locks/vortek-protocol.sha256 "$output_dir/"
cp "$workspace/core-input/provenance.json" "$output_dir/core-provenance.json"
git submodule status > "$output_dir/header-source.txt"
sha256sum "$output_dir/runtime/runtime.zip" "$output_dir/libowl_bachata_loader.so" \
  > "$output_dir/SHA256SUMS.txt"
echo 'Source-built managed runtime is ready for the private PSUP integration build.'
