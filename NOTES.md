# Engineering log

Short entries: the problem, the cause, the fix. Newest at the bottom.

## At a glance

| Problem | Cause | Fix |
|---|---|---|
| DNS showed `127.0.0.53` | that's a local stub (systemd-resolved), not the real server | read `resolvectl status` → `10.4.53.1` |
| Process count rose when I added a command | `ps` counts the pipeline's own processes | know the count includes itself; `wc -l`, `--no-headers` |
| `hostname -i` ≠ `hostname -I` | `-i` resolves the name; `-I` asks the interfaces | use `-I`, keep the first address |
| Shell stuck on `>` | an unclosed quote | one pair of single quotes around the awk program |
| awk printed the wrong field | reused column numbers from another command | read raw output, number the fields, then cut |
| Labels and values on separate lines | `echo` adds a newline | `$(cmd)` + `printf` with fixed widths |
| Branch was `master` | git's default | `init.defaultBranch main` |

---

## Repo setup · 2026-12-18
- **Problem:** first branch came out as `master`; GitHub expects `main`.
- **Cause:** a branch is just a label on the newest commit, and git's default label is `master`.
- **Fix:** `git config --global init.defaultBranch main`, then `git branch -m main`.
- **Why local first:** the GitHub repo was empty, so this machine starts the history and pushes it.

## sysinfo.sh · 2026-12-19
Kernel, uptime, memory, user.
- **Where the data lives:** the kernel publishes it under `/proc`; `uname`, `uptime`, `free` and `id` read it and tidy it up.
- **Memory:** watch **available**, not **free**. Linux uses spare RAM as disk cache on purpose and gives it back when needed.
- **`/proc/uptime`:** seconds since boot, plus idle seconds summed across all CPUs.
- **`id` vs `whoami`:** `id` adds the UID, GID and groups. A PID belongs to a process, not a user.
- **Layout:** `$(cmd)` runs the command first and pastes its output into the line. `printf '%-10s'` aligns the values, and three small functions (`line`, `center`, `row`) hold all the formatting.

## netinfo.sh · 2026-12-19
Host, IP, gateway, DNS, process count.
- **DNS:** `/etc/resolv.conf` says `127.0.0.53`, but that's systemd-resolved on this VM. Real path: program → `127.0.0.53` → `10.4.53.1` (dnsmasq on the Incus host) → home DNS. Gateway and DNS share an IP because the host bridge does both jobs.
- **The pipeline counts itself:** adding `uniq` raised the count by one, because `ps` saw `uniq` running. `sort | uniq` removed nothing: every PID is unique.
- **`hostname -I` vs `-i`:** `-I` gives interface addresses. `-i` looks up the hostname and returned Ubuntu's `127.0.1.1`.
- **awk columns:** field numbers belong to one command's output. Run the raw command, number the words, then pick (`ip route` → `$3`).
- **Stuck at `>`:** a stray `"` left a quote open. Single quotes around the whole awk program also keep `$3` away from the shell.
- **Extra `cat`:** `awk '...' file` reads the file itself; no `cat` needed.
