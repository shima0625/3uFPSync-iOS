<h1 align="center">3uFPSync-iOS</h1>

<p align="center">
  <img src="docs/icon.png" width="160" alt="3uFPSync-iOS">
</p>

[日本語](README.md) | 简体中文 | [English](README.en.md)

> [!IMPORTANT]
> **本分支已归档。** 其目标 i4（a775）支持已并入上游 [soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)，上游现已支持 iOS 15/16 的传统配对。今后请使用上游。

> [!CAUTION]
> **本项目通过「vibe coding」（让生成式 AI 生成和修改代码）开发，代码和文档包含 AI 生成的内容。**

> 本分支在上游（[soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)）基础上，增加了 **3u / aid / i4 三条授权通道**、**内置 a775 口座与 c1f2⇄a775 互转**、**匿名化（移除 iTunesMetadata）**，以及**不安装直接生成并导出匿名包**的功能，并内置了 i4（a775）版 LocalDevVPN（出典 [LiveContainer](https://livecontainer.github.io/docs/guides/install-localdevvpn)）。

> 日本語版为原文。本文及其他非日文版本均由日本語版经生成式 AI 翻译而来。

端末侧运行的 FairPlay 加密 IPA 安装器。派生自 [soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)，其上游为 [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync)。

## 这个 App 能做什么

- **无线配对**：iOS 27 上可以直接在手机里和自己配对，配对码会显示在 App 和灵动岛；也可以导入电脑生成的远程配对文件。
- **内置回环**：App 自带一个回环隧道，不装 LocalDevVPN、StikDebug 这些外部 App 也能连上本机服务；也可以继续用外部回环。
- **设备授权（aid / 3uTools / i4）**：点一下安装或「重新授权」，App 会用所选的授权服务完成 AirFair 同步，把 FairPlay 授权写进这台手机的 keybag。默认是 aid。设备授权过后，再安装同一通道的加密 IPA 会自动跳过在线授权；授权失效时会自动重新授权并重试。
- **一键安装 LocalDevVPN**：App 内置了处理好的 LocalDevVPN。3uTools 用 c1f2 版，i4 用 a775 版。手机上已有时会自动跳过。
- **安装加密 IPA**：在「安装」页选择加密 IPA，App 会按通道处理并安装。支持一次选多个、批量安装、记住已导入的 IPA。
- **生成匿名包（不安装）**：选中 IPA 并打开「仅生成」，无需配对或设备即可生成。按所选通道（3uTools 为 c1f2，i4 为 a775）当场生成，并导出到「文件」App 等。aid 直接安装原包，因此不支持生成。
- **从其它 App 打开 IPA**：使用系统「打开方式／分享」的文档类型（IPA 的 UTI 是 `com.apple.itunes.ipa`）。不需要分享扩展或 App Group。
- **隧道状态检测**：安装页顶部显示当前隧道是否可用，内置回环和外部回环都算在内。
- **多语言**：默认跟随系统语言。可在「设置 → 语言」手动选择 简体中文 / 繁體中文 / English / 日本語 / 한국어 / Español / العربية。不支持的语言回退到英语。

## 哪些 IPA 能装

**能装**

- **从 3uTools 下载的加密 IPA**：包里有 `SC_Info/*.sinf`，`priv` 能用 c1f2 凭证解开，且 SINF 与标准布局兼容。选中后 App 会自动处理并安装。
- **用其他账号凭证加密的 App Store 原包**：在「设置 → 源凭证」填入该账号的 32 位十六进制 FairPlay 凭证。App 会先尝试 c1f2，失败再用源凭证解开 `priv`，然后重包为 c1f2 或 a775。原包需未改动且 SINF 兼容。
- App 内置的 LocalDevVPN（c1f2 版与 a775 版）。

> 上游 3uFPSync 只发布并实测了 LocalDevVPN 这一个样本，没有通用重打包工具。本 App 用同样的方法实现了自动处理。不同 App 的 SINF 版本、扩展结构可能不同，因此不能保证所有包都一定成功。遇到不兼容会检测到并拒绝安装。

**不能装**

- 没有填入源凭证、用其他账号加密的原包。内置凭证解不开，会提示「该 IPA 的 SINF 不是 c1f2 凭证加密」。
- 已经解密、没有 `SC_Info/*.sinf` 的 IPA。
- 对这台手机太老或不兼容的 App，可能装得上但打不开。

**为什么？** 设备授权写进手机的钥匙（keybag 条目）对应某个口座（c1f2 或 a775）。只有用该口座加密的包，App 才能改成和这把钥匙匹配的格式。别的账号加密的包没有原始钥匙，改不了。

## 关于源凭证

- 源凭证是 **Apple ID 级别的 FairPlay 口座凭证**（16 字节 = 32 位十六进制），不是设备 UDID、设备密钥，也不是 Apple ID 密码。
- 只要是登录了**下载该 IPA 的同一个 Apple ID** 的越狱设备，无论从哪台设备导出都能用。App 只看这 32 位十六进制。
- 不同 Apple ID 的凭证解不开，会提示「提供的源凭证无法解密（凭证错误，或不是对应账号的包）」。
- 只能用工具导出的原始 16 字节（32 位十六进制，或 `credential.bin` 转十六进制）。设备绑定的加密 blob、Apple ID 密码都不行。
- 源凭证只保存在本机 Keychain，不上传服务器。

**取出方法（请对自己的账号、自己的设备进行）**

- [londek/ipadecrypt](https://github.com/londek/ipadecrypt)（Go 编写）：`ipadecrypt bootstrap` 通过 SSH 从越狱设备取出 16 字节口座凭证，保存到 `~/.ipadecrypt/credentials/*.bin`。把这个 `.bin` 转成十六进制，粘贴到「设置 → 源凭证」。
- [EthanArbuckle/fairplay-decrypt](https://github.com/EthanArbuckle/fairplay-decrypt)（`credential-retrieval`）：在越狱设备上取出口座凭证（core4 keybag）。

## 匿名化（移除 iTunesMetadata）

内置的 c1f2 / a775 版 LocalDevVPN 不含 `iTunesMetadata.plist`（没有购买者的 DSID、Apple ID、姓名）。App 的生成与重包也会从输出中移除 `iTunesMetadata.plist`，以保持同样的匿名性。只有 `.sinf` 与口座绑定，`.supf` 系不依赖口座。

## 怎么用

1. 打开 3uFPSync-iOS，在「设置」里完成配对（iOS 27 推荐无线配对）。
2. 在「设置 → 授权服务」选择通道（aid / 3uTools / i4）。要处理其他账号的原包时，在「设置 → 源凭证」填入凭证。
3. 在安装页打开「内置回环」。如果已经在用外部回环 App，直接用也可以。
4. 要装 LocalDevVPN 就点「安装 LocalDevVPN」；要装别的加密 IPA 就点「选择 IPA 文件」，在列表里选中后点「安装 IPA」。多个会依次安装。
5. 只想取出成品而不安装时，选中 IPA 打开「仅生成」，再点「生成并导出」选择保存位置（无需配对）。
6. 安装过程按阶段显示进度；失败时显示原因，日志在「设置 → 安装日志」。

## 关于授权服务

每条通道决定了同步的服务器和重包到的目标口座。

| 通道 | 授权服务器 | 目标口座（SINF selector） |
|---|---|---|
| aid | `aid.aidserv.cn` | 保持原样（原包 DSID） |
| 3uTools | `a2-s.3u.com` | c1f2（`user=e3cfae50 key=00000002`） |
| i4 | `a2-s.i4.cn` | a775（`user=a775eea7 key=00000005`） |

- 默认使用 **aid**（`aid.aidserv.cn`）。aid 授权后可以安装 c1f2 的 3uTools 加密包。
- **3uTools 授权接口（a1-s / a2-s.3u.com）目前不可用。** 作为「3uTools（备用）」保留，若以后恢复可切回。
- **i4** 使用 `a2-s.i4.cn`，与 3uTools 相同的 PackType 协议、不同的端点，授权 a775 口座的包。
- `aid DSID` 默认 0，表示使用 aid 服务端默认账号，一般不用改。
- 授权成功后，后续 c1f2 / a775 加密 IPA 会跳过在线授权；只有新设备、抹机／恢复、或手动「重新授权」时才需要联网。

## 授权会一直有效吗

- 授权写入后，**普通重启、系统更新、卸载重装 App 都不会丢**。
- 只有 **抹掉手机、恢复出厂、恢复备份** 会清掉；清掉后到「设置 → 设备授权 → 重新授权」点一下即可。
- 「设置 → 设备授权」里能看到当前授权状态和上次授权时间。

## 已知限制

- 安装需要**远程配对记录**（无线配对或导入远程配对文件）。传统 lockdown 配对只能读信息，不能完成安装。
- 支持 `priv` 能用 **c1f2 凭证**或**设置里填入的源凭证**解开、且 SINF 兼容的加密 IPA。3uTools 的常规包属于前者。不同 App 的 SINF 版本／结构可能不同，未逐个验证。没有对应源凭证的原包、已解密包、SINF 特殊或解不开的包不行。
- 仅生成时不需要配对或设备。但要把生成的 a775 包装进实机，仍需该设备已通过 i4 授权。只重包钥匙还不够。
- 内置回环第一次打开时，要在系统弹窗里允许 VPN 配置。
- 重新签名时需要下面说的 entitlements。
- 安装时如果内置回环 VPN 正在运行，请先关掉再装新版本。

## 签名注意

CI 构建的是**未签名** IPA。重新签名时必须注入：

- 主 App `FPSync.app`：`Support/FPSync.entitlements`
- 回环扩展 `PlugIns/FPSyncTunnel.appex`：`Support/FPSyncTunnel.entitlements`（与主 App 同一 Team ID / 描述文件）

内置回环需要 `com.apple.developer.networking.networkextension`（packet-tunnel-provider）和 `com.apple.developer.networking.vpn.api`（allow-vpn）。没有时关掉内置回环、改用外部回环。从其它 App 打开 IPA 走系统文档类型（`com.apple.itunes.ipa`），不需要 App Group 或分享扩展。

## 技术备忘

- **通道与目标口座**：3u 对应 c1f2，i4 对应 a775，aid 对应原包 DSID。服务器授权基于设备证书与 DSID / UDID，没有静态客户端密钥。
- **两段式安装**：既要把口座同步进设备 keybag（服务器授权），又要把 IPA 个性化到该口座，两者缺一不可。即使在本地重包成 a775，设备没通过 i4 授权也会安装失败。
- **SINF 结构**：只有 `.sinf` 与口座绑定。`.supf` 系不依赖口座，c1f2 / a775 通用。重新个性化只重建 selector / name 与 `priv`（`priv` 为 AES-128-CBC，`K_aes = credential XOR 0x30`，IV = `MD5(name + iviv)`），work key 等 clear 保持不变。
- **关于 a775**：a775 是共享的口座钥匙，不是某个人的，与 c1f2（公开值）同类。本分支将其内置（`FPSync/IPA/SINF.swift` 的 `SINFProcessor.Target.a775`）。它是把 `fairplay-decrypt` 的 `credential-retrieval` 改为经 Wi‑Fi SSH 从实机取出得到的，并通过将已知样本的 `priv` 解密为 `clear`（开头魔数 `itun`）来确认。

## 目录

- `FPSync/`：安装流程与界面
- `FPSync/IPA/`：IPA 里的 SINF 改写与 ZIP 重写（`SINFProcessor.Target` 定义了 c1f2 / a775）
- `Shared/`：协议与共享模型、`L10n.swift`（多语言，不支持的语言回退到英语）
- `FPSyncTunnel/`：内置回环扩展
- `FPSyncWidgets/`：无线配对 PIN 的灵动岛扩展
- `Tests/ProtocolTests/`、`Tests/IPATests/`：协议与 IPA 处理的测试
- `Resources/`：内置 `LocalDevVPN_1.3.0.c1f2.ipa` / `LocalDevVPN_1.3.0.a775.ipa`（出典见 [`Resources/LocalDevVPN-SOURCE.md`](Resources/LocalDevVPN-SOURCE.md)）

## 构建

GitHub Actions 固定使用 Xcode 27，先用 `swiftc` 跑协议测试和 IPA 测试，再构建未签名 IPA 并上传 artifact。Xcode 工程由 XcodeGen 2.49.1 从 `project.yml` 生成。

## 致谢与使用工具

- 底层设备通信：[jkcoxson/idevice](https://github.com/jkcoxson/idevice) 的 FFI（MIT）
- SINF 格式参考：[EthanArbuckle/fairplay-decrypt](https://github.com/EthanArbuckle/fairplay-decrypt)、[vnc0/fairplay-scinfo](https://github.com/vnc0/fairplay-scinfo)
- 口座凭证取出：[londek/ipadecrypt](https://github.com/londek/ipadecrypt)、EthanArbuckle/fairplay-decrypt（`credential-retrieval`）
- 协议研究与 LocalDevVPN 样本：[khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync)（MIT）
- aid 授权协议、aid-cli 与示例 IPA（`h1.0.25.ipa`、`tonbu11.1.0.ipa`、`ChatGPT 1.2023.21 1.ipa`）：[aidserv/aid](https://github.com/aidserv/aid)（Apache-2.0）
- 派生元：[soci-art/3uFPSync-iOS](https://github.com/soci-art/3uFPSync-iOS)
- 内置 a775 版 LocalDevVPN 出典：[LiveContainer「Install LocalDevVPN」](https://livecontainer.github.io/docs/guides/install-localdevvpn)

## 许可

MIT。见 [LICENSE](LICENSE)。

aid 授权协议及其工具来自 [aidserv/aid](https://github.com/aidserv/aid)，遵循 Apache License 2.0。内置的 LocalDevVPN 来自 [khanhduytran0/3uFPSync](https://github.com/khanhduytran0/3uFPSync)，遵循该仓库的许可。
