# AMIHOSHI（網星）

分散型の SNS「AMIHOSHI」の**節（ノード）**を、ご自分の Linux の機械で動かすための配布物です。

## お知らせ（2026-12-22）: AMIHOSHI を 2026 年 12 月 25 日に始めます

AMIHOSHI（アミホシ）は、投稿・保存先・広告費の流れを、特定の会社のサーバではなく参加者の装置と分散台帳で支える SNS です。

**2026 年 12 月 25 日 09:00（日本時間・00:00 UTC）に、台帳を高さ 0 から始めます。** 公開β版です。

- **前もって掘った分や配った分（先掘り）はありません。** 運営者の節も、ほかの方と同じ規則で掘ります。ただし、実行ファイルを配るのは稼働の後なので、配り始めるまでの間に掘るのは運営者の節だけです。
- **いつより前には掘られていないかを、どなたでも確かめられるようにします。** 最初のブロック（高さ 0）に、稼働の直前（12 月 25 日の朝、日本時間 08:20 ごろ）に最新だったビットコインのブロックの高さとハッシュを書き込みます。そのブロックが見つかるより前に、この台帳のブロックを掘ることは、運営者を含めて誰にもできません。値は稼働の後に、ビットコインの側と照らし合わせて確かめられます。朝の準備が整わないときは 12 月 24 日のブロックを使い、そのことをお知らせします。
- **発行の決まり。** 1 本のブロックの報酬は、はじめ 10 amhs です。100 万本ごとに半分になり、下限は 0.01 amhs です。ブロックは約 1 秒に 1 本なので、はじめの段（100 万本）は約 11.6 日で終わります。はじめの数週間は発行が多く、その間は運営者の節が掘る割合が大きくなる見込みです。
- **これまでの試しの網は引き継ぎません。** amhs の残高、名前、置き場の枠、供託、口座の鍵は、新しい台帳へ移りません。アドレスは `amh1…` で始まる新しい形になります。
- **配布は稼働の後に始めます。** Linux の節の実行ファイルは、12-25 の稼働の後に https://www.amihoshi.com/ から配ります。導入の手順は下の「入れ方」にあります。それまで `install.sh` は実行ファイルを見つけられず、何も置かずに止まります。
- **Android アプリは新しいアプリとして配ります。** 前の試しのアプリとは別のアプリとして入ります。前のアプリの鍵や設定は使えないので、前のアプリは消してかまいません。
- **amhs について。** amhs は円などのお金ではありません。運営者は、円などのお金や他の暗号資産と引き換えに amhs を売ること・買うこと・交換すること、その仲立ちをすることをしません。利用者の amhs を預かることもしません。価値も保証しません。
- **公開β版について。** 問題がなければ、この台帳をそのまま本番として続けます。重大な不具合や法令上の必要があるときは、台帳を作り直すことがあります。そのときは、amhs の残高や台帳の上の登録を引き継げないことがあります。作り直すときは、できるかぎり前もって公開の頁とアプリで知らせます。

くわしくは利用規約（第 6 条・第 10 条）を読んでください: https://www.amihoshi.com/sns/terms.html

不具合や問い合わせは、利用規約の第 15 条の連絡先へお願いします。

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

## Announcement (2026-12-22): AMIHOSHI starts on December 25, 2026

AMIHOSHI is a social network in which posts, storage and advertising money flow through participants' devices and a distributed ledger, not through one company's servers.

**The ledger starts from height 0 at 00:00 UTC on December 25, 2026 (09:00 JST).** It starts as a public beta.

- **There is no pre-mined or pre-allocated amount.** The Operator's nodes mine under the same rules as everyone else. However, the executable is distributed only after launch, so until then only the Operator's nodes mine.
- **Anyone can check the earliest time at which mining could have begun.** The first block (height 0) will contain the height and hash of the Bitcoin block that was the latest shortly before launch (about 08:20 JST on December 25). Nobody, including the Operator, can mine a block of this ledger before that Bitcoin block was found. After launch, anyone can compare the value with the Bitcoin blockchain. If the morning preparation fails, a block from December 24 will be used instead, and this will be announced.
- **Issuance.** The block reward starts at 10 amhs. It halves every 1,000,000 blocks, with a floor of 0.01 amhs. Blocks come about once a second, so the first stage (1,000,000 blocks) ends in about 11.6 days. Issuance is high in the first weeks, and during that time the Operator's nodes are expected to mine a large share.
- **Nothing carries over from the earlier test network.** amhs balances, names, storage slots, stakes and account keys do not move to the new ledger. Addresses take a new form starting with `amh1…`.
- **Distribution starts after launch.** The Linux node executable will be published at https://www.amihoshi.com/ after the launch on December 25. Installation steps are below ("Install"). Until then `install.sh` cannot find the executable and stops without installing anything.
- **The Android app is distributed as a new app.** It installs separately from the earlier test app. Keys and settings from the earlier app cannot be used, so you may uninstall it.
- **About amhs.** amhs is not money such as yen. The Operator does not sell, buy or exchange amhs for money such as yen or for other crypto-assets, and does not act as an intermediary for such deals. The Operator does not hold users' amhs in custody, and does not guarantee its value.
- **About the public beta.** If no serious problem is found, this ledger continues as production. If a serious defect or a legal requirement makes it necessary, the ledger may be rebuilt. In that case, amhs balances and registrations on the ledger may not carry over. When the ledger is rebuilt, notice is given on the public page and in the app in advance as far as possible.

See the Terms of Service (Articles 6 and 10): https://www.amihoshi.com/sns/terms.en.html

For bug reports and questions, please use the contact in Article 15 of the Terms of Service.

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
