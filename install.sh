#!/bin/sh
# AMIHOSHI の節（ノード）を入れる台本。 sudo sh install.sh
#
# 1. 実行ファイルと SHA256SUMS を www.amihoshi.com から落とし、指紋が合うことを確かめる
# 2. /usr/local/bin/amihoshi に置き、利用者 amihoshi と /opt/amihoshi を作る
# 3. amihoshi.service を置く（登録はしない ——はじめの 1 回は手で動かして鍵を作るため）
#
# もう一度走らせると、実行ファイルだけを入れ替えます（鍵と台帳には触りません）。
set -eu

BASE_URL="https://www.amihoshi.com/sns/node"
BIN=/usr/local/bin/amihoshi
DATA=/opt/amihoshi
UNIT=/etc/systemd/system/amihoshi.service
UNIT_URL="https://raw.githubusercontent.com/daisu3/amihoshi-project/main/amihoshi.service"

die() { echo "install.sh: $*" >&2; exit 1; }

[ "$(id -u)" = 0 ] || die "root で走らせてください（sudo sh install.sh）"
[ "$(uname -s)" = Linux ] || die "Linux だけに対応しています"
case "$(uname -m)" in
  x86_64|amd64) FILE=amihoshi-linux-x86_64 ;;
  *) die "この機械（$(uname -m)）向けの実行ファイルはまだありません" ;;
esac
for c in curl sha256sum install useradd systemctl; do
  command -v "$c" >/dev/null 2>&1 || die "$c が見つかりません"
done

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT INT TERM

echo "落としています: $BASE_URL/$FILE"
curl -fsSL --proto '=https' --tlsv1.2 -o "$TMP/$FILE" "$BASE_URL/$FILE"
curl -fsSL --proto '=https' --tlsv1.2 -o "$TMP/SHA256SUMS" "$BASE_URL/SHA256SUMS"

# 一覧から、この 1 本の行だけを取り出して確かめる（行が無い・2 行あるときは止める）
grep -E "^[0-9a-f]{64}  $FILE\$" "$TMP/SHA256SUMS" > "$TMP/sum" || die "SHA256SUMS に $FILE の行がありません"
[ "$(wc -l < "$TMP/sum")" -eq 1 ] || die "SHA256SUMS に $FILE の行が 2 つ以上あります"
(cd "$TMP" && sha256sum -c sum >/dev/null 2>&1) || die "SHA-256 が合いません。何も置かずに止めます"
echo "SHA-256 が合いました: $(cut -c1-64 "$TMP/sum")"

# 置き換えは同じフォルダの中で mv する（動いている節の実行ファイルを途中で壊さない）
install -m 0755 -o root -g root "$TMP/$FILE" "$BIN.new"
mv -f "$BIN.new" "$BIN"

if ! id amihoshi >/dev/null 2>&1; then
  useradd --system --home-dir "$DATA" --shell /usr/sbin/nologin amihoshi
fi
install -d -m 0700 -o amihoshi -g amihoshi "$DATA"

if [ -f "$UNIT" ]; then
  echo "$UNIT は在るので、そのままにします"
else
  curl -fsSL --proto '=https' --tlsv1.2 -o "$TMP/amihoshi.service" "$UNIT_URL"
  install -m 0644 -o root -g root "$TMP/amihoshi.service" "$UNIT"
  systemctl daemon-reload
fi

if systemctl is-active --quiet amihoshi; then
  echo
  echo "実行ファイルを入れ替えました。新しい版で動かすには: sudo systemctl restart amihoshi"
elif [ -f "$DATA/user_data.json" ]; then
  echo
  echo "入れました。鍵は在るので、登録して動かせます: sudo systemctl enable --now amihoshi"
else
  cat <<MSG

入れました。次に、はじめの 1 回を手で動かして鍵を作ってください（合言葉は 20 文字以上）:

  sudo -u amihoshi sh -c 'cd $DATA && exec $BIN'

立ち上がったら Ctrl-C で止め、それから登録します:

  sudo systemctl enable --now amihoshi
MSG
fi
