# linux-battery-charge-limit

Keep your laptop battery at a healthy charge limit on Linux, and keep it after every restart.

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
