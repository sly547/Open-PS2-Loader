#!/bin/bash

## Download lwNBD
REPO_URL="https://github.com/547/lwNBD.git"
REPO_FOLDER="modules/network/lwNBD"
COMMIT="12bb6cdc3e739f1f297acdf72cfccc85a08de8a4"
if test ! -d "$REPO_FOLDER"; then
  git clone $REPO_URL "$REPO_FOLDER" || { exit 1; }
  (cd $REPO_FOLDER && git checkout "$COMMIT" && cd -) || { exit 1; }
else
  (cd "$REPO_FOLDER" && git fetch origin && git checkout "$COMMIT" && cd - )|| exit 1
fi
