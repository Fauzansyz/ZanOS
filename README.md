# ZanOS

ZanOS is a small ARM Cortex-M3 operating system that runs in QEMU. It
provides UART shell input, a RAM disk, RTC uptime, DHCP networking, DNS,
and HTTP requests.

## Requirements

- `clang` targeting `arm-none-eabi`
- `ld.lld`
- `qemu-system-arm`

## Build and run

```sh
make
make run
```

Exit QEMU with `Ctrl+A`, then `X`.

## Shell

| Command | Purpose |
| --- | --- |
| `help` | List commands |
| `uname` | Print system identity |
| `uptime` | Print elapsed RTC seconds |
| `free` | Show heap usage |
| `clear` | Clear the terminal |
| `echo <text>` | Print text |
| `ls` | List RAM disk files |
| `touch <filename>` | Create a RAM disk file |
| `cat <filename>` | Read a RAM disk file |
| `rm <filename>` | Remove a RAM disk file |
| `ifconfig` | Show network status |
| `host <domain>` | Resolve a domain name |
| `curl <hostname>` | Fetch `/` over HTTP |
| `time` | Print RTC time |
| `diagnostic` | Print kernel diagnostics |
| `reboot` | Restart ZanOS |

`readme.hd` contains additional hardware and project notes.
