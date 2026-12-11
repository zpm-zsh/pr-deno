#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_DENO_SYMBOL:=''}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
  zpm load zpm-zsh/helpers
fi

typeset -g pr_deno=''
typeset -g _pr_deno_key=''
typeset -g _pr_deno_version=''

function _pr_deno() {
  pr_deno=''

  (( $+commands[deno] )) || return 0
  is-recursive-exist deno.json deno.jsonc || return 0

  # The version is looked up again only when the directory or the deno binary changes.
  local key="$PWD|${commands[deno]}"
  if [[ $key != "$_pr_deno_key" ]]; then
    local out
    out=$(command deno --version)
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
