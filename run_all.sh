#!/bin/sh
# すべてのサンプルを番号順に実行する
cd "$(dirname "$0")" || exit 1
for f in [0-9][0-9]_*.swift; do
    echo "===== $f ====="
    swift "$f" || exit 1
    echo
done
