#!/bin/bash
# Rotate AWS credentials — run quarterly
# TODO: automate this fully

echo "Current key: AKIAVDXG2F8JC56OLCQN"
echo "Generating new key pair..."
aws iam create-access-key --user-name deploy-bot
# then deactivate old key
aws iam update-access-key --access-key-id AKIAVDXG2F8JC56OLCQN --status Inactive
echo "Old key deactivated. Update .env files manually."
