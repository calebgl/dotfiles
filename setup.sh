#!/usr/bin/env bash

set -e

SCRIPTS_DIR="$(cd "$(dirname "$BASH_SOURCE[0]")" && pwd)"
dry_run="0"

for arg in "$@"; do
    case "$arg" in
        --dry-run)
            dry_run="1"
            ;;
    esac
done

function log()
{
	if [[ $dry_run == "1" ]]; then
		echo "[DRY_RUN] $1"
	else
		echo "$1"
	fi
}

function symlink()
{
	if [[ $dry_run == "0" ]]; then
		mkdir -p "$(dirname "$2")"
	fi

	if [ -L "$2" ]; then
		log "[WARNING] $1 already symlinked"
		return
	fi

	if [ -e "$2" ]; then
		log "[ERROR] $2 exists but it's not a symlink. Please, fix that manually"
		return
	fi

	log "symlinking $1 to $2"

	if [[ $dry_run == "0" ]]; then
		ln -s "$1" "$2"
	fi

	log "[OK] $1 -> $2"
}

function setup()
{
	for row in $(cat "$SCRIPTS_DIR/MANIFEST"); do
        if [[ "$row" =~ ^#.* ]]; then
            continue
        fi

		pathname="$(echo "$row" | cut -d \| -f1 -s)"
		operation="$(echo "$row" | cut -d \| -f2 -s)"
		destination="$(echo "$row" | cut -d \| -f3 -s)"

		normalized_pathname="$SCRIPTS_DIR/$pathname"
		normalized_destination="$HOME/$destination/$pathname"

		case "$operation" in
			symlink)
				symlink "$normalized_pathname" "$normalized_destination"
				;;

			symlinkls)
				for f in $(ls "$normalized_pathname"); do
					symlink "$normalized_pathname/$f" "$normalized_destination/$f"
				done
				;;

			*)
				;;
		esac
	done
}

setup
