# Kanata

macOS and Linux use the same `kanata.kbd`: home-row modifiers, navigation,
number, symbol, and function layers, media keys, and chords. No device filters
are configured; Kanata uses its default device detection on each platform.
Hold the `e` + `r` chord for the accent layer: `u` outputs `é`, `i` outputs
`è`, `o` outputs `à`, and `p` outputs `ç`.

Installation is manual. The Go dotfiles manager only discovers manifests under
`home/`, so it does not install anything in this directory.

Run the commands below from this directory, with Kanata already installed.

## Linux

### One-time permissions

Kanata needs access to keyboard input devices and `/dev/uinput`:

```sh
getent group uinput >/dev/null || sudo groupadd --system uinput
sudo usermod -aG input,uinput "$USER"
sudo install -Dm644 99-input.rules /etc/udev/rules.d/99-input.rules
sudo modprobe uinput
sudo udevadm control --reload-rules
sudo udevadm trigger
```

Log out and back in after adding the groups.

### Install or update

The service expects `/usr/bin/kanata`. Adjust `kanata.service` if your binary
is elsewhere. These links also replace links to the former `linux/` directory.
If either destination is a regular file, back it up before replacing it.

```sh
mkdir -p "$HOME/.config/kanata" "$HOME/.config/systemd/user"
ln -sfn "$PWD/kanata.kbd" "$HOME/.config/kanata/kanata.kbd"
ln -sfn "$PWD/kanata.service" "$HOME/.config/systemd/user/kanata.service"
kanata --check --cfg "$HOME/.config/kanata/kanata.kbd"
systemctl --user daemon-reload
systemctl --user enable kanata.service
systemctl --user restart kanata.service
```

Restart after editing the configuration:

```sh
systemctl --user restart kanata.service
```

Inspect logs with:

```sh
journalctl --user --unit kanata.service --follow
```

## macOS

[Keymaster](https://github.com/isthatcentered/keymaster) is in charge of Kanata:
it runs it at boot, turns it on and off, and chooses and reloads the config.

1. Install Kanata and the Karabiner virtual keyboard driver, and grant Kanata its
   permissions, as described in the
   [upstream macOS setup guide](https://github.com/jtroo/kanata/blob/main/docs/setup-macos.md).
   Skip its optional LaunchDaemon step for Kanata, since Keymaster does that.
2. Install [Keymaster](https://github.com/isthatcentered/keymaster#install). It
   takes over an existing `dev.kanata.kanata` service, including its config.
3. In Keymaster's menu, choose this directory's `kanata.kbd` under **Config**.

After editing the configuration, choose **Reload Config** in Keymaster's menu. It
checks the file first and keeps the current configuration running if there is a
mistake. Kanata's errors are logged to `/var/log/keymaster-kanata.log`.
