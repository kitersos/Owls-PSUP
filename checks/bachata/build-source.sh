#!/usr/bin/env bash
set -Eeuo pipefail

# Only public emulator sources are used. No APK runtime, BIOS, game, account,
# signing key or user save is uploaded or consumed by this build.
readonly core_revision=be6bc2e9c60799e071dd2fafa6216e8d80ec619c
readonly core_url=https://github.com/zenithblue-oss/shadps4-arm64.git
readonly project_dir="$PWD/bachata-core"
readonly output_dir="$PWD/bachata-output"
readonly signal_patch="$PWD/checks/bachata/guest-signal-context.patch"
mkdir -p "$output_dir"
exec > >(tee "$output_dir/build.log") 2>&1

dpkg --add-architecture arm64
apt-get update -qq
apt-get install -y --no-install-recommends \
  ca-certificates git nodejs cmake ninja-build clang llvm gcc g++ \
  gcc-aarch64-linux-gnu g++-aarch64-linux-gnu binutils-aarch64-linux-gnu \
  pkg-config python3 python3-pyelftools file patchelf zip unzip curl \
  libx11-dev:arm64 libxext-dev:arm64 libudev-dev:arm64 uuid-dev:arm64 \
  libvulkan1:arm64 libxkbcommon0:arm64 libxcb-dri3-0:arm64 \
  libxcb-present0:arm64 libxcb-randr0:arm64 libxcb-render0:arm64 \
  libxcb-shm0:arm64 libxcb-sync1:arm64 libdbus-1-3:arm64 zlib1g:arm64

git init "$project_dir"
git -C "$project_dir" remote add origin "$core_url"
git -C "$project_dir" fetch --depth 1 origin "$core_revision"
git -C "$project_dir" checkout --detach FETCH_HEAD
test "$(git -C "$project_dir" rev-parse HEAD)" = "$core_revision"
cd "$project_dir"
git submodule update --init --recursive --depth 1 --jobs 4
git submodule status > "$output_dir/submodules.txt"
cp runtime/locks/components.lock.json "$output_dir/components.lock.json"
printf '{"engine":"bachata-s4-public-source","source":"%s","commit":"%s","officialApkVersionEquivalent":false}\n' \
  "$core_url" "$core_revision" > "$output_dir/provenance.json"

# Bound memory use on the hosted runner. These are build-only modifications.
python3 - <<'PY'
from pathlib import Path
for name in ('build-fexcore-smoke-aarch64.sh', 'build-shadps4-arm64.sh'):
    path = Path('runtime/scripts') / name
    text = path.read_text()
    text = text.replace('--target fexcore-smoke fexcore-guest-harness --parallel\n',
                        '--target fexcore-smoke fexcore-guest-harness --parallel 3\n')
    text = text.replace('--target shadps4\n', '--target shadps4 --parallel 3\n')
    path.write_text(text)
PY
git diff > "$output_dir/build-only.patch"
git apply --check "$signal_patch"
git apply "$signal_patch"
cp "$signal_patch" "$output_dir/guest-signal-context.patch"
node --test runtime/tests/fex-galak-z-semaphore-signal-source.test.mjs

bash runtime/scripts/build-shadps4-arm64.sh
cp runtime/build/shadps4-arm64-stage/bin/shadps4-arm64 "$output_dir/"
cp runtime/build/shadps4-arm64-stage/needed.txt "$output_dir/"
cp runtime/build/fexcore-smoke-stage/bin/fexcore-smoke "$output_dir/"
cp runtime/build/fexcore-smoke-stage/bin/fexcore-guest-harness "$output_dir/"
sha256sum "$output_dir/shadps4-arm64" "$output_dir/fexcore-smoke" \
  "$output_dir/fexcore-guest-harness" > "$output_dir/SHA256SUMS.txt"
printf '\nSource build completed. This artifact is for PSUP integration testing, not a public APK release.\n'
