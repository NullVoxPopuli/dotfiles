#!/bin/bash
#
# Git setup for the AI agent's machine account ($USER is nvp-ai).
# git-setup.sh sources this file from the repository root.

# The AI agent commits as its own GitHub account and signs each commit.
# The hooks add NullVoxPopuli as a co-author.
agent_email="268630448+NullVoxPopuli-ai-agent@users.noreply.github.com"

if ! gpg --list-secret-keys "$agent_email" > /dev/null 2>&1; then
  gpg --batch --passphrase '' --quick-gen-key "NullVoxPopuli-ai-agent <$agent_email>" ed25519 sign never
  echo "Add this key to https://github.com/settings/gpg/new on the NullVoxPopuli-ai-agent account:"
  gpg --armor --export "$agent_email"
fi

git config --global user.email "$agent_email"
git config --global user.name "NullVoxPopuli-ai-agent"
git config --global user.signingkey "$agent_email"
git config --global commit.gpgsign true
git config --global tag.gpgsign true
git config --global core.hooksPath "$PWD/agents/nvp-ai/git-hooks"
