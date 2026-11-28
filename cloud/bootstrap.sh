#!/usr/bin/env bash
# Paste this file into the knowledge-work cloud environment's "Setup script" field on claude.ai, once.
# It clones cowork-setup and runs cloud/setup.sh from the clone, so changes to the repository
# reach the environment on its next build with nothing to paste again.
set -euo pipefail

rm -rf /opt/cowork-setup
git clone -q --depth 1 --branch main https://github.com/harry-burton-dev/cowork-setup.git /opt/cowork-setup
bash /opt/cowork-setup/cloud/setup.sh
