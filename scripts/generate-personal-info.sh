#!/usr/bin/env bash
set -euo pipefail

variant=$1
build_dir=$2
contact_file=${CONTACT_FILE:-.secrets}
if [[ -f "$contact_file" ]]; then
    source "$contact_file"
fi

# Only the private build can include the phone number.
phone=""
if [[ "$variant" == private ]]; then
    phone=${PERSONAL_PHONE:-}
fi

info=$(mktemp "$build_dir/.personal_info.XXXXXX")
trap 'rm -f "$info"' EXIT
cat > "$info" <<TEX
\\newcommand{\\personalName}{${PERSONAL_NAME:-$(id -un)}}
\\newcommand{\\personalEmail}{${PERSONAL_EMAIL:-}}
\\newcommand{\\personalWebsite}{${PERSONAL_WEBSITE:-}}
\\newcommand{\\personalSchoolEmail}{${PERSONAL_SCHOOL_EMAIL:-}}
\\newcommand{\\personalPhone}{$phone}
TEX
if ! cmp -s "$info" "$build_dir/personal_info.tex"; then
    mv "$info" "$build_dir/personal_info.tex"
fi
