
set -euo pipefail

SOURCE="${1:-$HOME/projects}"
DEST="$HOME/backups"
DATE="$(date +'%Y-%m-%d_%H-%M-%S')"

mkdir -p "$DEST"

tar -czvf "$DEST/backup_${DATE}.tar.gz" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

echo "Backup of '$SOURCE' completed: $DEST/backup_${DATE}.tar.gz"

