#!/usr/bin/env bash

set -eu
set -o pipefail

fail () {
  echo "$1" >&2
  exit 1
}

check_env () {
  local cmd status markers file
  for cmd in git sed rm mise; do
    command -v "$cmd" >/dev/null || fail "Could not find '$cmd'."
  done
  [[ -d .git ]] || fail 'Run this script from the root of a fresh clone.'
  status=$(git status --porcelain --untracked-files=normal)
  [[ -z $status ]] || fail 'Commit or stash your changes first.'
  git remote get-url origin >/dev/null || fail 'Expected an origin remote.'
  git ls-files --error-unmatch makenew.sh .gitattributes README.md LICENSE.txt \
    .github/workflows/format.yml .github/workflows/semantic-release.yml \
    .github/workflows/actions.lock .releaserc.json >/dev/null
  markers=$(sed -En 's/^<!-- makenew:(start|end) -->[[:space:]]*$/\1/p' README.md)
  [[ $markers == $'start\nend' ]] || fail 'Expected one pair of makenew markers in README.md.'
  for file in README.md LICENSE.txt; do
    [[ ! -e $file.sedbak && ! -L $file.sedbak ]] || fail "Backup already exists: $file.sedbak"
  done
  echo 'Ready to bootstrap your new project!'
}

stage_env () {
  echo 'Removing origin and tags.'
  git for-each-ref --format='delete %(refname)' refs/tags | git update-ref --stdin
  git remote rm origin
  git rm makenew.sh .gitattributes
  echo 'Staging changes.'
  git add --all
  echo 'Review the changes with git diff --cached.'
}

replace () {
  local file=$1
  shift
  sed -i.sedbak "$@" "./$file"
  rm "./$file.sedbak"
}

escape () {
  printf '%s\n' "$1" | sed 's/[\\&|]/\\&/g'
}

remove_workflow () {
  local workflow=".github/workflows/$1.yml"
  mise --no-config exec yq@4.55.1 -- yq -i -I 4 "
    del(.workflows[\"$workflow\"]) |
    ([.workflows[][]] | unique) as \$refs |
    .dependencies |= pick(\$refs)
  " .github/workflows/actions.lock
  git rm "$workflow"
}

makenew () {
  read -r -p '> Project title (My Project): ' mk_title
  read -r -p '> Project description: ' mk_description
  read -r -p '> Author name (Linus Torvalds): ' mk_author
  read -r -p '> GitHub user or organization name (my-user): ' mk_user
  read -r -p '> GitHub repository name (my-project): ' mk_repo
  read -r -p '> Enable automatic formatting on pull requests? [y/N] ' mk_format
  read -r -p '> Enable automatic versioning with semantic-release? [y/N] ' mk_semantic
  read -r -p '> Configure OpenSpec skills? [y/N] ' mk_skills

  [[ -n $mk_title && -n $mk_description && -n $mk_author ]] || fail 'Title, description, and author are required.'
  [[ $mk_title$mk_description$mk_author != *[[:cntrl:]]* ]] || fail 'Control characters are not supported.'
  [[ $mk_user =~ ^[a-zA-Z0-9][a-zA-Z0-9-]*$ ]] || fail 'Invalid GitHub owner.'
  [[ $mk_repo =~ ^[a-zA-Z0-9_.-]+$ && $mk_repo != . && $mk_repo != .. ]] || fail 'Invalid GitHub repository name.'

  for answer in "$mk_format" "$mk_semantic" "$mk_skills"; do
    case $answer in
      ''|[Yy]|[Yy][Ee][Ss]|[Nn]|[Nn][Oo]) ;;
      *) fail 'Answer yes or no for each optional feature.' ;;
    esac
  done

  mise install
  if [[ $mk_skills == [Yy]* ]]; then
    mise exec -- openspec init --scope project
  fi

  if [[ $mk_format != [Yy]* ]]; then
    remove_workflow format
    replace README.md \
      -e 's/^The version and format GitHub actions require /The version GitHub action requires /' \
      -e 's/^Set these additional secrets to enable the actions:$/Set these additional secrets to enable the action:/'
  fi
  if [[ $mk_semantic != [Yy]* ]]; then
    remove_workflow semantic-release
    git rm .releaserc.json
    replace README.md -e '/^#### Automatic$/,/^#### Manual$/ { /^#### Manual$/N; d; }'
  fi

  replace README.md \
    -e '/^<!-- makenew:start -->[[:space:]]*$/,/^<!-- makenew:end -->[[:space:]]*$/c\
TODO
' \
    -e "s|github\.com/makenew/project|github.com/$mk_user/$mk_repo|g" \
    -e "s|^[$] cd project$|$ cd $mk_repo|" \
    -e "s|^# Project Skeleton$|# $(escape "$mk_title")|" \
    -e "s|^Skeleton for a software project\.$|$(escape "$mk_description")|"
  replace LICENSE.txt -e "s|Evan Sosenko|$(escape "$mk_author")|"
}

check_env
makenew
mise run format
stage_env
exit
