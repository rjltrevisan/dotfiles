#!/usr/bin/env bash
# Weekly backup of Hermes config/skills/memories/cron/state.
# Backs up user data only (config, skills, memories, cron, auth, state) —
# excludes heavy runtime/app dirs that are reinstallable (hermes-agent,
# node, bin, caches, and the backups dir itself).
# On success: silent. On failure: prints an error for the cron watchdog.
set -uo pipefail
SRC="$HOME/.hermes"
DEST="$HOME/.hermes/backups"
mkdir -p "$DEST"
TS="$(date +%Y%m%d-%H%M%S)"
if tar -czf "$DEST/hermes-$TS.tar.gz" \
  --exclude=".hermes/image_cache" \
  --exclude=".hermes/audio_cache" \
  --exclude=".hermes/models_dev_cache.json" \
  --exclude=".hermes/cache" \
  --exclude=".hermes/backups" \
  --exclude=".hermes/hermes-agent" \
  --exclude=".hermes/node" \
  --exclude=".hermes/bin" \
  -C "$HOME" .hermes 2>/tmp/hermes-backup-err; then
  # keep most recent 8 snapshots
  ls -1t "$DEST"/hermes-*.tar.gz 2>/dev/null | tail -n +9 | xargs -r rm -f
  exit 0
else
  echo "Hermes backup FAILED at $TS"
  echo "--- tar stderr ---"
  cat /tmp/hermes-backup-err
  # leave a conspicuous failure flag you can check any time
  echo "$(date): Hermes backup failed — see $DEST/hermes-$TS.err" > "$DEST/BACKUP_FAILED_$TS.flag"
  cp /tmp/hermes-backup-err "$DEST/hermes-$TS.err"
  exit 1
fi
