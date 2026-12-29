# iterm-role

Name, color and add backgrounds to your iTerm2 tabs from the command line.

I usually have a pile of iTerm tabs open with Claude or Codex running in them, and they all look the same. `role` puts a big label on a tab and changes its color and background, so you can tell which one is planning, which one is reviewing, and which one you forgot about.

[![Watch the 28 second demo](demo/poster.jpg)](demo/role-demo.mp4)

[Watch the 28 second demo](demo/role-demo.mp4)

```sh
role review                     # just a label
role review teal                # label and color
role review teal gilded         # label, color and background picture
role "fix the login bug" navy   # the label can be any text
role off                        # back to normal
```

## Install

You need a Mac, [iTerm2](https://iterm2.com), zsh, and Python 3.9 or newer (if `python3` isn't there, run `xcode-select --install`).

Clone the repo or unzip it, then from that folder run:

```sh
zsh install.sh
```

Open a new iTerm tab after that. The installer copies everything into `~/.local`, so you can delete the folder once it's done, and it adds one line to your `.zshrc`. If you already have a command called `role`, it saves a backup first.

The first time you use it, macOS may ask if it can control iTerm. Say yes, since that's how the tab title gets set.

## What you can use

`role colors` shows the colors, and any hex works too (`role plan "#2a4d6e"`). `role backgrounds` shows the pictures, and `role backgrounds gilded` shows a bigger preview. Tab completion works for both.

## Make it yours

Add your own colors and pictures and call them whatever you want:

```sh
role colors add ocean "#0b3d5c"
role backgrounds add beach ~/Pictures/beach.jpg

role plan ocean beach
```

They show up in the lists and in tab completion like the built-in ones. If you reuse a built-in name, yours wins. Swap `add <name> ...` for `remove <name>` to take one back out, or put `--force` on the end of an `add` to replace one you already made.

Everything you add lives in `~/.config/role`, so updating never touches it. You can also skip the commands and edit it yourself. `colors` is a text file with lines like `ocean = #0b3d5c`, and any picture you drop in `backgrounds` is named after its file.

Darker pictures work best, since your text sits right on top of them.

You don't have to worry about a color clashing with the text or the label. `role` picks those to match, and if a color lands in that awkward middle where nothing reads well, it shifts it a shade.

## Shortcuts

| Type | Runs |
|---|---|
| `rp` | `role plan` |
| `rx` | `role exec` |
| `rr` | `role review` |
| `rman` | `role manage` |
| `r0` | `role off` |

These take colors and backgrounds too, like `rr blue abyss`. If they clash with something you already have, put `export ROLE_NO_ALIASES=1` above the `source` line in your `.zshrc`.

There's also `ai`, which styles the tab and then starts a command in it:

```sh
ai plan teal claude
```

## Settings

Set these in your `.zshrc` if you need them:

- `ROLE_PROFILE` is the iTerm profile that `role` builds on. It uses `Default`, so change this if yours has a different name.
- `ROLE_BLEND` is how strong the pictures look, from 0 to 1. It's 0.54 unless you change it, so go lower if a picture makes your text hard to read.
- `ROLE_BG_DIR` is the folder it reads the built-in pictures from.

## Uninstall

Run `role off` in any styled tabs, then:

```sh
rm -r ~/.local/bin/role ~/.local/share/role ~/.cache/role
rm ~/Library/Application\ Support/iTerm2/DynamicProfiles/role-color-*.json
```

Then take the `source` line for `role.zsh` out of your `.zshrc`. Your own colors and pictures are still in `~/.config/role`, so delete that too if you don't want them.

## License

MIT, so do what you want with it. The background pictures are AI-generated.
