#!/usr/bin/env bash

set -euo pipefail

WORKDIR=$(pwd)
OUTDIR="$WORKDIR/collected_files"
mkdir -p "$OUTDIR"

echo "Cloning repositories (if already present, 'git pull' will be attempted)..."

REPO1=https://github.com/suneethabulla/Employee-Management-System.git
REPO2=https://github.com/srithars/Sample-Ansible-Playbook-template.git

TMP1="$WORKDIR/_repo_ems"
TMP2="$WORKDIR/_repo_ansible"

if [ -d "$TMP1" ]; then
  echo "Updating $TMP1"
  (cd "$TMP1" && git pull || true)
else
  git clone "$REPO1" "$TMP1" || { echo "Failed to clone $REPO1"; exit 1; }
fi

if [ -d "$TMP2" ]; then
  echo "Updating $TMP2"
  (cd "$TMP2" && git pull || true)
else
  git clone "$REPO2" "$TMP2" || { echo "Failed to clone $REPO2"; exit 1; }
fi

echo "Copying likely Dockerfile and ansible templates to $OUTDIR"

# Try common locations for Dockerfiles and playbooks
cp -v "$TMP1"/ems-frontend/Dockerfile "$OUTDIR/" 2>/dev/null || true
cp -v "$TMP1"/ems-backend/Dockerfile "$OUTDIR/" 2>/dev/null || true
cp -rv "$TMP2"/* "$OUTDIR/ansible_template/" 2>/dev/null || true

echo "Finished. Collected files are in: $OUTDIR"
ls -la "$OUTDIR" || true
