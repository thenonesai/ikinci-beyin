#!/usr/bin/env bash
# İkinci Beyin — açılış hook'u (SessionStart).
# Core.md + son iki günlük + kısa durum bilgisini Claude'un bağlamına ekler.
# Sadece okur. İnternete bağlanmaz, hiçbir dosyayı değiştirmez.

KASA="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
cd "$KASA" || exit 0

echo "[IKINCI BEYIN] Oturum açılış bağlamı (hook tarafından otomatik eklendi)."
echo "Tarih: $(date '+%Y-%m-%d %H:%M')"
echo

goster() {
  if [ -f "$1" ]; then
    echo "===== $1 ====="
    cat "$1"
    echo
  fi
}

goster "Core.md"

gunlukler=$(ls -1 daylog/*.md 2>/dev/null | sort -r | head -n 2)
if [ -n "$gunlukler" ]; then
  for g in $gunlukler; do goster "$g"; done
else
  echo "daylog boş: henüz günlük yok."
fi

say() { find "$1" -type f -name '*.md' 2>/dev/null | wc -l | tr -d ' '; }
inbox=$(find inbox -type f ! -name 'Buraya At.md' ! -path 'inbox/islenmis/*' 2>/dev/null | wc -l | tr -d ' ')

echo "===== Durum ====="
echo "notes: $(say notes) not | knowledge: $(say knowledge) not | inbox'ta bekleyen: $inbox dosya"
echo "Kurallar CLAUDE.md içinde. Konuyla ilgili not olabilecekse önce notes/ ve knowledge/ içinde ara."
exit 0
