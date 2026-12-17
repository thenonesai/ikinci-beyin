#!/usr/bin/env bash
# İkinci Beyin — açılış hook'u (SessionStart).
# Core.md + son iki günlük + kısa durum bilgisini Claude'un bağlamına ekler.
# Sadece okur. İnternete bağlanmaz, hiçbir dosyayı değiştirmez.
#
# Claude Code uzun hook çıktısını bağlama almaz (yaklaşık 10 bin karakterin üstü
# bir dosyaya yazılır, Claude yalnızca kısa bir önizleme görür). Bu yüzden uzun
# günlüklerin yalnızca SONU gösterilir; en yeni iş ve "Yarım kalanlar" sondadır.

KASA="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
cd "$KASA" || exit 0

SINIR_CORE=5000     # bayt
SINIR_BUGUN=2800    # en yeni günlük
SINIR_ONCEKI=1200   # bir önceki günlük

echo "[IKINCI BEYIN] Oturum açılış bağlamı (hook tarafından otomatik eklendi)."
echo "Tarih: $(date '+%Y-%m-%d %H:%M')"
echo

# goster <dosya> <bayt sınırı> <bas|son>
goster() {
  [ -f "$1" ] || return 0
  boyut=$(wc -c < "$1" | tr -d ' ')
  echo "===== $1 ====="
  if [ "$boyut" -le "$2" ]; then
    cat "$1"
  elif [ "$3" = "bas" ]; then
    head -c "$2" "$1" | sed '$d'
    echo "[... $1 uzun ($boyut bayt): yalnızca başı gösterildi. Gerekirse dosyayı oku; bu dosyayı kısalt, ayrıntıyı notes/ altına taşı.]"
  else
    echo "[... $1 uzun ($boyut bayt): yalnızca son bölümü gösteriliyor. Öncesi gerekirse dosyayı oku.]"
    tail -c "$2" "$1" | sed '1d'
  fi
  echo
}

goster "Core.md" "$SINIR_CORE" bas

en_yeni=$(ls -1 daylog/*.md 2>/dev/null | sort -r | sed -n '1p')
onceki=$(ls -1 daylog/*.md 2>/dev/null | sort -r | sed -n '2p')
if [ -n "$en_yeni" ]; then
  goster "$en_yeni" "$SINIR_BUGUN" son
  [ -n "$onceki" ] && goster "$onceki" "$SINIR_ONCEKI" son
else
  echo "daylog boş: henüz günlük yok."
fi

say() { find "$1" -type f -name '*.md' 2>/dev/null | wc -l | tr -d ' '; }
inbox=$(find inbox -type f ! -name 'Buraya At*' ! -path 'inbox/islenmis/*' 2>/dev/null | wc -l | tr -d ' ')

echo "===== Durum ====="
echo "notes: $(say notes) not | knowledge: $(say knowledge) not | inbox'ta bekleyen: $inbox dosya"
echo "Kurallar CLAUDE.md içinde. Konuyla ilgili not olabilecekse önce notes/ ve knowledge/ içinde ara."
exit 0
