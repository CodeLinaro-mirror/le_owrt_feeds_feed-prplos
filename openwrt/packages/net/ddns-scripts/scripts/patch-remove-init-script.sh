#!/bin/sh

# TR-181 (tr181-dynamicdns) manages the updater itself. Drop the stock init script so
# the service can't be enabled and the ifup hotplug handler (which only starts the
# updater when "/etc/init.d/ddns enabled") never launches a second updater.

ROOT_DIR=$1
DDNS_INIT_SCRIPT="$ROOT_DIR/etc/init.d/ddns"

echo "Patching ddns-scripts: remove /etc/init.d/ddns"

if [ -e "$DDNS_INIT_SCRIPT" ] && ! rm -f "$DDNS_INIT_SCRIPT"; then
    echo "ERROR: failed to remove $DDNS_INIT_SCRIPT"
    exit 1
fi

# Also drop any enable symlinks created at build time
rm -f "$ROOT_DIR"/etc/rc.d/[SK][0-9][0-9]ddns
