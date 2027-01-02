#!/bin/bash
exec > "$1" 2>&1; printf '%s\n' 'Starting Task' 'Doing Work'; printf '%s\n' 'Error: Work Failed' >&2
