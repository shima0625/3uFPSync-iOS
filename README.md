<h1 align="center">3uFPSync-iOS</h1>

<p align="center">
  <img src="docs/icon.png" width="160" alt="3uFPSync-iOS">
</p>

日本語 | [简体中文](README.zh-Hans.md) | [English](README.en.md)

> [!IMPORTANT]
> **このフォークはアーカイブしました。** 目的だった i4（a775）対応は本家 [soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS) に取り込まれ、本家は iOS 15/16 の従来ペアリングにも対応しました。今後は本家をお使いください。

> [!CAUTION]
> **このプロジェクトは、生成AIにコードの生成・修正を依頼する「バイブコーディング」で開発しています。コードと文書にはAIが生成した内容が含まれます。**

> 本フォークは上流（[soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)）に、**3u / aid / i4 の 3 経路**、**a775 口座の内蔵と c1f2⇄a775 変換**、**匿名化（iTunesMetadata の除去）**、**インストールせずに匿名パッケージを生成・書き出す機能**を加えたものです。i4（a775）版 LocalDevVPN も同梱します（出典 [LiveContainer](https://livecontainer.github.io/docs/guides/install-localdevvpn)）。

> この日本語版が原文です。ほかの言語版は日本語版を元に生成AIで翻訳したものです。

端末上で動く FairPlay 暗号化 IPA のインストーラです。上流の [soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS) から派生し、さらに上流は [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync) です。

## この App でできること

- **無線配対**：iOS 27 では端末だけで自分と配対でき、配対コードは App と Dynamic Island に出ます。PC で作ったリモート配対ファイルの取り込みにも対応します。
- **内蔵ループバック**：App 自身がループバックトンネルを持ちます。LocalDevVPN や StikDebug などの外部 App を入れなくても本機サービスへ接続できます。外部ループバックをそのまま使うこともできます。
- **端末の認証（aid / 3uTools / i4）**：インストールや「再認証」を押すと、選んだ認証サービスで AirFair 同期を行います。これで FairPlay 認証がこの端末の keybag に書き込まれます。既定は aid です。認証済みの端末では、同じ経路の暗号化 IPA を追加で入れるとき、オンライン認証を自動でスキップします。認証が失効していれば自動で再認証して再試行します。
- **LocalDevVPN をワンタップで導入**：処理済みの LocalDevVPN を同梱します。3uTools では c1f2 版、i4 では a775 版を使います。端末にすでにあるときはスキップします。
- **暗号化 IPA のインストール**：「インストール」画面で暗号化 IPA を選ぶと、経路に合わせて処理して入れます。複数選択・一括インストール・取り込み済み IPA の記憶に対応します。
- **匿名パッケージの生成（インストールなし）**：IPA を選んで「生成のみ」を有効にすると、配対や端末がなくても匿名パッケージを作れます。経路に合わせて（3uTools なら c1f2、i4 なら a775）その場で生成し、「ファイル」アプリなどへ書き出せます。aid は原本をそのまま入れる経路なので、生成には対応しません。
- **他の App から IPA を開く**：システムの「このAppで開く／共有」のドキュメント種別（IPA の UTI は `com.apple.itunes.ipa`）に対応します。共有拡張や App Group は要りません。
- **トンネル状態の表示**：インストール画面の上部に、内蔵・外部を含めて今トンネルが使えるかを出します。
- **多言語**：既定は端末の言語に従います。「設定 → 言語」で 简体中文 / 繁體中文 / English / 日本語 / 한국어 / Español / العربية を選べます。対応していない言語は英語になります。

## どの IPA を入れられるか

**入れられる**

- **3uTools で落とした暗号化 IPA**：パッケージに `SC_Info/*.sinf` があり、`priv` が c1f2 資格情報で解け、SINF が標準レイアウトと互換なものです。選べば自動で処理して入れます。
- **他口座で暗号化された App Store の原本**：「設定 → 源凭証（ソース資格情報）」に元口座の 32 桁 16 進 FairPlay 資格情報を入れます。App はまず c1f2 で解き、だめなら源凭証で `priv` を解いて、c1f2 または a775 へ作り直します。原本は未改変で、SINF が互換である必要があります。
- 同梱の LocalDevVPN（c1f2 版・a775 版）。

> 上流 3uFPSync が公開・実機確認したのは LocalDevVPN の 1 サンプルだけで、汎用の再パッケージツールはありません。本 App は同じ方法で自動処理を実装しています。App ごとに SINF の版や拡張構成が異なり得るため、すべてのパッケージが必ず成功するとは限りません。互換でないものは検知して、インストールを拒否します。

**入れられない**

- 源凭証を入れていない、他口座で暗号化された原本。内蔵鍵で解けず「この IPA の SINF は c1f2 資格情報で暗号化されていません」と出ます。
- すでに復号済みで `SC_Info/*.sinf` を持たない IPA。
- 端末に対して古すぎる、または非互換な App。入っても起動しないことがあります。

**なぜか。** 端末に書き込まれる鍵（keybag エントリ）は、特定の口座（c1f2 または a775）に対応します。その口座で暗号化されたパッケージだけ、この鍵に合う形へ作り直せます。別口座のパッケージは元鍵がないので作り直せません。

## 源凭証（ソース資格情報）について

- 源凭証は **Apple ID 単位の FairPlay 口座資格情報**（16 バイト＝32 桁 16 進）です。端末の UDID でも端末鍵でも、Apple ID のパスワードでもありません。
- その IPA を落とした Apple ID と同じ口座にログインした脱獄端末からなら、どの端末で取り出したものでも使えます。App は 32 桁 16 進しか見ません。
- 別の Apple ID の資格情報では解けず、「提供された源凭証では解けません（資格情報が違うか、対応する口座のパッケージではありません）」と出ます。
- 使えるのはツールが出力した生の 16 バイト（32 桁 16 進、または `credential.bin` を 16 進化したもの）だけです。端末に紐づく暗号化 blob や Apple ID パスワードは使えません。
- 源凭証は本機の Keychain にだけ保存し、サーバへは送りません。

**取り出し方（自分の口座・自分の端末に対して行う）**

- [londek/ipadecrypt](https://github.com/londek/ipadecrypt)（Go 製）：`ipadecrypt bootstrap` で、SSH 接続した脱獄端末から 16 バイトの口座資格情報を取り出します。結果は `~/.ipadecrypt/credentials/*.bin` に保存されます。この `.bin` を 16 進化して「設定 → 源凭証」に貼ります。
- [EthanArbuckle/fairplay-decrypt](https://github.com/EthanArbuckle/fairplay-decrypt)（`credential-retrieval`）：脱獄端末上で口座資格情報（core4 keybag）を取り出します。

## 匿名化（iTunesMetadata の除去）

同梱の c1f2 / a775 版 LocalDevVPN には `iTunesMetadata.plist` がありません（購入者の DSID・Apple ID・氏名を含みません）。本 App の生成と再パッケージでも、出力から `iTunesMetadata.plist` を除いて同じ匿名性を保ちます。口座に紐づくのは `.sinf` だけで、`.supf` 系は口座に依存しません。

## 使い方

1. 3uFPSync-iOS を開き、「設定」で配対します（iOS 27 は無線配対が簡単です）。
2. 「設定 → 認証サービス」で経路（aid / 3uTools / i4）を選びます。他口座の原本を扱うときは「設定 → 源凭証」に資格情報を入れます。
3. インストール画面で「内蔵ループバック」を入れます。外部ループバック App を使っているなら、そのままでもかまいません。
4. LocalDevVPN を入れるなら「LocalDevVPN をインストール」。別の暗号化 IPA は「IPA ファイルを選択」で選び、一覧で選んで「IPA をインストール」。複数は順に入ります。
5. インストールせず成果物だけ欲しいときは、IPA を選んで「生成のみ」を有効にし、「生成して書き出す」で保存先を選びます（配対は不要です）。
6. 進捗は段階ごとに出ます。失敗したときは原因を表示し、ログは「設定 → インストールログ」で見られます。

## 認証サービスについて

経路ごとに、同期するサーバと作り直すターゲット口座が決まります。

| 経路 | 認証サーバ | ターゲット口座（SINF selector） |
|---|---|---|
| aid | `aid.aidserv.cn` | 原本のまま（原本 DSID） |
| 3uTools | `a2-s.3u.com` | c1f2（`user=e3cfae50 key=00000002`） |
| i4 | `a2-s.i4.cn` | a775（`user=a775eea7 key=00000005`） |

- 既定は **aid**（`aid.aidserv.cn`）です。aid で認証すると、c1f2 の 3uTools 暗号化パッケージを入れられます。
- **3uTools の認証接続先（a1-s / a2-s.3u.com）は現在使えません。** 「3uTools（備用）」として残してあり、復旧したら切り替えられます。
- **i4** は `a2-s.i4.cn` を使い、3uTools と同じ PackType プロトコルを別エンドポイントで使います。a775 口座のパッケージを認証します。
- `aid DSID` は既定 0 で、aid サーバの既定アカウントを使う意味です。ふつうは変えません。
- 認証に成功すると、以後の c1f2 / a775 暗号化 IPA はオンライン認証をスキップします。新しい端末、消去・復元の後、手動の「再認証」のときだけ、通信が要ります。

## 認証はずっと有効か

- いちど書き込んだ認証は、**通常の再起動・システム更新・App の入れ直しでは消えません**。
- **端末の消去・工場出荷リセット・バックアップからの復元**でだけ消えます。消えたら「設定 → 端末認証 → 再認証」を押せば戻ります。
- 「設定 → 端末認証」で、今の認証状態と前回の認証時刻を見られます。

## 既知の制限

- インストールには**リモート配対記録**（無線配対、またはリモート配対ファイルの取り込み）が要ります。従来の lockdown 配対では、情報は読めてもインストールはできません。
- `priv` が **c1f2 資格情報**または**設定に入れた源凭証**で解け、SINF が互換な暗号化 IPA に対応します。3uTools の通常パッケージは前者です。App ごとに SINF の版や構造が違い得るため、個別には検証していません。源凭証のない原本、復号済みパッケージ、SINF が特殊で解けないパッケージは入りません。
- 生成だけなら配対や端末は要りません。ただし、生成した a775 パッケージを実機へ入れるには、その端末が i4 認証に通っている必要があります。鍵を作り直すだけでは足りません。
- 内蔵ループバックを初めて開くときは、システムの VPN 構成を許可します。
- 再署名のときは、後述の entitlements が要ります。
- インストール時に内蔵ループバック VPN が動いていると新版を入れられないので、先に止めてください。

## 署名の注意

CI がビルドするのは**未署名** IPA です。再署名のときは次を注入します。

- 主 App `FPSync.app`：`Support/FPSync.entitlements`
- ループバック拡張 `PlugIns/FPSyncTunnel.appex`：`Support/FPSyncTunnel.entitlements`（主 App と同じ Team ID / プロファイル）

内蔵ループバックには `com.apple.developer.networking.networkextension`（packet-tunnel-provider）と `com.apple.developer.networking.vpn.api`（allow-vpn）が要ります。無いときは内蔵ループバックをオフにし、外部ループバックを使います。他の App から IPA を開くのはシステムのドキュメント種別（`com.apple.itunes.ipa`）を使うので、App Group や共有拡張は要りません。

## 技術メモ

- **経路とターゲット口座**：3u は c1f2、i4 は a775、aid は原本の DSID に対応します。サーバ認証はデバイス証明書と DSID / UDID に基づき、静的なクライアント鍵はありません。
- **2 段階のインストール**：端末の keybag へ口座を同期（サーバ認証）することと、IPA をその口座へ個性化することの両方が要ります。a775 へローカルで作り直しても、端末が i4 認証に通っていなければインストールは失敗します。
- **SINF の構造**：口座に紐づくのは `.sinf` だけです。`.supf` 系は口座に依存せず、c1f2 / a775 で共通です。再個性化では selector / name と `priv` だけを作り直します（`priv` は AES-128-CBC、`K_aes = credential XOR 0x30`、IV = `MD5(name + iviv)`）。work key などの clear は保ちます。
- **a775 について**：a775 は特定個人ではなく共有の口座鍵で、c1f2（公開値）と同じ種類のものです。本フォークはこれを内蔵します（`FPSync/IPA/SINF.swift` の `SINFProcessor.Target.a775`）。取得は `fairplay-decrypt` の `credential-retrieval` を Wi‑Fi SSH 対応にして実機から行いました。既知サンプルの `priv` が `clear`（先頭マジック `itun`）へ復号できることで確かめています。

## ディレクトリ

- `FPSync/`：インストール処理と画面
- `FPSync/IPA/`：IPA 内の SINF 書き換えと ZIP 再構成（`SINFProcessor.Target` に c1f2 / a775 を定義）
- `Shared/`：プロトコルと共有モデル、`L10n.swift`（多言語、対応外は英語）
- `FPSyncTunnel/`：内蔵ループバック拡張
- `FPSyncWidgets/`：無線配対 PIN の Dynamic Island 拡張
- `Tests/ProtocolTests/`・`Tests/IPATests/`：プロトコルと IPA 処理のテスト
- `Resources/`：同梱の `LocalDevVPN_1.3.0.c1f2.ipa` / `LocalDevVPN_1.3.0.a775.ipa`（出典は [`Resources/LocalDevVPN-SOURCE.md`](Resources/LocalDevVPN-SOURCE.md)）

## ビルド

GitHub Actions が Xcode 27 固定で動きます。まずプロトコルテストと IPA テストを `swiftc` で走らせ、次に未署名 IPA をビルドして artifact に上げます。Xcode プロジェクトは XcodeGen 2.49.1 が `project.yml` から生成します。

## 謝辞・使用ツール

- 下層のデバイス通信：[jkcoxson/idevice](https://github.com/jkcoxson/idevice) の FFI（MIT）
- SINF 形式の参考：[EthanArbuckle/fairplay-decrypt](https://github.com/EthanArbuckle/fairplay-decrypt)、[vnc0/fairplay-scinfo](https://github.com/vnc0/fairplay-scinfo)
- 口座資格情報の取り出し：[londek/ipadecrypt](https://github.com/londek/ipadecrypt)、EthanArbuckle/fairplay-decrypt（`credential-retrieval`）
- プロトコル研究と LocalDevVPN サンプル：[khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync)（MIT）
- aid 認証プロトコル・aid-cli・サンプル IPA（`h1.0.25.ipa`、`tonbu11.1.0.ipa`、`ChatGPT 1.2023.21 1.ipa`）：[aidserv/aid](https://github.com/aidserv/aid)（Apache-2.0）
- 派生元：[soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)
- 内蔵 a775 版 LocalDevVPN の出典：[LiveContainer「Install LocalDevVPN」](https://livecontainer.github.io/docs/guides/install-localdevvpn)

## ライセンス

MIT。[LICENSE](LICENSE) を参照してください。

aid 認証プロトコルと関連ツールは [aidserv/aid](https://github.com/aidserv/aid)（Apache License 2.0）に由来します。内蔵の LocalDevVPN は [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync) に由来し、同リポジトリのライセンスに従います。
