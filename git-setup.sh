#!/bin/bash
#
# Requires https://github.com/dandavison/delta
git config --global core.pager "delta"
git config --global interactive.diffFilter "delta --color-only"
# delta.diff-so-fancy
# https://github.com/dandavison/delta/blob/a3fd4bb710bfbf96cae92d083555236ca131a09d/src/features/diff_so_fancy.rs
# ( but with normal highlighting )
git config --global delta.file-style "omit"
git config --global delta.hunk-header-style "file bold line-number syntax"
git config --global delta.hunk-header-file-style "#bbbbbb"
git config --global delta.hunk-header-line-number-style "#0088aa"
git config --global delta.hunk-header-decoration-style "bold yellow ul ol"
# n/N for forward/back
git config --global delta.navigate "true"
git config --global delta.side-by-side "true"
git config --global delta.syntax-theme "TwoDark"

git config --global merge.conflictstyle "diff3"
git config --global diff.colorMoved "default"
git config --global init.defaultBranch "main"

if [ "$USER" = "nvp-ai" ]; then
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
  git config --global core.hooksPath "$PWD/home/.config/git/hooks"
else
  git config --global user.email "199018+NullVoxPopuli@users.noreply.github.com"
  git config --global user.name "NullVoxPopuli"
fi

