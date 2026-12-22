# boxcheck

**Situational awareness for an unfamiliar Linux box:** the first five minutes when you are on call, inheriting a server, or landing on a host during an authorized assessment.

Bash scripts that answer quick questions about a Linux box: what it is, how it's networked, and where its problems are. The end goal is one command that runs every check on a remote host over SSH.

## What it reports

| Script | Answers |
|---|---|
| `scripts/sysinfo.sh` | kernel, uptime, available memory, current user and groups |
| `scripts/netinfo.sh` | hostname, IP, default gateway, DNS server, process count |

## Usage

```
./scripts/sysinfo.sh
./scripts/netinfo.sh
```

## Example output

```
                 SYSTEM-INFO
---------------------------------------------
Kernel:    Linux 6.8.0-155-generic
Uptime:    up 20 hours, 31 minutes
Memory:    1.6Gi available of 1.9Gi
User:      raul (uid 1000, groups: raul sudo)
---------------------------------------------

                  NET-INFO
---------------------------------------------
Host:      git
IP:        10.4.53.110
Gateway:   10.4.53.1
DNS:       10.4.53.1
Procs:     119
---------------------------------------------
```

## Requirements

Bash, coreutils, `awk`, `iproute2` (`ip`), `procps` (`ps`, `free`), and `systemd-resolved` (`resolvectl`) for the DNS line. Tested on Ubuntu 24.04.

## Roadmap

- [x] `sysinfo.sh`, `netinfo.sh`
- [ ] `biggest-files.sh DIR N`: the N biggest files under DIR
- [ ] `login-users.sh`, `boot-failures.sh`: who logs in with bash; failures this boot
- [ ] `pipeline-lie.sh`: a failing pipeline that exits 0, fixed with `set -o pipefail`
- [ ] `backup.sh DIR`: rerunnable dated tarball, fails loudly, ShellCheck clean
- [ ] `boxcheck.sh HOST`: run every check on a remote host over SSH; ShellCheck in CI

Notes on what broke and why: [NOTES.md](NOTES.md)
