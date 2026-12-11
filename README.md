# Plugin for ZSH who display Deno info

Plugin creates a global variable `pr_deno` with the Deno version that can be displayed in prompts. It is shown only inside a project with a `deno.json` or `deno.jsonc` in the current or a parent directory. The version is read from the first line of `deno --version` and cached until the directory or the binary changes.

### Example

```sh
PROMPT='$pr_deno ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_DENO_SYMBOL` | `` | Symbol before the Deno version (Nerd Font `nf-dev-denojs`, U+E7C0) |

## Installation

### This plugin depends on [zsh-helpers](https://github.com/zpm-zsh/helpers) and [zsh-colors](https://github.com/zpm-zsh/colors)

If you don't use [zpm](https://github.com/zpm-zsh/zpm), install it manually and activate it before this plugin.
If you use zpm you don’t need to do anything

### If you use [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)

* Clone this repository into `~/.oh-my-zsh/custom/plugins`
```sh
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/zpm-zsh/pr-deno
```
* After that, add `pr-deno` to your oh-my-zsh plugins array.

### If you use [Zgen](https://github.com/tarjoilija/zgen)

1. Add `zgen load zpm-zsh/pr-deno` to your `.zshrc` with your other plugin
2. run `zgen save`

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-deno` into your `.zshrc`
