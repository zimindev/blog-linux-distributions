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
