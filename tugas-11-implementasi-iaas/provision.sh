#!/bin/bash
# Tugas 11 - Script Otomasi Perusahaan
#
# Pilih SATU skenario di bawah (atau buat versi kalian sendiri, jelaskan di README.md):
#   1. Backup otomatis terjadwal
#   2. Log rotation & cleanup
#   3. Health check periodik
#
# Skenario yang dipilih: 1. Backup otomatis terjadwal


# TODO 1: implementasikan skenario otomasi yang kalian pilih di sini.
set -euo pipefail

LOG_FILE="/opt/provision/provision.log"
SOURCE_DIR="/data/penting"
BACKUP_DIR="/data/backup"
BACKUP_SCRIPT="/opt/provision/backup.sh"

mkdir -p "$(dirname "$LOG_FILE")"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

log "Provisioning dimulai - simulasi VM baru menyala"

# Pembuatan folder dan data dummy
mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"
echo "Data penting FoodGo - dibuat $(date '+%F %T')" > "$SOURCE_DIR/laporan.txt"
echo "id,menu,harga" > "$SOURCE_DIR/menu.csv"
log "Folder $SOURCE_DIR dan $BACKUP_DIR siap"

# Buat script backup yang akan dipanggil cron
cat > "$BACKUP_SCRIPT" << 'EOF'
#!/bin/bash
SOURCE_DIR="/data/penting"
BACKUP_DIR="/data/backup"
LOG_FILE="/opt/provision/provision.log"
TS=$(date +%Y%m%d-%H%M%S)
TARGET="$BACKUP_DIR/backup-$TS"

mkdir -p "$TARGET"
rsync -a "$SOURCE_DIR"/ "$TARGET"/
echo "$(date '+%Y-%m-%d %H:%M:%S') - Backup selesai ke $TARGET" >> "$LOG_FILE"

# Hapus backup lebih dari 7 hari
find "$BACKUP_DIR" -maxdepth 1 -type d -name 'backup-*' -mtime +7 -exec rm -rf {} \;
EOF
chmod +x "$BACKUP_SCRIPT"
log "Script backup dibuat di $BACKUP_SCRIPT"

# Jadwalkan cron: setiap menit (untuk demo; produksi bisa '0 2 * * *')
echo "* * * * * root $BACKUP_SCRIPT" > /etc/cron.d/backup-foodgo
chmod 0644 /etc/cron.d/backup-foodgo
log "Jadwal cron dipasang: backup tiap 1 menit"

# Jalankan backup pertama langsung
"$BACKUP_SCRIPT"

# Jalankan cron daemon di background
service cron start > /dev/null 2>&1 || cron
log "Cron daemon aktif"

log "Provisioning selesai"

# Jaga container tetap hidup agar bisa diamati
tail -f /dev/null