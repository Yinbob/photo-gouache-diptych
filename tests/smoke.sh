#!/bin/bash
# Run from any directory. Only the bundled fictional example is processed.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d "${TMPDIR:-/tmp}/diptych.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
swiftc -O -warnings-as-errors -module-cache-path "$work/modules" scripts/compose.swift -o "$work/compose"
app="$work/compose"
photo=examples/lighthouse.jpg
panel=assets/panel.png
pin=assets/pin.png
expect_error() {
    if "$app" "$@" >"$work/rejected.log" 2>&1; then
        echo "Unexpected success: $*" >&2
        exit 1
    fi
}
compose() {
    local name=$1
    shift
    "$app" "$photo" "$panel" "$work/$name" "$@" >"$work/$name.log"
    grep -q 'PNG photo RGB mismatches outside seam, pin and postmark 0$' "$work/$name.log"
    for suffix in .jpg .png -preview.jpg; do
        test -s "$work/$name$suffix"
    done
}
"$app" --help
"$app" "$photo"
compose sample --pin "$pin"
seed=$(awk '/^Tear seed / { print $3 }' "$work/sample.log")
test -n "$seed"
compose replay 0.5 0.5 --pin "$pin" --tear-seed "$seed" --fray 1.25
compose classic --pin "$pin" --tear-seed "$seed" --fray 1
compose flat --plain
compose bare --pin "$pin" --no-postmark
compose dated --pin "$pin" --postmark-place "NORTH POINT" --postmark-date "08 JUN 2025"
compose moved --pin "$pin" --postmark-place "北京" --postmark-x 0.70
expect_error "$photo" "$panel" "$work/reject" --pin "$pin" --postmark-x 0.95
expect_error "$photo" "$panel" "$work/reject" --pin "$pin" --postmark-date ""
expect_error "$photo" "$panel" "$work/reject" --pin "$pin" --no-postmark --postmark-place "TEST"
expect_error "$photo" "$panel" "$work/reject" --plain --postmark-place "TEST"
compose different --pin "$pin" --angle -8 --tear-seed 73 --tear-depth 0.015 --fray 0
expect_error "$photo" "$panel" "$work/sample" --plain
expect_error "$photo" "$panel" "$work/reject" --pin "$pin" --fray 2.01
expect_error "$photo" "$panel" "$work/reject" --pin "$pin" --fray nan
expect_error "$photo" "$panel" "$work/reject" --pin "$pin" --tear-depth 0.1
expect_error "$photo" "$panel" "$work/reject" --pin "$photo"
expect_error "$photo" "$panel" "$work/reject" --plain --pin "$pin"
expect_error "$photo" "$panel" "$work/reject" --plain --fray 0.5
expect_error "$photo" "$panel" "$work/reject"
swift -module-cache-path "$work/modules" tests/check.swift "$work"
