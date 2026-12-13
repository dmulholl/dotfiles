#!/usr/bin/env bash
set -euo pipefail

# Increase the maximum number of files the process can have open.
ulimit -n 4096

source $HOME/.dotlocal/env/borg.sh

if test ! -v BORG_REPO; then
    echo "error: missing environment variable BORG_REPO"
    exit 1
fi

termtitle green "Borg: ${HOME} --> ${BORG_REPO}"

cp "$HOME/Library/Application Support/Code/User/settings.json" "$HOME/dev/etc/vscode/settings.json"

borg create --stats ::'{user}-{utcnow}' \
    ~/Books                             \
    ~/Documents                         \
    ~/Pictures                          \
    ~/dev                               \
    ~/.config                           \
    ~/.dotfiles                         \
    ~/.dotlocal                         \
    ~/.ssh                              \
    ~/.aws                              \
    --exclude "*.Spotlight*"            \
    --exclude "*.DS_Store"              \
    --exclude "*.DocumentRevisions*"    \
    --exclude "*.pyc"                   \
    --exclude "*/__pycache__"           \
    --exclude "*.fseventd"              \
    --exclude "*.fseventsd"             \
    --exclude "*.localized"             \
    --exclude "*.osm.pbf"               \
    --exclude "$HOME/dev/tmp"           \
    --exclude "$HOME/dev/go"            \
    --exclude "$HOME/dev/maps"          \
    --exclude "$HOME/.config/borg"

borg prune --keep-daily 7 --keep-weekly 4 --keep-monthly 12
