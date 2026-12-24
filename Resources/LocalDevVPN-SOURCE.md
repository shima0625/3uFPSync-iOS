# 内置 LocalDevVPN IPA の出典 / Provenance of bundled LocalDevVPN IPAs

このフォルダには、LocalDevVPN（`com.jkcoxson.LocalDevVPN`）の FairPlay 暗号化 IPA を、
授权服务（経路）ごとに事前個性化した形で同梱している。LocalDevVPN 本体の著作権は原作者に帰属する。

| ファイル | ターゲット口座 (SINF selector) | 用途 | 出典 |
|---|---|---|---|
| `LocalDevVPN_1.3.0.c1f2.ipa` | c1f2 (`user=e3cfae50 / key=00000002`) | 3uTools 経路 | 上流 soci-art/3uFPSync-iOS に同梱の c1f2 包 |
| `LocalDevVPN_1.3.0.a775.ipa` | a775 (`user=a775eea7 / key=00000005`) | i4 経路 | **LiveContainer の「Install LocalDevVPN」ガイドで配布されている i4(爱思助手) 版 LocalDevVPN IPA**（<https://livecontainer.github.io/docs/guides/install-localdevvpn>）。爱思助手(i4Tools) が a775 共有口座向けに再個性化したものを、出典明記のうえ取り込んだ。 |

いずれも `iTunesMetadata.plist` を含まない匿名パッケージ（購入者 DSID / Apple ID / 氏名なし）。
`.supf` は口座非依存で c1f2/a775 共通、差分は `.sinf` のみ。

---

The bundled LocalDevVPN IPAs are FairPlay-encrypted, pre-personalized per authorization route.
The a775 build is the i4 (i4Tools) LocalDevVPN IPA distributed via LiveContainer's
"Install LocalDevVPN" guide (https://livecontainer.github.io/docs/guides/install-localdevvpn),
included here with attribution. LocalDevVPN itself is the property of its original author.
