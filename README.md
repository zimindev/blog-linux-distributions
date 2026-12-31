# Linux Distributions: How to Choose Your First One 🐧

![Linux Distributions: How to Choose Your First One](cover.png)

> Ubuntu, Mint, Debian, Fedora or Arch: how distributions differ, which one to choose for a desktop or a server and how to try it safely.

📖 Read on the blog: [blog.zimin.dev/linux-distributions-how-to-choose-ubuntu-mint-fedora-arch](https://blog.zimin.dev/linux-distributions-how-to-choose-ubuntu-mint-fedora-arch/)

▶️ Live demo: [zimindev.github.io/blog-linux-distributions](https://zimindev.github.io/blog-linux-distributions/)

Hi, friends! You decided to try Linux, opened a list of distributions, and there are hundreds of them. Do not worry: there are only a few families, and the choice takes five minutes. By the way, below is a real Linux that runs right in your browser. Look what is inside it.

```bash
# what is the name of this system
grep -E '^(NAME|VERSION_ID|HOME_URL)=' /etc/os-release

# the kernel: this is Linux itself
uname -sr

# how many programs are installed
apk info 2>/dev/null | wc -l

# which shells does the system know
cat /etc/shells

# the processor and the memory
nproc
free -m | head -2
```

## What a distribution is

Linux is only the kernel: it talks to the processor, the memory and the disks. A distribution is the kernel plus everything else: programs, settings, a desktop and a way to install updates. So `cd`, `ls` and `grep` are the same everywhere, and what differs is this:

- how programs are installed: `apt`, `dnf`, `pacman`, `apk`;
- how fresh they are;
- what the desktop looks like out of the box;
- how many years updates come.

## Families

- **Debian** and its children Ubuntu, Linux Mint, Pop!_OS: packages `.deb`, the command `apt`. The most instructions on the internet are for them.
- **Red Hat**: Fedora, RHEL, AlmaLinux, Rocky Linux. Packages `.rpm`, the command `dnf`.
- **Arch** and its children Manjaro, EndeavourOS: `pacman`. Always the newest versions.
- **SUSE**: openSUSE Leap and Tumbleweed, `zypper`.
- **Alpine**: tiny, for containers. This is the one in the demo.

## Fresh or calm

**A fixed release** (Debian, Ubuntu LTS, AlmaLinux): the versions do not change for years, only holes are closed. **A rolling release** (Arch, Tumbleweed): there are no versions of the system at all, everything updates little by little every day. For a server take the first, for a home computer choose by your character.

## What to take

- **The first time, after Windows**: Linux Mint. The menu is where you expect it to be.
- **An ordinary laptop, a lot of help on the internet**: Ubuntu.
- **Fresh programs, but without surprises**: Fedora.
- **You want to understand how everything works**: Arch. You put the system together yourself. I use it with the window manager i3.
- **A server**: Debian or Ubuntu LTS.
- **An old computer**: Mint with the Xfce desktop or Lubuntu.

## The desktop is separate

GNOME, KDE Plasma, Xfce and Cinnamon are programs, not distributions. You can put any of them on any system and choose at login. If you did not like the look of Ubuntu, try Kubuntu: it is the same system with KDE.

## Try without risk

- **In a browser**: the demo above. Delete whatever you want, the next run will be on a new machine.
- **A live USB**: write the image to a flash drive with Ventoy or balenaEtcher and boot from it. The disk is not touched until you press "Install".
- **A virtual machine**: VirtualBox or GNOME Boxes.
- **WSL** in Windows 10 and 11:

```bash
wsl --install -d Ubuntu
```

## Check the image

```bash
sha256sum -c SHA256SUMS --ignore-missing
```

The word `OK` means that the file was downloaded completely and matches the list. Take the list from the official site.

## Before installing

- Copy your files to another disk. Not "later", now.
- Check on the live USB that Wi-Fi, sound and sleep work.
- If Windows stays nearby, switch off its Fast Startup and make room for Linux from Windows itself.
- With disk encryption, write down the BitLocker key and the password of LUKS on paper.

## Do not look for the perfect one

After a month you will change half of the settings anyway. Put any from the list, live with it for a few weeks and only then compare. A list of all with descriptions is on [DistroWatch](https://distrowatch.com/).

## Code examples

The demo is in `index.html`, `style.css` and `script.js`. It runs a real Linux in the browser with [v86](https://github.com/copy/v86) and the system from [blog-linux-playground](https://github.com/zimindev/blog-linux-playground). All snippets from the article as separate files:

- [01-intro.sh](examples/01-intro.sh)
- [02-try-without-risk.sh](examples/02-try-without-risk.sh)
- [03-check-the-image.sh](examples/03-check-the-image.sh)

---

Author: [Sasha Zimin](https://zimin.dev) · Blog: [blog.zimin.dev](https://blog.zimin.dev)
