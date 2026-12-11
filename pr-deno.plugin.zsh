#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_DENO_SYMBOL:=''}

if (( $+functions[zpm] )); then zpm load zpm-zsh/colors; fi

typeset -g pr_deno=''
typeset -g _pr_deno_key=''
typeset -g _pr_deno_version=''

function _pr_deno() {
  pr_deno=''

  (( $+commands[deno] )) || return 0
  # Project root: nearest directory up the tree holding a marker file.
  local root=$PWD found='' m
  while true; do
    for m in deno.json deno.jsonc; do
      [[ -e $root/$m ]] && { found=1; break 2 }
    done
    [[ $root == / ]] && break
    root=${root:h}
  done
  [[ -n $found ]] || return 0

  # The version is looked up again only when the project root or the deno binary changes.
  local key="$root|${commands[deno]}"
  if [[ $key != "$_pr_deno_key" ]]; then
    local out
    out=$(command deno --version 2>/dev/null)
    out=${out%%$'\n'*}
    _pr_deno_version=${${(s: :)out}[2]}
    _pr_deno_key=$key
  fi

  [[ -n $_pr_deno_version ]] || return 0

  pr_deno=" %{${c[green]}${c[bold]}%}${PR_DENO_SYMBOL//\%/%%}%{${c[reset]}%} %{${c[green]}${c[bold]}%}$_pr_deno_version%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook chpwd _pr_deno
add-zsh-hook precmd _pr_deno
_pr_deno
