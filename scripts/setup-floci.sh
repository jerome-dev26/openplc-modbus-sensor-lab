#!/usr/bin/env bash
set -euo pipefail

EP="${EP:-http://localhost:4567}"
export AWS_PAGER=""
admin() { aws --profile floci --endpoint-url "$EP" "$@"; }

admin sqs create-queue --queue-name plc-telemetry
admin iam create-policy --policy-name plc-sender \
  --policy-document file://policies/plc-sender-policy.json
admin iam create-user --user-name plc-sender
admin iam attach-user-policy --user-name plc-sender \
  --policy-arn arn:aws:iam::000000000000:policy/plc-sender
admin iam create-access-key --user-name plc-sender
