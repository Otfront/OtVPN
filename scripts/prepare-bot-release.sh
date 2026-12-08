#!/usr/bin/env bash
set -euo pipefail

[[ "$SOURCE_TAG" =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-[a-zA-Z0-9.-]+)?$ ]]
[[ "$TAG" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]

repo="repos/$GH_REPO"
release_by_id() { gh api "$repo/releases/$1"; }
asset_digests() {
  jq -e '
    .assets |
    if length > 0 and all(.[]; .state == "uploaded" and (.digest | test("^sha256:[0-9a-f]{64}$")))
    then map({name, size, digest}) | sort_by(.name)
    else error("release contains missing or unverified assets")
    end
  '
}
work=$(mktemp -d)
gh release view "$SOURCE_TAG" --json databaseId --jq .databaseId > "$work/source-id"
old_id=$(cat "$work/source-id")
release_by_id "$old_id" > "$work/source.json"
asset_digests < "$work/source.json" > "$work/expected.json"
title=$(jq -r '.name' "$work/source.json")
jq -r '.body // ""' "$work/source.json" > "$work/notes.md"
draft_tag=$TAG

if [[ "$REPLACE_PUBLISHED" == true ]]; then
  [[ "$SOURCE_TAG" == "$TAG" ]]
  jq -e '.draft == false and .prerelease == false and .immutable == false' "$work/source.json" >/dev/null
  latest_id=$(gh api "$repo/releases/latest" --jq .id)
  [[ "$latest_id" == "$old_id" ]]
  tag_sha=$(gh api "$repo/git/ref/tags/$TAG" --jq .object.sha)
  [[ "$tag_sha" =~ ^[0-9a-f]{40}$ ]]
  draft_tag="$TAG-bot-staging"
  backup_tag="$TAG-author-backup"
  if gh release view "$backup_tag" >/dev/null 2>&1; then
    echo "Backup release already exists for $TAG" >&2
    exit 1
  fi
else
  [[ "$SOURCE_TAG" != "$TAG" ]]
fi

version=${TAG#v}
mkdir "$work/assets"
gh release download "$SOURCE_TAG" --dir "$work/assets"
(
  cd "$work/assets"
  files=(
    "OtVPN-${version}-macos-arm64.dmg" "OtVPN-${version}-macos-arm64.app.tar.gz"
    "OtVPN-${version}-macos-arm64.app.tar.gz.sig" "OtVPN-${version}-windows-x64-setup.exe"
    "OtVPN-${version}-windows-x64-setup.exe.sig" "OtVPN-${version}-android-universal.apk"
    "OtVPN-${version}-linux-ubuntu-24.04-amd64.deb" "OtVPN-${version}-linux-ubuntu-24.04-amd64.deb.sig"
    "OtVPN-${version}-linux-debian-13-amd64.deb" "OtVPN-${version}-linux-debian-13-amd64.deb.sig"
    "OtVPN-${version}-linux-arch-x86_64.pkg.tar.zst" "OtVPN-${version}-linux-arch-x86_64.pkg.tar.zst.sig"
    latest-android.json latest-otvpn.json source-sha.txt
  )
  printf '%s\n' "${files[@]}" | LC_ALL=C sort > "$work/expected-sums"
  printf '%s\n' "${files[@]}" SHA256SUMS | LC_ALL=C sort > "$work/expected-files"
  find . -maxdepth 1 -type f -printf '%f\n' | LC_ALL=C sort | diff "$work/expected-files" -
  awk 'NF != 2 || length($1) != 64 || $1 !~ /^[[:xdigit:]]+$/ { exit 1 } { print $2 }' SHA256SUMS |
    LC_ALL=C sort | diff "$work/expected-sums" -
  sha256sum --strict -c SHA256SUMS
  expected_manifest=$(jq -r '.[] | select(.name == "SHA256SUMS").digest' "$work/expected.json")
  printf '%s  SHA256SUMS\n' "${expected_manifest#sha256:}" | sha256sum --strict -c -
)

# Drafts upload under a temporary release name during a stable replacement.
# Use the canonical Git tag only when the replacement is ready to publish.
gh release create "$draft_tag" "$work/assets/"* --draft --title "$title" --notes-file "$work/notes.md"
new_id=$(gh release view "$draft_tag" --json databaseId --jq .databaseId)
release_by_id "$new_id" > "$work/bot.json"
jq -e '.author.login == "github-actions[bot]" and .draft' "$work/bot.json" >/dev/null
asset_digests < "$work/bot.json" | diff "$work/expected.json" -

if [[ "$REPLACE_PUBLISHED" != true ]]; then
  gh release view "$draft_tag" --json author,url,isDraft
  exit 0
fi

# Recheck the source before the cutover. If the promotion fails, restore the
# original release by ID, with its original assets and counters still attached.
stable_id=$(gh api "$repo/releases/tags/$TAG" --jq .id)
[[ "$stable_id" == "$old_id" ]]
[[ "$(gh api "$repo/releases/latest" --jq .id)" == "$old_id" ]]
[[ "$(gh api "$repo/git/ref/tags/$TAG" --jq .object.sha)" == "$tag_sha" ]]
release_by_id "$old_id" | asset_digests | diff "$work/expected.json" -

restore_original() {
  local current_id
  current_id=$(gh api "$repo/releases/tags/$TAG" --jq .id 2>/dev/null || true)
  if [[ "$current_id" == "$new_id" ]]; then
    echo "Bot release already occupies $TAG; inspect the published state." >&2
  elif [[ "$current_id" != "$old_id" ]]; then
    gh api --method PATCH "$repo/releases/$old_id" \
      -f tag_name="$TAG" -F draft=false -f make_latest=true --silent
  fi
}

trap 'restore_original' ERR
gh api --method PATCH "$repo/releases/$old_id" \
  -f tag_name="$backup_tag" -F draft=true -f make_latest=false --silent
release_by_id "$old_id" | jq -e --arg backup "$backup_tag" '.draft and .tag_name == $backup' >/dev/null
[[ "$(gh api "$repo/git/ref/tags/$TAG" --jq .object.sha)" == "$tag_sha" ]]
gh api --method PATCH "$repo/releases/$new_id" \
  -f tag_name="$TAG" -F draft=false -f make_latest=true --silent
trap - ERR

gh api "$repo/releases/latest" > "$work/latest.json"
jq -e --arg tag "$TAG" --argjson id "$new_id" '
  .id == $id and .tag_name == $tag and .draft == false and .author.login == "github-actions[bot]"
' "$work/latest.json" >/dev/null
asset_digests < "$work/latest.json" | diff "$work/expected.json" -
[[ "$(gh api "$repo/git/ref/tags/$TAG" --jq .object.sha)" == "$tag_sha" ]]
jq -r '.html_url' "$work/latest.json"
