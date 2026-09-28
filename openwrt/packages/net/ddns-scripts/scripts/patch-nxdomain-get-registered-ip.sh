#!/bin/sh

# Fix NXDOMAIN in get_registered_ip(): on NXDOMAIN, the resolver exits non-zero just
# like a network timeout, causing infinite retries instead of updating. Only when the
# resolver output ($DATFILE/$ERRFILE) explicitly reports NXDOMAIN, treat it as "no
# record exists": set the registered IP to empty and return 0 so the caller proceeds
# to the provider update. SERVFAIL, REFUSED, timeouts, ... keep the existing error path.
# verify_host_port() is intentionally left untouched: a missing record for the DNS
# server or proxy host must still fail validation.

ROOT_DIR=$1
DDNS_FUNCTIONS_SCRIPTS="$ROOT_DIR/usr/lib/ddns"

echo "Patching ddns-scripts: NXDOMAIN fix for get_registered_ip()"

if [ ! -d "$DDNS_FUNCTIONS_SCRIPTS" ]; then
    echo "ERROR: Directory '$DDNS_FUNCTIONS_SCRIPTS' does not exist."
    exit 1
fi

for file in "$DDNS_FUNCTIONS_SCRIPTS"/*.sh; do
    [ -e "$file" ] || continue

    if ! grep -q 'grep -q "NXDOMAIN" "$DATFILE" "$ERRFILE" 2>/dev/null && { write_log' "$file"; then
        grep -q '"[$]__PROG error: ' "$file" || continue

        TMPFILE=$(mktemp)
        if [ -z "$TMPFILE" ]; then
            echo "ERROR: NXDOMAIN fix (get_registered_ip) failed (mktemp) for $file"
            exit 1
        fi

        while IFS= read -r line; do
            if printf '%s' "$line" | grep -q '"[$]__PROG error: '; then
                printf '%s\n' 'grep -q "NXDOMAIN" "$DATFILE" "$ERRFILE" 2>/dev/null && { write_log 5 "No DNS record (NXDOMAIN) for $lookup_host"; [ -z "$IPFILE" ] || echo "" > $IPFILE; eval "$1=\"\""; return 0; }'
            fi
            printf '%s\n' "$line"
        done < "$file" > "$TMPFILE"

        # keep the original mode (mktemp creates 0600)
        if ! chmod --reference="$file" "$TMPFILE" || ! mv -f "$TMPFILE" "$file"; then
            echo "ERROR: NXDOMAIN fix (get_registered_ip) failed (chmod/mv) for $file"
            rm -f "$TMPFILE"
            exit 1
        fi
    fi
done