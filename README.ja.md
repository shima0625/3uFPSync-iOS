<h1 align="center">3uFPSync-iOS</h1>

<p align="center">
  <img src="docs/icon.png" width="160" alt="3uFPSync-iOS">
</p>

[简体中文](README.md) | [English](README.en.md) | 日本語

端末上で動く、FairPlay 暗号化 IPA のインストーラです。[soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS) から派生し（さらに上流は [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync)）、このフォークでは **3u / aid / i4 の 3 経路**と、**インストールせずに匿名パッケージを生成・書き出す**機能を追加しています。

## この App でできること

- **無線配対**：iOS 27 では端末だけで自分自身と配対でき、配対コードは App と Dynamic Island に表示されます。PC で作ったリモート配対ファイルの取り込みにも対応します。
- **内蔵回環（ループバック）**：App 自身がループバックトンネルを持つので、LocalDevVPN や StikDebug などの外部回環 App を入れなくても本機サービスへ接続できます（外部回環を使い続けることもできます）。
- **端末の認証（3 経路：aid / 3uTools / i4）**：インストールや「再認証」を押すと、選んだ認証サービスで AirFair 同期を行い、FairPlay 認証をこの端末の keybag に書き込みます。これで端末が下で説明する暗号化パッケージを認識できるようになります。
  - **aid**（`aid.aidserv.cn`）：iTunesMetadata の DSID を持つ原本の暗号化 IPA を、SINF を再パッケージせずそのままインストールします。実機で動作確認済みです。
  - **3uTools**（`a2-s.3u.com`）：c1f2 口座のパッケージを認証します。
  - **i4**（`a2-s.i4.cn`）：a775 口座のパッケージを認証します。3uTools と同じ PackType プロトコルを、別エンドポイントで使います。
  - いちど認証に成功した端末では、同じ経路の暗号化 IPA を追加インストールするときオンライン認証を自動でスキップします。認証が失効していれば自動で再認証して再試行します。
- **LocalDevVPN をワンタップ導入**：処理済みの LocalDevVPN パッケージを同梱しています。**3uTools モードでは c1f2 版、i4 モードでは a775 版**を使います。端末にすでに LocalDevVPN があるときは重複インストールを避けてスキップします。
- **暗号化 IPA のインストール**：「インストール」画面で暗号化 IPA を選ぶと、経路に応じて処理してインストールします（下記「どの IPA を入れられるか」を参照）。複数選択・一括インストール・取り込み済み IPA の記憶に対応します。
- **匿名パッケージの生成（インストールしない）**：IPA を選んで「生成のみ（インストールしない）」を有効にすると、**配対なし・端末なしで**、選択中の認証サービスに合わせた匿名パッケージ（3uTools→c1f2 / i4→a775）をその場で生成し、「ファイル」アプリなどへ書き出せます。インストール前に成果物だけ取り出したいときに使います。aid は生成に対応しません（原本をそのまま入れる経路のため）。
- **他 App から IPA を開く**：システムの「このAppで開く／共有」のドキュメント種別（IPA の UTI は `com.apple.itunes.ipa`）に対応します。共有拡張や App Group は不要です。
- **トンネル状態の表示**：インストール画面の上部に、内蔵回環・外部回環を含めて現在のトンネルが使えるかを表示します。
- **多言語**：既定は端末言語に追従します。「設定 → 言語」で 简体中文 / 繁體中文 / English / 日本語 / 한국어 / Español / العربية を手動選択できます。未対応・不明な言語は英語にフォールバックします。

## どの IPA を入れられるか

### 入れられる

- **c1f2 / a775 パッケージ**（本アプリが扱う匿名口座のパッケージ）：3uTools（c1f2）または i4（a775）モードで扱えます。内蔵鍵で復号できるので、**c1f2 ⇄ a775 の相互変換**も可能です（例：c1f2 のパッケージを i4 向けに a775 へ作り直す）。
- **aid 原本の暗号化 IPA**（iTunesMetadata に DSID がある App Store 原本）：aid モードで、DSID を自動で読み取り、SINF を再パッケージせずそのままインストールします。
- **他口座の暗号化 IPA（自分の Apple ID で落とした原本など）**：3uTools / i4 モードで「設定 → 源凭証（ソース資格情報）」に元口座の 32 桁 16 進 FairPlay 資格情報を入れると、まず内蔵鍵（c1f2 / a775）で復号を試し、だめなら源凭証で `priv` を解き、ターゲット口座（c1f2 または a775）へ作り直します。
- 同梱の LocalDevVPN（c1f2 版・a775 版）。

> 注：上流 3uFPSync が公開・実機確認したのは LocalDevVPN の 1 サンプルのみで、汎用の再パッケージツールはありません。本アプリは同じ方法で自動処理を実装していますが、App ごとに SINF の版や拡張構成が異なり得るため、「あらゆるパッケージが必ず成功する」とは保証できません。非互換は検知してインストールを拒否します。

### 入れられない

- 源凭証を入れていない、他口座で暗号化された原本（内蔵鍵で解けず「この IPA の SINF は c1f2 資格情報で暗号化されていません」と表示）。
- すでに復号済みで `SC_Info/*.sinf` を持たない IPA。
- 端末に対して古すぎる／非互換な App（入っても起動しないことがあります）。

**なぜ？** 端末に書き込まれる鍵（keybag エントリ）は特定の口座（c1f2 / a775）に対応します。その口座で暗号化されたパッケージだけ、App がこの鍵に合う形へ作り直せます。別口座のパッケージは元鍵がないため作り直せません。

## 匿名性について（iTunesMetadata の除去）

同梱の c1f2 / a775 版 LocalDevVPN には `iTunesMetadata.plist` が含まれていません（購入者の DSID・Apple ID・氏名なし）。本アプリの生成・再パッケージでも、出力が同じ匿名性を持つように **`iTunesMetadata.plist` を除去**します。口座に紐づくのは `.sinf` だけで、`.supf` 系は口座非依存です。

## 経路とターゲット口座の対応

| 経路 | 認証サーバ | ターゲット口座（SINF selector） | 用途 |
|---|---|---|---|
| aid | `aid.aidserv.cn` | 変更なし（原本 DSID） | 原本をそのまま |
| 3uTools | `a2-s.3u.com` | c1f2（`user=e3cfae50 / key=00000002`） | c1f2 口座 |
| i4 | `a2-s.i4.cn` | a775（`user=a775eea7 / key=00000005`） | a775 口座 |

## 源凭証（ソース資格情報）の取り方

源凭証は **Apple ID レベルの FairPlay 口座資格情報**（16 バイト＝32 桁 16 進）です。端末の UDID でも、端末鍵でも、Apple ID のパスワードでもありません。**その IPA を落とした Apple ID と同じ口座**から取り出した 16 バイトの生の資格情報であれば、どの端末から取り出したものでも使えます。本アプリは 32 桁 16 進しか見ず、どの端末由来かは問いません。異なる Apple ID の資格情報では解けません。

取り出しには公開ツールを使います（いずれも自分の口座・自分の端末に対して行うこと）。

- **londek/ipadecrypt**（Go 製、各 OS のビルド済みバイナリあり）
  `ipadecrypt bootstrap` で、SSH 接続した脱獄端末から 16 バイトの口座資格情報を取り出し、`~/.ipadecrypt/credentials/*.bin` に保存します。この `.bin` を 16 進（32 桁）に直して「設定 → 源凭証」に貼り付けます。
- **EthanArbuckle/fairplay-decrypt**（`credential-retrieval`）
  脱獄端末上で口座資格情報（core4 keybag）を取り出すツールです。本フォークではこれを Wi‑Fi 経由の SSH で実機から取り出せるよう手を入れて使いました（詳細は下記「このチャットでの作業ログ」）。

源凭証は本機の Keychain にのみ保存され、サーバへは送信されません。**このリポジトリ・README・ビルドに、特定個人の Apple ID 資格情報や Apple ID・氏名は一切含めていません。方法だけを記載しています。**

## a775 口座鍵について（内蔵）

i4 経路が使う **a775 は特定個人ではなく共有の口座鍵**で、c1f2（公開値）と同種のものです。本フォークはこれをアプリに内蔵しています（`FPSync/IPA/SINF.swift` の `SINFProcessor.Target.a775`）。

- **抽出に使ったツール**：上記 `fairplay-decrypt` の `credential-retrieval` を Wi‑Fi SSH 対応に改造し、実機（脱獄端末）から a775 口座の資格情報を取り出しました。
- **検証**：取り出した 16 バイト鍵で、a775 で暗号化された既知サンプルの `priv`（AES‑128）が `clear`（先頭マジック `itun`）に復号できることを確認しました（鍵は `K_aes = credential XOR 0x30`、IV は `MD5(name_cstring + iviv)`）。

## 使い方

1. 3uFPSync-iOS を開き、「設定」で配対を済ませます（iOS 27 は無線配対が簡単）。
2. 「設定 → 認証サービス」で経路（aid / 3uTools / i4）を選びます。他口座の原本を扱うときは「設定 → 源凭証」に資格情報を入れます。
3. インストール画面で「内蔵回環」を入れます（外部回環 App を使っているならそのままでも可）。
4. LocalDevVPN を入れるなら「LocalDevVPN をインストール」。他の暗号化 IPA は「IPA ファイルを選択」→ 一覧で選択 →「IPA をインストール」。
5. インストールせず成果物だけ欲しいときは、IPA を選んで「生成のみ（インストールしない）」を有効にし、「生成して書き出す」で保存先を選びます（配対不要）。
6. 進捗は段階表示され、失敗時は原因を表示します。ログは「設定 → インストールログ」。

## 認証はずっと有効か

- いちど書き込まれた認証は、**通常の再起動・システム更新・App の再インストールでは消えません**。
- **端末の消去・工場出荷リセット・バックアップからの復元**でのみ消えます。消えたら「設定 → 端末認証 → 再認証」を押せば戻ります。

## 既知の制限

- インストールには**リモート配対記録**（無線配対、またはリモート配対ファイル）が必要です。従来の lockdown 配対では情報取得はできてもインストールはできません。
- **生成だけなら配対も端末も不要**です（ローカル処理）。ただし生成した a775 パッケージを実機へ入れるには、別途その端末が i4 認証に通っている必要があります（鍵の作り直しだけでは足りません）。
- 内蔵回環を初めて開くときはシステムの VPN 構成許可が必要です。
- 署名時には後述の entitlements が必須です。

## 署名の注意

CI がビルドするのは**未署名** IPA です。再署名時は次を注入してください。

- 主 App `FPSync.app`：`Support/FPSync.entitlements`
- 回環拡張 `PlugIns/FPSyncTunnel.appex`：`Support/FPSyncTunnel.entitlements`（主 App と同じ Team ID / プロファイル）

内蔵回環には `com.apple.developer.networking.networkextension`（packet-tunnel-provider）と `com.apple.developer.networking.vpn.api`（allow-vpn）が必要です。無いときは内蔵回環をオフにして外部回環を使ってください。

## ディレクトリ

- `FPSync/`：インストール処理と画面
- `FPSync/IPA/`：IPA 内の SINF 書き換えと ZIP 再構成（`SINFProcessor.Target` に c1f2 / a775 を定義）
- `Shared/`：プロトコルと共有モデル、`L10n.swift`（多言語、未対応言語は英語フォールバック）
- `FPSyncTunnel/`：内蔵回環拡張
- `FPSyncWidgets/`：無線配対 PIN の Dynamic Island 拡張
- `Tests/ProtocolTests/`・`Tests/IPATests/`：プロトコルと IPA 処理のテスト
- `Resources/`：同梱 `LocalDevVPN_1.3.0.c1f2.ipa` / `LocalDevVPN_1.3.0.a775.ipa`（出典は [`Resources/LocalDevVPN-SOURCE.md`](Resources/LocalDevVPN-SOURCE.md)）

## ビルド

GitHub Actions が Xcode 27 固定で、まずプロトコルテストと IPA テストを `swiftc` で走らせ、次に未署名 IPA をビルドして artifact に上げます（リリースは作りません）。Xcode プロジェクトは XcodeGen 2.49.1 が `project.yml` から生成します。

## このフォークで追加・変更した点

- **3 経路（aid / 3uTools / i4）の選択**と、経路 → ターゲット口座の対応付け（aid=原本 / 3uTools=c1f2 / i4=a775）。
- **i4 認証**を正しいエンドポイント `a2-s.i4.cn` で実装（旧実験の `auth3.i4.cn` は誤りだったため破棄）。3uTools と同じ PackType プロトコルを流用。
- **a775 口座鍵を内蔵**し、c1f2 ⇄ a775 の相互変換に対応。パッケージ種別の判定に a775 を追加。
- **匿名化**：再パッケージ・生成の出力から `iTunesMetadata.plist` を除去。
- **生成のみ（インストールしない）導線**：端末・配対なしでローカル生成し、書き出し。
- **a775 版 LocalDevVPN を同梱**し、i4 でのワンタップ導入に対応（出典は LiveContainer、[`Resources/LocalDevVPN-SOURCE.md`](Resources/LocalDevVPN-SOURCE.md)）。
- 多言語を ja/ko/es/ar まで拡充し、未対応言語は英語にフォールバック。

### このチャットでの発見・作業ログ（要点）

- **経路とサーバの生死**：3u（`a2-s.3u.com`）は現状不通、i4（`a2-s.i4.cn`）・aid（`aid.aidserv.cn`）は稼働。経路ごとにターゲット口座が決まる（3u↔c1f2 / i4↔a775 / aid↔原本 DSID）。サーバ認証はデバイス証明書＋DSID/UDID ベースで、静的なクライアント鍵は存在しない。
- **2 段階インストール**：端末の keybag へ口座を同期（サーバ認証）＋ IPA をその口座へ個性化、の両方が必要。a775 へローカル再パッケージしても、端末が i4 認証に通っていなければインストールは失敗する。
- **SINF の構造**：口座に紐づくのは `.sinf` のみ。`.supf` 系は口座非依存で c1f2 / a775 共通。`iviv` は内容依存で共通。再個性化は `.sinf` の selector / name と `priv`（AES‑128‑CBC、`K_aes = credential XOR 0x30`、IV = `MD5(name + iviv)`）だけを作り直し、work key などの clear は保持する。
- **a775 の抽出**：`fairplay-decrypt` の `credential-retrieval` を Wi‑Fi SSH 対応に改造して実機から取得し、オラクル（既知 `priv`/`clear` の突き合わせ）で検証。

## 使用ツール・参考

- 下層のデバイス通信：[jkcoxson/idevice](https://github.com/jkcoxson/idevice) の FFI（MIT）
- SINF 形式の参考：[EthanArbuckle/fairplay-decrypt](https://github.com/EthanArbuckle/fairplay-decrypt)、[vnc0/fairplay-scinfo](https://github.com/vnc0/fairplay-scinfo)
- 口座資格情報の抽出：[londek/ipadecrypt](https://github.com/londek/ipadecrypt)、EthanArbuckle/fairplay-decrypt（`credential-retrieval`）
- プロトコル研究と LocalDevVPN サンプル：[khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync)（MIT）
- 派生元：[soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)
- 内蔵 a775 版 LocalDevVPN の出典：[LiveContainer「Install LocalDevVPN」](https://livecontainer.github.io/docs/guides/install-localdevvpn)

## ライセンス

MIT。[LICENSE](LICENSE) を参照。
