# Personal Nixos Config

NixOS configuration for my personal machines (PC and laptop), as a flake with home-manager.
Built to scale to multiple hosts and users: most configuration lives in modules that each
host or user switches on or off.

## Structure

| Path | Contents |
|---|---|
| `hosts/<host>/` | Per-machine config: hardware, boot, monitor layout |
| `users/<user>/` | Per-user account, `home.nix` (which modules are enabled) and personal config files |
| `modules/nixos/` | System modules (desktop, audio, gaming, …) |
| `modules/home/` | home-manager modules, each enabled per user with `userConfig.<name>.enable` |
| `templates/` | Dev-shell templates for new projects |

Adding a machine and the available modules/options: [docs/new-machine.md](docs/new-machine.md).

## Usage

```sh
nh os switch        # build and activate (NH_FLAKE points here)
nix flake update    # update all inputs
```

## Dev-shell templates

Per-project dev shells for C, C++, Python, Rust, Java and Typst, loaded automatically by direnv:

```sh
nix flake init -t ~/.dotfiles#rust   # or c, cpp, python, java, typst
git init && git add -A
direnv allow
```
