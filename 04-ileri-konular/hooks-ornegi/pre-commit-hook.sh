#!/bin/bash
# ==============================================================================
# Claude Code ile Entegre Git Pre-Commit Hook
#
# Kurulum:
#   cp pre-commit-hook.sh .git/hooks/pre-commit
#   chmod +x .git/hooks/pre-commit
#
# Bu hook, her git commit öncesinde Claude Code'u kullanarak:
#   1. Staged dosyaları analiz eder
#   2. Potansiyel sorunları raporlar
#   3. Ciddi sorun varsa commit'i durdurur
#
# Gereksinimler:
#   - claude CLI kurulu ve PATH'de
#   - ANTHROPIC_API_KEY ortam değişkeni ayarlı
# ==============================================================================

set -euo pipefail

# Renkli çıktı için
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # Renk sıfırla

# Claude CLI varlığını kontrol et
if ! command -v claude &> /dev/null; then
    echo -e "${YELLOW}[hook]${NC} Claude CLI bulunamadı, hook atlanıyor."
    exit 0
fi

# API key varlığını kontrol et
if [ -z "${ANTHROPIC_API_KEY:-}" ]; then
    echo -e "${YELLOW}[hook]${NC} ANTHROPIC_API_KEY ayarlı değil, hook atlanıyor."
    exit 0
fi

echo -e "${BLUE}[Claude Code]${NC} Staged değişiklikler analiz ediliyor..."

# Staged dosyaları al (silinen dosyaları hariç tut)
STAGED_FILES=$(git diff --cached --name-only --diff-filter=ACM)

if [ -z "$STAGED_FILES" ]; then
    echo -e "${GREEN}[Claude Code]${NC} Staged dosya yok, commit devam ediyor."
    exit 0
fi

# Staged diff'i geçici dosyaya yaz
DIFF_FILE=$(mktemp /tmp/claude-pre-commit-XXXXXX.diff)
git diff --cached > "$DIFF_FILE"

echo -e "${BLUE}[Claude Code]${NC} Analiz edilen dosyalar:"
echo "$STAGED_FILES" | while read -r f; do
    echo "  - $f"
done

# Claude'a analiz yaptır
CLAUDE_OUTPUT=$(claude --dangerously-skip-permissions --print \
    "Aşağıdaki git diff'ini incele. Şunları ara:
1. Açık metin API key, şifre veya token (CRITICAL)
2. TODO/FIXME yorumları (WARNING)
3. Debugging için bırakılmış console.log/print ifadeleri (WARNING)
4. Syntax hataları (ERROR)

Diff:
$(cat "$DIFF_FILE")

Yanıtını şu JSON formatında ver (başka hiçbir şey yazma):
{
  \"critical\": [\"...\"],
  \"errors\": [\"...\"],
  \"warnings\": [\"...\"],
  \"block_commit\": true/false
}

critical veya errors listesi boşsa [] kullan.
block_commit: critical veya errors varsa true, yoksa false." 2>/dev/null || echo '{"critical":[],"errors":[],"warnings":[],"block_commit":false}')

# Geçici dosyayı temizle
rm -f "$DIFF_FILE"

# Sonuçları ayrıştır (jq varsa kullan, yoksa grep)
if command -v jq &> /dev/null; then
    BLOCK=$(echo "$CLAUDE_OUTPUT" | jq -r '.block_commit // false' 2>/dev/null || echo "false")
    CRITICALS=$(echo "$CLAUDE_OUTPUT" | jq -r '.critical[]?' 2>/dev/null || echo "")
    ERRORS=$(echo "$CLAUDE_OUTPUT" | jq -r '.errors[]?' 2>/dev/null || echo "")
    WARNINGS=$(echo "$CLAUDE_OUTPUT" | jq -r '.warnings[]?' 2>/dev/null || echo "")
else
    # Basit grep ile kontrol
    BLOCK=$(echo "$CLAUDE_OUTPUT" | grep -o '"block_commit": *true' | head -1 | grep -c 'true' || echo "0")
    CRITICALS=""
    ERRORS=""
    WARNINGS=""
fi

# Sonuçları göster
if [ -n "$CRITICALS" ]; then
    echo -e "\n${RED}[CRITICAL]${NC}"
    echo "$CRITICALS" | while read -r line; do
        [ -n "$line" ] && echo -e "  ${RED}✗${NC} $line"
    done
fi

if [ -n "$ERRORS" ]; then
    echo -e "\n${RED}[ERROR]${NC}"
    echo "$ERRORS" | while read -r line; do
        [ -n "$line" ] && echo -e "  ${RED}✗${NC} $line"
    done
fi

if [ -n "$WARNINGS" ]; then
    echo -e "\n${YELLOW}[WARNING]${NC}"
    echo "$WARNINGS" | while read -r line; do
        [ -n "$line" ] && echo -e "  ${YELLOW}⚠${NC} $line"
    done
fi

# Commit kararı
if [ "$BLOCK" = "true" ] || [ "$BLOCK" = "1" ]; then
    echo -e "\n${RED}[Claude Code]${NC} Kritik sorunlar bulundu. Commit engellendi."
    echo -e "Sorunları düzeltin veya zorla commit için: git commit --no-verify"
    exit 1
else
    echo -e "\n${GREEN}[Claude Code]${NC} Analiz tamamlandı. Commit devam ediyor."
    exit 0
fi
