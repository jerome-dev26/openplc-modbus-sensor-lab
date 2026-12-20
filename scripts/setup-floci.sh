#!/usr/bin/env bash
# Sets up the local floci emulator: KMS key, encrypted queue, send-only IAM
# user, and the floci-sender AWS CLI profile. Run on a fresh emulator.
set -euo pipefail

EP="${EP:-http://localhost:4567}"
export AWS_PAGER=""

case "$EP" in
  http://localhost:*|http://127.0.0.1:*) ;;
  *) echo "Refusing to run: endpoint is not local" >&2; exit 1 ;;
esac

admin() { aws --profile floci --endpoint-url "$EP" "$@"; }

KEY_ARN=$(admin kms create-key --description "plc-telemetry queue key" \
  --query KeyMetadata.Arn --output text)
KEY_ID="${KEY_ARN##*/}"
echo "KMS key ARN: $KEY_ARN"
[[ "$KEY_ARN" == arn:aws:kms:* ]] || { echo "Unexpected key ARN" >&2; exit 1; }

admin kms create-alias --alias-name alias/plc-telemetry --target-key-id "$KEY_ID"

admin sqs create-queue --queue-name plc-telemetry >/dev/null
admin sqs set-queue-attributes \
  --queue-url "$EP/000000000000/plc-telemetry" \
  --attributes KmsMasterKeyId=alias/plc-telemetry,KmsDataKeyReusePeriodSeconds=300

POLICY_FILE=$(mktemp)
sed "s|KMS_KEY_ARN_PLACEHOLDER|$KEY_ARN|" policies/plc-sender-policy.json > "$POLICY_FILE"
python3 -m json.tool "$POLICY_FILE" > /dev/null || { cat "$POLICY_FILE" >&2; exit 1; }
cat "$POLICY_FILE"

admin iam create-policy --policy-name plc-sender \
  --policy-document "file://$POLICY_FILE" >/dev/null
rm -f "$POLICY_FILE"

admin iam create-user --user-name plc-sender >/dev/null
admin iam attach-user-policy --user-name plc-sender \
  --policy-arn arn:aws:iam::000000000000:policy/plc-sender

read -r KEY_ID_AK SECRET < <(admin iam create-access-key --user-name plc-sender \
  --query 'AccessKey.[AccessKeyId,SecretAccessKey]' --output text)

aws configure set aws_access_key_id "$KEY_ID_AK" --profile floci-sender
aws configure set aws_secret_access_key "$SECRET" --profile floci-sender
aws configure set region us-east-1 --profile floci-sender
aws configure set endpoint_url "$EP" --profile floci-sender

echo "Done. Encrypted queue ready; sender profile 'floci-sender' points at $EP"
