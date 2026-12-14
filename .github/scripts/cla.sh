#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Edoardo Maria Montagna
# SPDX-License-Identifier: AGPL-3.0-or-later
#
# Contributor Licence Agreement (CLA.md): checks and records who has agreed.
#
#   cla.sh status PR   Sets the "Contributor licence agreement" commit status
#                      on the head of pull request PR.
#   cla.sh status-sha SHA
#                      The same, for every open pull request whose head is SHA.
#   cla.sh record PR   Appends the agreements given on the merged pull request
#                      PR to signatures.jsonl in the current directory (a
#                      checkout of the cla-signatures branch). Prints the
#                      number of new records.
#
# Every author of every commit must have agreed, either earlier (a record on
# the cla-signatures branch) or on this pull request, by posting a comment
# with the exact sentence below. The repository owner and bots are exempt.
# This script never runs code from the pull request: it reads only the
# GitHub API.
#
# Environment: GH_TOKEN, REPO (owner/name). Optional: EXEMPT (space-separated
# logins, default: the repository owner), DRY_RUN=1 (print, change nothing).

set -euo pipefail

CLA_VERSION="1.1"
SENTENCE="I have read the Contributor Licence Agreement, version ${CLA_VERSION}, and I agree to it."
CONTEXT="Contributor licence agreement"
BRANCH="cla-signatures"
FILE="signatures.jsonl"

die() { echo "cla.sh: $*" >&2; exit 2; }

cmd=${1:-}
pr=${2:-}
: "${REPO:?REPO is not set}"
if [[ $cmd == status-sha ]]; then
  [[ $pr =~ ^[0-9a-f]{40}$ ]] || die "SHA must be a full commit hash"
  prs=$(gh api --paginate "repos/$REPO/pulls?state=open&per_page=100" | jq -rs --arg sha "$pr" 'add // [] | .[] | select(.head.sha == $sha) | .number')
  [[ -n $prs ]] || { echo "No open pull request has head $pr."; exit 0; }
  for n in $prs; do "$0" status "$n"; done
  exit 0
fi
[[ $cmd == status || $cmd == record ]] || die "usage: cla.sh status|status-sha|record PR|SHA"
[[ $pr =~ ^[0-9]+$ ]] || die "PR must be a number"
exempt=" ${EXEMPT-${REPO%%/*}} "

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# The authors of the pull request's commits, as "id login" lines; an author
# whose e-mail is not linked to a GitHub account becomes "0 unlinked:<sha>".
gh api --paginate "repos/$REPO/pulls/$pr/commits" |
  jq -rs 'add | .[] | if .author then "\(.author.id) \(.author.login)" else "0 unlinked:\(.sha[0:7])" end' |
  sort -u > "$work/authors"

# The pull request's comments, and the agreements already recorded.
gh api --paginate "repos/$REPO/issues/$pr/comments" | jq -s 'add // []' > "$work/comments.json"
gh api -H "Accept: application/vnd.github.raw" "repos/$REPO/contents/$FILE?ref=$BRANCH" > "$work/recorded.jsonl" 2>/dev/null || : > "$work/recorded.jsonl"

# The comment by user ID $1 that contains the sentence on a line of its own.
agreement_comment() {
  jq -c --argjson id "$1" --arg s "$SENTENCE" '
    [.[] | select(.user.id == $id)
         | select(.body | split("\n") | map(gsub("^\\s+|\\s+$"; "")) | index($s))]
    | first // empty' "$work/comments.json"
}

recorded() {
  jq -e --argjson id "$1" --arg v "$CLA_VERSION" 'select(.id == $id and .cla == $v)' "$work/recorded.jsonl" > /dev/null
}

case $cmd in
status)
  missing=()
  while read -r id login; do
    if [[ $exempt == *" $login "* || $login == *"[bot]" ]]; then continue; fi
    if [[ $id == 0 ]]; then missing+=("$login"); continue; fi
    if recorded "$id" || [[ -n $(agreement_comment "$id") ]]; then continue; fi
    missing+=("$login")
  done < "$work/authors"

  if ((${#missing[@]} == 0)); then
    state=success
    description="Every author has agreed to the CLA, version $CLA_VERSION"
  else
    state=failure
    description="Not yet agreed: ${missing[*]}"
    description=${description:0:139}
  fi
  sha=$(gh api "repos/$REPO/pulls/$pr" --jq .head.sha)
  url="https://github.com/$REPO/blob/main/CLA.md"

  if [[ -n ${GITHUB_STEP_SUMMARY:-} ]]; then
    {
      echo "### Contributor licence agreement: $state"
      echo
      echo "$description."
      if [[ $state == failure ]]; then
        echo
        echo "Each author listed above should read [the agreement]($url) and post this comment on the pull request:"
        echo
        echo '```'
        echo "$SENTENCE"
        echo '```'
        echo
        echo "An \"unlinked\" author is a commit whose e-mail address is not linked to a GitHub account: link it in the GitHub e-mail settings, or amend the commit."
      fi
    } >> "$GITHUB_STEP_SUMMARY"
  fi

  echo "$state: $description (head $sha)"
  if [[ ${DRY_RUN:-} != 1 ]]; then
    gh api -X POST "repos/$REPO/statuses/$sha" \
      -f state="$state" -f context="$CONTEXT" -f description="$description" -f target_url="$url" > /dev/null
  fi
  ;;

record)
  merge_sha=$(gh api "repos/$REPO/pulls/$pr" --jq '.merge_commit_sha // ""')
  now=$(date -u +%Y-%m-%dT%H:%M:%SZ)
  added=0
  while read -r id login; do
    if [[ $id == 0 || $exempt == *" $login "* || $login == *"[bot]" ]]; then continue; fi
    if recorded "$id"; then continue; fi
    comment=$(agreement_comment "$id")
    [[ -n $comment ]] || continue
    line=$(jq -c --arg v "$CLA_VERSION" --arg s "$SENTENCE" --argjson pr "$pr" --arg merge "$merge_sha" --arg now "$now" '{
        cla: $v, id: .user.id, login: .user.login, statement: $s,
        pull_request: $pr, comment_id: .id, comment_url: .html_url,
        agreed_at: .created_at, merge_commit: $merge, recorded_at: $now
      }' <<< "$comment")
    if [[ ${DRY_RUN:-} == 1 ]]; then echo "$line" >&2; else echo "$line" >> "$FILE"; fi
    added=$((added + 1))
  done < "$work/authors"
  echo "$added"
  ;;
esac
