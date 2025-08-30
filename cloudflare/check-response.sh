RESULT=$(curl -s "$CHECK_DOMAIN_NAME" -i)
if [[ "$RESULT" == *"200"* ]]; then
  exit 0
fi
