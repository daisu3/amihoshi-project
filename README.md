# AMIHOSHI（網星）

分散型の SNS「AMIHOSHI」の**節（ノード）**を、ご自分の Linux の機械で動かすための配布物です。

> **公開β版です。** 問題がなければ、いまの台帳をそのまま本番として続けます。くわしくは[利用規約](https://www.amihoshi.com/sns/terms.html)の第 10 条をご覧ください。

> **amhs について。** 運営者は、円などのお金や他の暗号資産と引き換えに amhs を売ること・買うこと・交換すること、その仲立ちをすることをしません。利用者の amhs を預かることもしません。amhs を動かせるのは、鍵を持つ本人だけです（[利用規約](https://www.amihoshi.com/sns/terms.html)の第 6 条）。

> **配布の開始。** 台帳は 2026-12-25 09:00（日本時間・00:00 UTC）に高さ 0 から始まります。実行ファイルの配布はその後に始めます。それまでは `install.sh` は実行ファイルを見つけられず、何も置かずに止まります。

[English](#english)

## このリポジトリに在る物

| ファイル | 中身 |
|---|---|
| `install.sh` | 導入の台本。www.amihoshi.com から実行ファイルを落とし、SHA-256 を確かめて置きます |
| `amihoshi.service` | systemd で常駐させるための設定 |
| `EULA.md` | 実行ファイルの利用の許諾 |
| `third-party/` | 実行ファイルが使っている部品（OSS）の一覧と、その許諾の文 |

プログラムのソースコードは公開していません。AMIHOSHI の実行ファイルはオープンソースではありません。
実行ファイルは GitHub には置かず、`https://www.amihoshi.com/` から配ります。

## 動かせる機械

- Linux（x86_64）と systemd
- glibc 2.34 以上（例: Ubuntu 22.04 以降・Debian 12 以降・RHEL 9 系）
- 常に繋がっているインターネット回線

## 入れ方

```sh
curl -fsSLO https://raw.githubusercontent.com/daisu3/amihoshi-project/main/install.sh
less install.sh          # 中身を読んでから
sudo sh install.sh
```

台本は次のことをします。

1. 実行ファイルと指紋の一覧（`SHA256SUMS`）を www.amihoshi.com から落とし、SHA-256 が合うことを確かめます。合わなければ何も置かずに止まります。
2. 実行ファイルを `/usr/local/bin/amihoshi` に置き、節を動かすための利用者 `amihoshi` と、鍵と台帳を置くフォルダ `/opt/amihoshi` を作ります。
3. `amihoshi.service` を置きます。**この時点では登録（起動）しません。**

### はじめの 1 回は手で動かす

はじめての起動では、合言葉（20 文字以上）を訊かれます。**鍵は合言葉から作られます** ——合言葉を知っている人は誰でも同じ鍵を作れるので、推し量れない長い合言葉にして、人に知られないように控えてください。systemd には答える相手がいないので、先に手で 1 回動かして鍵を作ってください。

```sh
sudo -u amihoshi sh -c 'cd /opt/amihoshi && exec /usr/local/bin/amihoshi'
```

鍵は、いまいるフォルダに作られます。かならず `/opt/amihoshi` で、利用者 `amihoshi` として動かしてください（root で作った鍵は、systemd からは読めません）。立ち上がったら Ctrl-C で止め、ここではじめて登録します。

```sh
sudo systemctl enable --now amihoshi
systemctl status amihoshi
```

2 回目からは合言葉を訊きません。`/opt/amihoshi/user_data.json` は鍵そのものです（systemd が合言葉なしで読めるよう、包まずに置きます）。人に渡さず、写しを安全な所に取っておいてください。

## 輸出管理について（暗号の機能）

AMIHOSHI の実行ファイルは、通信と保管に暗号の機能を使っています。提供者として、次のことを確認します。

1. この実行ファイルは、使う人に対して何の制限もなく、無償で提供しています。
2. 使う人は、実行ファイルの暗号の機能を変更できません。
3. 導入と利用に、提供者や販売者の技術的な支援は要りません。
4. 1〜3 は、この頁（印刷したものを含む）で確かめられます。

国外へ持ち出すときや、国外の人へ渡すときは、その国の法令にも従ってください。

## 利用の許諾と部品の表示

- 実行ファイルの利用の許諾: [`EULA.md`](EULA.md)
- AMIHOSHI の利用規約: <https://www.amihoshi.com/sns/terms.html>
- 部品（OSS）の一覧と許諾の文: [`third-party/`](third-party/)（同じものを <https://www.amihoshi.com/sns/licenses.html> にも載せています）

## 問い合わせ

[利用規約](https://www.amihoshi.com/sns/terms.html)の第 15 条の連絡先へお願いします。このリポジトリの Issues では、技術的な支援はしていません。

---

<a id="english"></a>

# AMIHOSHI (English)

This repository distributes what you need to run an **AMIHOSHI node** on your own Linux machine. AMIHOSHI is a distributed social network.

> **Public beta.** If no serious problem is found, the current ledger continues as production. See Article 10 of the [Terms of Service](https://www.amihoshi.com/sns/terms.en.html).

> **About amhs.** The Operator does not sell, buy or exchange amhs for money such as yen or for other crypto-assets, and does not act as an intermediary for such deals. The Operator does not hold users' amhs in custody either. Only the person who holds the key can move amhs (Article 6 of the [Terms of Service](https://www.amihoshi.com/sns/terms.en.html)).

> **When distribution starts.** The ledger starts from height 0 at 2026-12-25 00:00 UTC (09:00 JST). The executable will be published after that. Until then `install.sh` cannot find the executable and stops without installing anything.

## What is here

| File | Contents |
|---|---|
| `install.sh` | Installer. Downloads the executable from www.amihoshi.com and checks its SHA-256 |
| `amihoshi.service` | systemd unit |
| `EULA.md` | End-user license agreement for the executable |
| `third-party/` | Open-source components used by the executable, and their license texts |

The source code is not published. The AMIHOSHI executable is not open source.
The executable is not hosted on GitHub; it is distributed from `https://www.amihoshi.com/`.

## Requirements

- Linux (x86_64) with systemd
- glibc 2.34 or later (for example Ubuntu 22.04+, Debian 12+, RHEL 9 family)
- An always-on Internet connection

## Install

```sh
curl -fsSLO https://raw.githubusercontent.com/daisu3/amihoshi-project/main/install.sh
less install.sh          # read it first
sudo sh install.sh
```

The script downloads the executable and `SHA256SUMS`, refuses to install anything if the SHA-256 does not match, installs it as `/usr/local/bin/amihoshi`, creates the `amihoshi` user and the data folder `/opt/amihoshi`, and installs `amihoshi.service` **without enabling it**.

On first start the node asks for a passphrase (20 characters or more). **The key is derived from the passphrase**: anyone who knows it can rebuild the same key, so choose a long passphrase that cannot be guessed and keep it private. Run it once by hand in `/opt/amihoshi` (the key is created in the current folder), stop it with Ctrl-C, then enable the service:

```sh
sudo -u amihoshi sh -c 'cd /opt/amihoshi && exec /usr/local/bin/amihoshi'
sudo systemctl enable --now amihoshi
```

`/opt/amihoshi/user_data.json` is your key (stored unwrapped so that systemd can read it without the passphrase). Do not share it, and keep a backup in a safe place.

## Export control (cryptography)

The AMIHOSHI executable uses cryptography for communication and storage. As the supplier, we confirm that:

1. The executable is provided free of charge to users without any restriction.
2. Users cannot change the cryptographic functionality of the executable.
3. No technical support from the supplier or a seller is required to install or use it.
4. Items 1–3 can be confirmed on this page (including a printed copy).

When you take the executable out of your country or give it to someone abroad, follow the laws of the countries concerned.

## License and notices

- EULA: [`EULA.md`](EULA.md)
- Terms of Service: <https://www.amihoshi.com/sns/terms.en.html>
- Third-party components: [`third-party/`](third-party/) (also at <https://www.amihoshi.com/sns/licenses.en.html>)

## Contact

See Article 15 of the [Terms of Service](https://www.amihoshi.com/sns/terms.en.html). Issues on this repository are not a support channel.
