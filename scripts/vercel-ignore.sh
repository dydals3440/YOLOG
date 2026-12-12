#!/usr/bin/env bash
# Vercel은 종료 코드 0이면 배포를 생략하고, 1이면 빌드한다.
set -o pipefail
previous=$VERCEL_GIT_PREVIOUS_SHA
if [[ "$previous" =~ ^[0-9a-f]{40}$ ]] &&
  git diff --quiet "$previous" HEAD -- ':!*.md' ':!.github'; then
  exit 0
fi

# 스택에 위층 PR이 있으면 아래층 미리보기만 생략한다. 조회 실패 시 빌드한다.
if [[ "$VERCEL_ENV" == preview && -n "$VERCEL_GIT_COMMIT_REF" ]] &&
  curl -fsSG --max-time 10 --data-urlencode "base=$VERCEL_GIT_COMMIT_REF" \
    'https://api.github.com/repos/dydals3440/YOLOG/pulls?state=open&per_page=1' |
    grep -E '"number"[[:space:]]*:' >/dev/null; then
  exit 0
fi
exit 1
