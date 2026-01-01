# CKAD Practice Labs

This repository contains broken-by-default CKAD-style labs.

Usage:
- make setup    → create all lab environments
- make cleanup  → tear down all labs
- make reset    → cleanup + setup

Each lab includes:
- setup.yaml  (environment to create)
- task.md     (what to fix / complete)

## Local file prep (some tasks reference files under /opt or ~/home)
Run once (or anytime you want to reset files):
- bash scripts/prep-files.sh
