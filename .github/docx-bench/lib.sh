# Shared by the bench scripts (sourced). Every container runs as the runner's user with no capabilities. Cargo's home
# (~/c/cargo) is written only by `cargo fetch`, which runs no code from the tree; containers that build or run PR
# code see it read-only and have no network, so they can't reach the runner's tokens, the cache or the internet.
W=${GITHUB_WORKSPACE:?}; S=$W/.github/docx-bench
mkdir -p ~/c/cargo ~/c/wc-target ~/c/dx-target
USR=(--user "$(id -u):$(id -g)" -e HOME=/tmp -e CARGO_HOME=/cargo --cap-drop=ALL --security-opt=no-new-privileges)
OFF=(--network=none --pids-limit=8192 -e CARGO_NET_OFFLINE=true -v "$HOME/c/cargo:/cargo:ro")
NONCLI='\.(md|tsv)$|^(docs|contributors|crates/ui-egui|apps/wordcraft|apps/wordcraft-web|\.github|packaging)/|tests\.rs$|/tests/|^NOTICE$'
# the tree holds PR files: git must never run anything from it (hooks, fsmonitor) or follow its LFS config
export GIT_LFS_SKIP_SMUDGE=1
g() { git -C "$W/wc" -c core.hooksPath=/dev/null -c core.fsmonitor=false -c user.name=bench -c user.email=bench@localhost -c commit.gpgsign=false "$@"; }
# <tree> [rw]: fetch the tree's dependencies with network but without running its code. Run from /tmp, cargo and
# rustup don't see the tree's .cargo/config or toolchain file (both could name a program from the PR to run here),
# and RUSTUP_TOOLCHAIN/RUSTC/RUSTC_WRAPPER pin what runs anyway. rw lets cargo update a stale Cargo.lock.
# rw re-resolves Cargo.lock. Moving craft-libs can need a newer registry crate than the lock holds (craft-zip
# wanting zip ^9.8.2 with zip 9.1.0 locked), which a minimal re-resolve refuses: unlock just the crate cargo names
# as "previously selected", up to 8 times, so every other locked version stays.
RELOCK='m="--manifest-path /src/Cargo.toml"
for i in 1 2 3 4 5 6 7 8 9; do
  out=$(cargo metadata -q --format-version 1 $m 2>&1 >/dev/null) && break
  p=$(printf %s "$out" | sed -n "s/.*previously selected package .\([A-Za-z0-9_-]*\) v\([0-9][0-9A-Za-z.+-]*\).*/\1@\2/p" | head -1)
  [ "$i" -lt 9 ] && [ -n "$p" ] || { printf "%s\n" "$out" >&2; exit 1; }
  echo "unlocking $p" >&2; cargo update -q $m -p "$p" || exit 1
done
cargo fetch -q $m'
fetch() { local m=ro cmd="cargo metadata -q --locked --format-version 1 --manifest-path /src/Cargo.toml >/dev/null && cargo fetch -q --manifest-path /src/Cargo.toml"
  [ "${2:-}" = rw ] && m=rw cmd=$RELOCK
  docker run --rm "${USR[@]}" -v "$HOME/c/cargo:/cargo" -v "$1:/src:$m" -w /tmp \
    -e RUSTUP_TOOLCHAIN=1.99.0 -e RUSTC=/opt/cargo/bin/rustc -e RUSTC_WRAPPER= docx-bench bash -c "$cmd"; }
# libs: point every craft-libs git dependency in wc/ at $LIBS, the craft-libs main commit the plan pinned for the
# round, so a PR is measured on its own code and not on the craft-libs changes its pins happen to carry. A fork
# of craft-libs counts too: a PR that needs its own craft-libs changes shows up as not building until they land. sed only
# edits text (it replaces a symlink with a file rather than following it); the caller re-resolves Cargo.lock.
libs() { [[ "${LIBS:-}" =~ ^[0-9a-f]{40}$ ]] || { echo "LIBS: not a commit"; return 1; }
  g ls-files -z -- 'Cargo.toml' '*/Cargo.toml' | (cd "$W/wc" && xargs -0 -r sed -i -E \
    "/github\.com\/[^\/\"]+\/craft-libs/ { s/github\.com\/[^\/\"]+\/craft-libs/github.com\/storytold\/craft-libs/; s/rev *= *\"[0-9a-f]{7,40}\"/rev = \"$LIBS\"/ }"); }
# builds <tree>: whether wordcraft-cli compiles (no network), re-resolving a stale Cargo.lock first
builds() {
  fetch "$1" rw >/dev/null 2>&1 &&
  docker run --rm "${USR[@]}" "${OFF[@]}" -v "$1:/src:ro" -w /src -v "$HOME/c/wc-target:/target" -v "$W/fonts:/fonts:ro" \
    -e CRAFT_FONTS_DIR=/fonts -e CARGO_TARGET_DIR=/target/check docx-bench cargo check -q --locked -p wordcraft-cli >/dev/null 2>&1
}
# meta <run dir> key=value...: the run's meta.json (collect.py validates it)
meta() { local d=$1; shift; mkdir -p "$d"; python3 -c 'import json,sys,time; m=dict(a.split("=",1) for a in sys.argv[2:]); m["date"]=str(int(time.time())); json.dump(m,open(sys.argv[1]+"/meta.json","w"))' "$d" "$@"; }
