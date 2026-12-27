#!/bin/sh

SYSCTLS="
hw.machine
hw.model
hw.ncpu
hw.pagesize
kern.smp.cpus
kern.version
kern.hostname
kern.ostype
kern.osrelease
kern.osrevision
kern.osreldate
"

for name in $SYSCTLS; do
    if ! val=$(sysctl -n "$name" 2>/dev/null); then
        printf "%-18s : <unavailable>\n" "$name"
        continue
    fi

    case "$val" in
        ''|*[!0-9]*)
            printf "%-18s : %s\n" "$name" "$val"
            ;;
        *)
            hex=$(printf "0x%X" "$val" 2>/dev/null)
            printf "%-18s : %s (%s)\n" "$name" "$val" "$hex"
            ;;
    esac
done
