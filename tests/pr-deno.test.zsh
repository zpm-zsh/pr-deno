#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors

local root="$(mktemp -d)"
trap 'command rm -rf "$root"' EXIT
export CALLS="$root/calls" TOOLCHAIN="$root/toolchain"
mkdir -p "$root/bin" "$root/proj/sub" "$root/jsonc" "$root/plain"
print -r -- $'#!/bin/sh\necho x >> "$CALLS"\necho "deno 2.1.4 (stable, release, x86_64-unknown-linux-gnu)"\necho "v8 13.0.245.12-rusty"\necho "typescript 5.6.2"' >| "$root/bin/deno"
chmod +x "$root/bin/deno"
print '{}' >| "$root/proj/deno.json"
print '{}' >| "$root/jsonc/deno.jsonc"

path=( "$root/bin" $path )
hash -r
cd "$root/proj"
load_plugin pr-deno

run_hooks
assert_eq ' ' "${pr_deno[1]}" 'segment starts with one space'
assert_match '2\.1\.4' "$(plain "$pr_deno")" 'version shown in a directory with deno.json'
assert_eq 0 "$(plain "$pr_deno" | grep -c 'v8')" 'only the deno version is shown'

cd "$root/proj/sub"
run_hooks
assert_match '2\.1\.4' "$(plain "$pr_deno")" 'version shown in a subdirectory of the project'

local calls_before=$(wc -l < "$root/calls")
cd "$root/proj"
run_hooks
assert_eq "$calls_before" "$(wc -l < "$root/calls")" 'cd inside a project does not call deno again'

cd "$root/jsonc"
run_hooks
assert_match '2\.1\.4' "$(plain "$pr_deno")" 'version shown with deno.jsonc'

cd "$root/plain"
run_hooks
assert_eq '' "$pr_deno" 'hidden outside a Deno project'

cd "$root/proj"
PR_DENO_SYMBOL='%'
run_hooks
assert_match '%' "$(plain "$pr_deno")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_deno" | grep -c '%{')" 'a literal % does not open a prompt escape'

PR_DENO_SYMBOL=X
run_hooks
assert_match 'X' "$(plain "$pr_deno")" 'PR_DENO_SYMBOL set after load takes effect'

harness_finish
