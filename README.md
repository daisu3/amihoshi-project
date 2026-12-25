# AMIHOSHI（網星）

分散型の SNS「AMIHOSHI」の**節（ノード）**を、ご自分の Linux の機械で動かすための配布物です。

## お知らせ（2026-12-25）: AMIHOSHI を始めました

**2026 年 12 月 25 日 09:00（日本時間・00:00 UTC）に、台帳を高さ 0 から始めました。** 公開β版です。

- **最初のブロックに書き込んだ値。** 高さ 0 のブロックには、ビットコインの高さ 981482 のブロックのハッシュ `00000000000000000000c7fba21381babea6d49223cf0fd8ff534c0aeb9abf6f` を書き込んであります。ビットコインの側と照らし合わせて確かめられます。
- **節の実行ファイルの配布を始めました。** 導入の手順は下の「入れ方」にあります。
- **Android アプリの配布を始めました。** https://www.amihoshi.com/sns/app/amihoshi.html

下の 12 月 23 日のお知らせは、始める前の案内として残してあります。

## お知らせ（2026-12-23）: AMIHOSHI を 2026 年 12 月 25 日に始めます

AMIHOSHI（アミホシ）は、投稿・保存先・広告費の流れを、特定のサーバではなく参加者の装置と分散台帳で支える SNS です。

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
| `amihoshi.service` | systemd で常駐させるための設定（節は、はじめから採掘をします。下の「採掘は、はじめから動きます」を読んでください） |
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

### 採掘は、はじめから動きます

節は、動かすと**採掘（ブロックを掘る計算）を始めます**。設定を何も足さなくても始めます。節を動かす前に、次のことを知っておいてください。

- 掘る計算（当たりを探す繰り返し）は 1 本のスレッドで回ります。この計算が使う CPU は、多くて 1 コアぶんです。ブロックの組み立て・検証・通信など、節のほかの仕事のぶんは別にかかります。実際にどのくらい使うかは、まだ測っていません。稼働の後に測って、ここに書き足します。電気代と機械の消耗は、節を動かす方のご負担になります。
- 掘り当てたブロックの報酬（amhs）のうち、掘った節の取り分（少なくとも 4 分の 3 と、そのブロックの手数料）は、その節の口座に入ります。残りは、そのブロックに票が載った検証者へ配る分です（票の載らないブロックでは、その分はだれも受け取りません）。
- 掘りやすさは、供託（自分の amhs を、期限を決めて台帳の上に留めておくこと）の量で大きく変わる決まりです。新しく作った鍵の口座には、amhs も供託もありません。供託のある節が掘っている間は、供託の無い節は**ほとんど掘り当てられません**（その間も CPU は使い続けます）。運営者の節にも、同じ決まりが当てはまります。
- amhs は円などのお金ではありません。運営者は価値を保証しません（[利用規約](https://www.amihoshi.com/sns/terms.html)の第 6 条）。公開β版のあいだは台帳を作り直すことがあり、そのときは掘った amhs を引き継げないことがあります（第 10 条）。
- 採掘を止めても、節は台帳の検証・中継・配布を続けます。

**採掘の止め方**（いつでもできます。`install.sh` を走らせた後、登録する前に置いておけば、systemd から動かす節は 1 度も掘りません）:

```sh
sudo mkdir -p /etc/systemd/system/amihoshi.service.d
printf '[Service]\nEnvironment=AMIHOSHI_MINING=0\n' | sudo tee /etc/systemd/system/amihoshi.service.d/mining.conf
sudo systemctl daemon-reload
sudo systemctl try-restart amihoshi
```

最後の命令は、節が systemd から動いているときだけ、節を起こし直します（動いていなければ何もしません）。止める合図は `AMIHOSHI_MINING=0` だけです（`off` や `false` と書いても止まりません。空白や引用符も足さず、上の形のまま置いてください）。

**確かめ方**:

```sh
systemctl show -p Environment --value amihoshi
```

`AMIHOSHI_MINING=0` と出れば、設定は読み込まれています。出ないときは、ファイルの置き場所と名前（`.conf` で終わること）と中身（`[Service]` と `Environment=AMIHOSHI_MINING=0` の 2 行）を見直して、`daemon-reload` からやり直してください。動いている節に効くのは、起こし直した後です。

**もう一度掘らせるには**、置いたファイルを消して、設定を読み直させます。

```sh
sudo rm /etc/systemd/system/amihoshi.service.d/mining.conf
sudo systemctl daemon-reload
sudo systemctl try-restart amihoshi
```

`mining.conf` の設定が効くのは、systemd から動かすときだけです。下の「はじめの 1 回は手で動かす」は手で動かすので、そのままでは掘ります。その 1 回も掘らせたくないときは、そこに在る命令の代わりに、次の命令を使ってください（`sudo` の前に `AMIHOSHI_MINING=0` を書く形では、節に届かないことがあります。この形のまま使ってください）。

```sh
sudo -u amihoshi sh -c 'cd /opt/amihoshi && exec env AMIHOSHI_MINING=0 /usr/local/bin/amihoshi'
```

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

## Announcement (2026-12-25): AMIHOSHI has started

**The ledger started from height 0 at 00:00 UTC on December 25, 2026 (09:00 JST).** It is a public beta.

- **The value written into the first block.** The block at height 0 contains the hash of the Bitcoin block at height 981482: `00000000000000000000c7fba21381babea6d49223cf0fd8ff534c0aeb9abf6f`. Anyone can compare it with the Bitcoin blockchain.
- **The node executable is now distributed.** Installation steps are below ("Install").
- **The Android app is now distributed.** https://www.amihoshi.com/sns/app/amihoshi.html

The announcement of December 23 below is kept as the notice given before the start.

## Announcement (2026-12-23): AMIHOSHI starts on December 25, 2026

AMIHOSHI is a social network in which posts, storage and advertising money flow through participants' devices and a distributed ledger, not through any particular server.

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
| `amihoshi.service` | systemd unit (the node mines by default; see "Mining is on by default" below) |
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

### Mining is on by default

When the node runs, it **starts mining** (the computation that searches for blocks). It does so without any extra setting. Please know the following before you start the node:

- The mining search itself runs on a single thread, so the search uses at most one CPU core. Assembling blocks, verification, networking and the node's other work come on top of that. Actual usage has not been measured yet; figures will be added here after launch. Electricity and wear on the machine are borne by whoever runs the node.
- Of the reward (amhs) for a block your node mines, the miner's share (at least three quarters, plus that block's fees) goes to that node's account. The rest is set aside for validators whose votes the block includes (if a block includes no votes, nobody receives that part).
- Under the rules, how easily a node finds blocks depends heavily on its stake (amhs that an account locks on the ledger for a period it chooses). A newly created account has no amhs and no stake. While staked nodes are mining, a node with no stake finds **almost no blocks**, and it keeps using CPU all the while. The Operator's nodes are subject to the same rules.
- amhs is not money such as yen, and the Operator does not guarantee its value (Article 6 of the [Terms of Service](https://www.amihoshi.com/sns/terms.en.html)). During the public beta the ledger may be rebuilt, and mined amhs may not carry over (Article 10).
- With mining off, the node still verifies, relays and serves the ledger.

**To turn mining off** (at any time; if you do this after running `install.sh` and before enabling the service, the node run by systemd never mines):

```sh
sudo mkdir -p /etc/systemd/system/amihoshi.service.d
printf '[Service]\nEnvironment=AMIHOSHI_MINING=0\n' | sudo tee /etc/systemd/system/amihoshi.service.d/mining.conf
sudo systemctl daemon-reload
sudo systemctl try-restart amihoshi
```

The last command restarts the node only if systemd is already running it (otherwise it does nothing). Only `AMIHOSHI_MINING=0` turns mining off (values such as `off` or `false` do not; add no spaces or quotes, and use the lines exactly as shown).

**To check**:

```sh
systemctl show -p Environment --value amihoshi
```

If it prints `AMIHOSHI_MINING=0`, the setting is loaded. If it does not, check the file's location and name (it must end in `.conf`) and its contents (the two lines `[Service]` and `Environment=AMIHOSHI_MINING=0`), then repeat from `daemon-reload`. A running node picks the setting up only after it is restarted.

**To turn mining back on**, remove that file and reload:

```sh
sudo rm /etc/systemd/system/amihoshi.service.d/mining.conf
sudo systemctl daemon-reload
sudo systemctl try-restart amihoshi
```

The `mining.conf` setting applies only when systemd runs the node. The first run (next section, "Run it once by hand") is by hand, so it mines unless you start it with this command instead of the one shown there (writing `AMIHOSHI_MINING=0` in front of `sudo` may not reach the node; use this form as it is):

```sh
sudo -u amihoshi sh -c 'cd /opt/amihoshi && exec env AMIHOSHI_MINING=0 /usr/local/bin/amihoshi'
```

### Run it once by hand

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
