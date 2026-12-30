# Adding a machine

1. Install NixOS normally, then clone this repo to `~/.dotfiles`.
2. Create `hosts/<host>/` with:
   - `hardware-configuration.nix`: copy from `/etc/nixos/`
   - `configuration.nix`: copy from `hosts/vanguard/` and change `networking.hostName`;
     keep `system.stateVersion` at the version that was installed
   - optional: `displays.nix` + `niri-outputs.kdl` for the monitor layout (see below)
3. Register it in `flake.nix`:
   ```nix
   nixosConfigurations.<host> = nixpkgs.lib.nixosSystem {
     specialArgs = { inherit inputs; };
     modules = [ ./hosts/<host>/configuration.nix home-manager.nixosModules.home-manager ];
   };
   ```
4. `git add -A`, then the first build: `sudo nixos-rebuild switch --flake ~/.dotfiles#<host>`.
   After that `nh os switch` is enough (it picks the host by hostname).

Users are added by importing `users/<user>` in the host's `configuration.nix`.

## System (`modules/nixos/`)
Imported as a whole by every host. Most of it is always on:
locale, networking, audio, Bluetooth, niri, Stylix, nh, ReGreet, zsh and **NVIDIA**
(remove `nvidia.nix` from the imports on machines without an NVIDIA GPU).

Switched on automatically when any user enables the home module of the same name:
`gaming` (Steam, gamemode), `streamdeck` (udev rules).

Host options, usually set in `hosts/<host>/displays.nix`:

| Option | Meaning |
|---|---|
| `hostConfig.greeter.output` | Monitor the login screen appears on (niri name, see `niri msg outputs`) |
| `hostConfig.greeter.niriOutputs` | Monitor layout file for the login screen |

## Per user (`modules/home/`)
All off by default; enabled in `users/<user>/home.nix` with `userConfig.<name>.enable = true;`.

| Module | Contents |
|---|---|
| `alacritty` | Terminal |
| `zsh`, `starship`, `zoxide` | Shell, prompt, smarter `cd` |
| `neovim` | Neovim with language servers |
| `git` | git aliases (`git st`, …) and the GitHub CLI as credential helper |
| `devShells` | direnv + nix-direnv for the project templates |
| `niriStyling`, `noctalia` | Stylix colors for niri; bar, launcher, lock screen |
| `basicAppSuite` | Discord, Spotify, Thunderbird, LibreOffice (+ spell checking) |
| `terminalApps` | fastfetch, btop, yazi, wiremix, nix-tree |
| `typst` | Typst, zathura, Neovim support |
| `javaDev` | IntelliJ IDEA, Maven, Gradle; option `jdk` (default `pkgs.jdk25`) |
| `gaming` | Heroic, Lutris, Prism Launcher |
| `streamdeck` | StreamController, running in the background |
| `tvToggle` | `tv-toggle` command; `output` (TV name, set by the host), `steamBigPicture` adds `steam-tv` |
