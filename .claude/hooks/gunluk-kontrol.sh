#!/usr/bin/env bash
# İkinci Beyin — günlük hatırlatıcısı (Stop hook'u).
# Claude cevabını bitirdiğinde çalışır. Bugünün günlüğü hiç yoksa Claude'u
# bir kez durdurup günlüğe yazmasını ister. Günlük varsa hiçbir şey yapmaz.
# Kural dosyası "unutulabilir"; hook unutmaz.

KASA="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
girdi=$(cat)

# Bu hook zaten bir kez durdurduysa tekrar durdurma (sonsuz döngü olmasın).
if echo "$girdi" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
  exit 0
fi

bugun="$KASA/daylog/$(date '+%Y-%m-%d').md"
if [ ! -f "$bugun" ]; then
  echo '{"decision":"block","reason":"Bugünün günlüğü (daylog/'"$(date '+%Y-%m-%d')"'.md) henüz yok. Bu oturumda kalıcı değeri olan bir şey yapıldıysa CLAUDE.md kurallarına göre günlüğe kısa bir satır ekle. Hiçbir şey yapılmadıysa sadece tarih başlığıyla boş günlük aç."}'
fi
exit 0
