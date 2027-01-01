#!/bin/bash
set -eu; [[ $# == 2 && ${1%/} == /var/log/app && $2 == www-data && ! -L ${1%/} ]] || exit 1; mkdir -p "$1"; chown root:$2 "$1"; chmod 2750 "$1"; p=$(mktemp /etc/logrotate.d/app.XXXXXXXX); printf '%s/*.log {\n    daily\n    rotate 7\n    missingok\n    notifempty\n    create 0640 root %s\n}\n' "${1%/}" "$2" > "$p"; chown root:root "$p"; chmod 0644 "$p"; mv -fT "$p" /etc/logrotate.d/app
