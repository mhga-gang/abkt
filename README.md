# ABKT - A Bash hacKing Toolkit

## What the heck is this?

> ABKT is a **Linux Enumeration Toolkit**. It quickly collects a host, users, network, file system and kernel informations.

## Features

- **User discovery**: UID/GID, current user, home, default shell, `whoami`, and bash history;
- **Sudo checks**: `sudo -l -n` to enumerate passwordless/sudoable commands;
- **Host & kernel info**: hostname, uptime, `uname -a`, `/etc/issue` and `lsb_release` when available;
- **User enumeration**: logged-in users (`who`) and full `/etc/passwd` listing;
- **Process reconnaissance**: full process list / tree (`ps axjf`) to spot daemons and suspicious processes;
- **Network snapshot**: interfaces/IPs, routing table, and listening sockets (`ip`/`ifconfig`, `ip route`, `ss`);
- **Writable discovery**: find writable files and directories across the filesystem;
- **SUID/GUID discovery**: locate SUID (`-4000`) and GUID (`-2000`) binaries;
- **Capabilities audit**: list files with POSIX capabilities (`getcap -r /`);
- **Cron inspection**: system crontab and current-user crontab entries;
- **PATH analysis**: dump `$PATH`, detect writable PATH entries (potential binary hijack/LD_PRELOAD vectors);
- **NFS check**: show `/etc/exports` and `showmount -e` to find remote shares.

## How to install?

```sh
# Download from git.
git clone git@github.com:mhga-gang/abkt.git
# Enter in the directory.
cd abkt/
# Give execute permission.
chmod +x abkt/abkt.sh
```

## How to run it?

```sh
# Run!
./abkt.sh
```

## How to collaborate?

```sh
git checkout -b [BRANCH_TYPE]/[BRANCH_NAME]

git add .

git commit -m "COMMIT_TYPE(CHANGES_SCOPE): COMMIT_MSG"

git push origin [BRANCH_TYPE]/[BRANCH_NAME]
```
