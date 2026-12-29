# linux-battery-charge-limit

Protect your laptop battery: set a charge limit on Linux and keep it after every restart.

## The problem

Lithium-ion batteries wear out faster when they stay at 100% charge. Many laptops let Linux set a maximum charge level (for example 80%) through a file in `/sys`.

On my laptop (ASUS, Fedora), this setting is lost after every restart: the limit goes back to 100%. You can set it by hand each time, but it is easy to forget.

## The solution

This project installs a small `systemd` service. At every boot it runs a script that:

1. finds your battery by itself (`BAT0`, `BAT1`, and so on),
2. reads the limit from a config file (default: 80),
3. checks that the value is a number from 1 to 100,
4. writes the limit to the kernel.

So the limit is set again automatically, every time.

## Requirements

- Linux with `systemd`
- A kernel that supports a charge limit for your battery
- `sudo` (administrator) access

To check if your laptop is supported, run:

```bash
ls /sys/class/power_supply/BAT*/charge_control_end_threshold
```

If the file is listed, your laptop is supported. If you see "No such file", this project cannot help.

## Install

```bash
git clone https://github.com/mykhailo-kashych/linux-battery-charge-limit.git
cd linux-battery-charge-limit
sudo ./install.sh
```

The installer copies the script and the service, creates a default config (only if you do not have one), and starts the service.

Check that it works:

```bash
cat /sys/class/power_supply/BAT*/charge_control_end_threshold
systemctl status battery-charge-limit.service
```

The first command should print your limit (for example `80`). The service shows `active (exited)`. This is normal for a service that runs once.

## Configure

The settings file is `/etc/default/battery-charge-limit`:

```
BATTERY_CHARGE_LIMIT=80
```

Change the number (1 to 100), then restart the service:

```bash
sudo systemctl restart battery-charge-limit.service
```

A wrong value (for example `abc` or `500`) is rejected with an error message.

## Uninstall

```bash
sudo ./uninstall.sh
```

This removes the service and the script. Your config file is kept. The current charge limit stays active until the next restart.

## How it works

| File | Installed to | Purpose |
|---|---|---|
| `battery-charge-limit.sh` | `/usr/local/bin/` | Finds the battery, checks the limit, writes it |
| `systemd/battery-charge-limit.service` | `/etc/systemd/system/` | Runs the script once at every boot |
| `config/battery-charge-limit.example` | `/etc/default/battery-charge-limit` | Your settings |

## Security notes

The script runs as root, so it is written carefully:

- The limit is validated before it is used.
- systemd reads the config with `EnvironmentFile`. The file is never run as code.
- The config file is owned by root, so a normal user cannot change it.

## Known limitations

- Tested only on Fedora, on one ASUS laptop.
- Not tested after suspend or hibernate. If your limit resets after sleep, please open an issue.

## Roadmap

These features are planned. Nothing here is promised, and the order can change.

- [ ] Python tray app to change the limit (#12)
- [ ] KDE Plasma widget (#13)
- [ ] GNOME Shell extension (#14)
- [ ] CI with ShellCheck (#15)

See the [milestones](https://github.com/mykhailo-kashych/linux-battery-charge-limit/milestones) for details.
