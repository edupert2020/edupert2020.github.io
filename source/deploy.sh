#!/bin/bash
# 빌드 결과(source/docs)를 저장소 최상위로 옮겨 GitHub Pages에 공개될 상태로 만듭니다.
# 사용: bash source/deploy.sh   (커밋·푸시는 따로)
set -e
cd "$(dirname "$0")"
# 필요한 패키지가 설치된 파이썬을 고름(python3 우선, 없으면 python)
PY=python3
"$PY" -c 'import yaml, markdown, jinja2, PIL' 2>/dev/null || PY=python
"$PY" build.py
cd ..
# 최상위의 이전 빌드 결과를 지우고(저장소 관리 파일·source는 남김) 새 결과로 바꿈
find . -mindepth 1 -maxdepth 1 ! -name '.git' ! -name 'source' ! -name '.gitignore' ! -name 'CLAUDE.md' ! -name '.claude' -exec rm -rf {} +
cp -a source/docs/. .
rm -rf source/docs source/__pycache__
echo "deployed"
