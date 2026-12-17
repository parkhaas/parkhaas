#!/bin/sh
# git pull-all — 현재 저장소의 모든 로컬 브랜치를 최신으로 맞춘다.
# 2026-12-07 ~/.gitconfig 의 alias 를 파일로 옮김(동작은 그대로, 로고만 추가).
# 연결(기기마다 1회):
#   git config --global alias.pull-all "!sh '<이 파일의 절대 경로>'"
# ---- parkhaas logo ----
cat >&2 <<'LOGO_EOF'
    ____  ___    ____  __ __ __  __ ___    ___   _____
   / __ \/   |  / __ \/ //_// / / //   |  /   | / ___/
  / /_/ / /| | / /_/ / ,<  / /_/ // /| | / /| | \__ \
 / ____/ ___ |/ _, _/ /| |/ __  // ___ |/ ___ |___/ /
/_/   /_/  |_/_/ |_/_/ |_/_/ /_//_/  |_/_/  |_/____/

  git pull-all - update every local branch of this repository

LOGO_EOF
# -----------------------

git fetch --all
git for-each-ref --format="%(refname:short)" refs/heads/ | xargs -I {} git fetch origin {}:{} 2>/dev/null
git pull
