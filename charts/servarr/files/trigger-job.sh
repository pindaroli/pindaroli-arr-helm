#!/usr/bin/env bash
set -euo pipefail

CONTENT_PATH="${1:-}"
CATEGORY="${2:-video-filebot}"
NORMALIZER_URL="${NORMALIZER_URL:-http://webhook-normalizer.arr.svc.cluster.local:9000/hooks/normalize}"

if [ -z "$CONTENT_PATH" ]; then
    echo "⚠️ Errore: Nessun CONTENT_PATH fornito a trigger-job.sh"
    exit 1
fi

echo "🚀 Innesco Webhook Normalizer K8s: $CONTENT_PATH (Categoria: $CATEGORY)"

curl -s -f -X POST "$NORMALIZER_URL" \
    --data-urlencode "path=${CONTENT_PATH}" \
    --data-urlencode "category=${CATEGORY}"

echo "✅ Richiesta di normalizzazione accettata da webhook-normalizer."
