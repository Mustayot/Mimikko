# Offline feasibility

This historical study asks what the patched client could do **if the original services were unavailable**. No network probe or new device run established service availability (§9). Local storage and bundled animations make some offline paths plausible [inferred]; a constant label or an empty response does not restore progression.

For current work use the [feature inventory](recovery-status.md) and [independent core test](../development/build-and-test.md#product-runtime-evidence). The options in §6 were evaluated against a frozen client, not selected for the maintained application. Do not modify the baseline or contact original services.

Pass date: 2026-12-12. Evidence tags refer to the recorded study.

## 1. Original service dependencies

The desktop app talks to a REST backend over Retrofit/OkHttp. Its host constants live
in one obfuscated class, `archived/decoded/smali_classes3/def/ath.smali`
(`.source "Keys.java"`):

| Field | Line | Value (verbatim) |
|---|---|---|
| `bIV` | 15 | `https://api3.mimikko.cn` |
| `bIW` | 17 | `https://api1.mimikko.cn/` |
| `bIX` | 19 | `http://api1.dev.mimikko.cn/` |
| `bIY` | 21 | `http://test.api1.mimikko.cn/` |
| `bIZ` | 23 | `http://rap2api.taobao.org/app/mock/18391/` |
| `bJa` | 25 | `http://p-c1.int.mimikko.cn/api/v1/` |
| `bJb` | 27 | `https://www.mimikko.cn` |
| `bJg` | 37 | `http://dev.static001.mimikko.cn` |
| `bJh` | 39 | `https://www.mimikko.cn/client/web_store` |
| `bJk` | 45 | `http://dev.bms2.mimikko.cn/shop_v2/` |
| `bJo` | 53 | `https://www.mimikko.cn/client/web_store/steam/` |
| `bIT` | 11 | `false` — the environment switch (`false` = production) |

`[verified]`. `bJi` / `bJj` / `bJl`…`bJn` are derived in the static initialiser from
`bIT` `[verified]` (`ath.smali:73`–`:110`). The Retrofit base URL is set separately
in `archived/decoded/smali/com/mimikko/common/network/a.smali` at `:335` (test host)
and `:340` (production host) `[verified]`.

Host constants identify dependencies. They do not supply the missing data or authorize a connection.

## 2. Candidate local paths in the archived build

Grades apply to the listed assets or patch observations. Runtime conclusions are inferred unless a prior observation is identified.

| Capability | Status | Basis |
|---|---|---|
| Desktop shell: home screen, app drawer, icon layout, wallpaper, widgets, app hiding, eye-shield, notes, album, gallery, camera filter, schedule/alarm, custom skin | local path — no server dependency in the launch path | `[inferred]` from the manifest's activity set and the prior on-device walkthrough `[reported]` |
| Live2D assistant rendering, idle/talk/sleep animations, tap reactions | local assets — the model, motions and physics are inside the APK | `[verified]` for the assets (§3), `[reported]` for runtime behaviour |
| Outfit list and outfit switching | patch-dependent: `needDownload()` is forced constant and 8 outfits are injected from a hard-coded JSON | `[verified]` |
| Avatar and display-name editing | patch-dependent: persisted to `SharedPreferences` keys `key_local_id` / `key_local_avatar` instead of the database or the server | `[verified]` |
| VIP level display | patch-dependent: a synthesised VIP record is returned | `[verified]` |
| Level label on the assistant page | patch-dependent: the view is forced to `Lv 100 ★ 满级` (`Lv 100 ★ max level`) | `[verified]` |
| Settings screens, about, help lists | local | `[inferred]` |
| `INTERNET` permission present | declared in v19; connectivity not measured | `[verified]` |

The important structural point: **most of the "offline" behaviour that exists today is
not an offline design, it is a set of hard-coded constants.** That works until a screen
needs *plausible data* rather than a boolean, which is exactly where the assistant page
fails.

## 3. Failure model without services

| Capability | Why it fails | Grade |
|---|---|---|
| Assistant page level row (voice tier) | depends on `RewardInfo.levelInfo`; the in-box fallback `RewardInfo` is empty, so the level table has no entry | `[verified]` |
| Assistant page nickname row | depends on `RewardInfo.nickNames`; same empty fallback | `[verified]` |
| Assistant page exchange button | depends on an exchange HTTP round-trip; the observer's failure path only writes a debug log | `[verified]` |
| Voice-package verification ("files incomplete") | without verification responses the client may report a false negative although the in-box package is complete | `[verified]` for endpoints and package contents, `[reported]` for decryption |
| Store, wallpaper gallery, announcements, news, bangumi, daily share | each loads a remote H5 page or a remote JSON list from `www.mimikko.cn` / `static.mimikko.cn`; there is no local copy in `assets/` | `[verified]` |
| Sign-in / check-in, missions, lottery, VIP shop, commodity purchase | two independent dependencies: server data plus Ping++ payment | `[verified]` for endpoints, `[reported]` for the payment path |
| Login, registration, OAuth bind, SMS verification | not needed in practice — the login predicate is patched to a constant — but this does not provide account functionality | `[verified]` |
| Online outfit store / skin download | server catalogue plus OSS download | `[reported]` |
| Weather, map location | third-party services, not Mimikko's; may still work once `INTERNET` is present | `[unverified]` — never observed |

## 4. The endpoints that would have to answer

A conservative re-scan of the smali trees for Retrofit HTTP-method annotations returns
120 occurrences, 110 unique paths, of which **102 are `client/*`**; the remaining few
are `/apiclient/suggestion/…`, `apiclient/skin/info` and
`booklet/daily_buzz/articles/latest` `[verified]`.

The previously reported figures ("195 annotation values, 109 real paths, 102
`client/*`") are `[reported]` and land within one entry of this measurement; the
discrepancy is not worth resolving, because the persisted list they refer to does not
exist: `<local>/historical/research/network/legacy/retrofit_endpoints.txt` is a **0-byte file**
`[verified]`, even though a planning document lists "the Retrofit endpoint list" as an
existing deliverable. Any consumed list has to be regenerated from the smali.

The minimum set to bring the assistant page back:

```
client/love/GetUserServantInstance
client/Servant/languages
client/Servant/VerifyFileByLevel
client/Servant/VerifyFileByNickname
client/Exchange/GetExchangeItems
client/Exchange/Exchange
client/user/GetUserOwnInformation
client/user/GetUserIsVipByUserId
```

`[reported]` that this is the minimum set; the endpoint names themselves are `[verified]`
present in the smali (see the enumerated list in
`docs/research/platform-compatibility-and-security.md` §3 for the exchange and
servant paths).

## 5. Field-level contract constraints

The response beans are **not obfuscated** — class names, field names and the
serialisation annotations survive, which makes them usable as a contract. There are
22 `.java` files under `<local>/decompiled/com/mimikko/servant/beans/` `[verified]`.

The critical one is `<local>/decompiled/com/mimikko/servant/beans/RewardInfo.java`.
Its serialisation annotation is `def.zt`, which is Gson's `SerializedName`
(`<local>/decompiled/def/zt.java`, `@Retention(RUNTIME)`, `String value()`) `[verified]`.

```java
@zt("Energy")           private int  energy;
@zt("Level")            private int  level;
@zt("AssistLevels")     private List<Level>    levelInfo;
@zt("Favorability")     private int  love;
@zt("MaxEnergy")        private int  maxEnergy;
@zt("MaxFavorability")  private int  maxLove;
@zt("NicekNames")       private List<NickName> nickNames;

public static class Level {
    @zt("description")  public String description;
    @zt("value")        public int    level;
}

public static class NickName {
    @zt("nickNameId")   public String id;
    @zt("language")     public String language;
    @zt("nicekName")    public String name;
}
```

`[verified]`, read from the file quoted above.

Three consequences that are easy to get wrong:

1. **`NicekNames` and `nicekName` are the shipped spellings.** Both are misspellings of
   "Nickname" and both are load-bearing. A "correctly" spelled JSON body deserialises
   to `null` fields with no exception, and the UI then behaves exactly as it does today
   (nothing happens). `[verified]`
2. The Java getter for the favourability ceiling is `getMaxlove()` (lower-case `l`),
   not `getMaxLove()`; the field is `maxLove`. Code that patches against the accessor
   name must match the shipped spelling. `[verified]`
3. `NickName` has a two-argument constructor `(name, language)`; `id` is set
   separately. A stub that builds `NickName` objects must use that constructor
   signature `[verified]`.

Exact spelling matters when reading a historical payload. New local state has no obligation to imitate a wire format it does not consume.

## 6. Earlier alternatives for the legacy client

The earlier recommendation assumed patching the shipped client. The following alternatives explain the structural findings, not the product architecture.

### 6.1 Option A — data-layer stub

The presenter constructs an empty `RewardInfo` and passes it to `b(...)` on the offline path
(`archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali:4717-4721`) [reported].
That sink serves several rows, but `axU()` (exchange) has a separate dependency.
Populating a view model alone would not implement an exchange.

### 6.2 Option B: shared client adapter

The study identified `com/mimikko/common/network/a.smali` as a shared subscription helper. A new adapter would introduce class-loading, visibility and integration questions. The later [hybrid experiment](source-recovery-pipeline.md) §4 tested packaging, not runtime loading.

### 6.3 Option C: in-process service

An in-process service would add lifecycle, startup and transport concerns. It is distinct from a separately operated backend. Neither was tested.

### 6.4 What survives the comparison

The [product requirement](../product/vision.md#feature-coverage-and-independence) is independent behavior. Local state can support a working level or nickname selection without copying the old service. Test the visible result and its persistence, including failure and repeated actions, rather than the presence of a response.

## 7. H5 pages that have no local copy

Several screens depend on remote H5 content — there is no
shared H5 base:

| Entry point | File | URL constant |
|---|---|---|
| Store / shop | `smali/com/mimikko/mimikkoui/feature_store/ui/WebShopActivity.smali:143` | `http://www.mimikko.cn/client/web_store/shop_v3/` |
| Announcements / check-in board | `smali/com/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity.smali:27` and `:1882` | `https://static.mimikko.cn/billboards/billboards.html` |
| Wallpaper list | `smali_classes2/com/mimikko/wallpaper/activity/WallpaperListActivity.smali:189` | `https://www.mimikko.cn/wallpaper/list?cid=` |
| Daily share / buzz | `smali_classes2/com/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity.smali:22`, `:28` | `https://www.mimikko.cn/client/web_store/buzz`, `…/buzz/article#` |
| Sign-in rules | `smali/com/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView.smali:7`, `:127` | `https://www.mimikko.cn/client/sign/` |
| About / notice / default-desktop guide | `smali_classes2/com/mimikko/mimikkoui/launcher_core_service/LauncherDefine.smali:7`, `:15`, `:23` | `https://www.mimikko.cn/client/about/`, `…/notice/`, `…/set_default_guide/` |

`[verified]` for every line above.

There is **no local copy of any of these pages**. The complete `assets/` inventory of
the frozen baseline is 49 files: 23 Lottie JSONs across three packs (`lottie/`,
`lottie/mmn/`, `lottie/nml/`), 2 fonts, 7 files forming the two note-editor web
bundles, `agreement.html`, `pingpp_web.html`, `china_cities.db`, `cncity.txt`,
`pinyin_dict.txt`, 9 injected outfit preview PNGs under `assets/previews/`, the single
servant package and 2 Live2D model side-files `[verified]`. The only HTML in `assets/`
is an agreement page, a payment bridge stub and the two note editors — nothing
resembling a store, wallpaper, announcement or bangumi page.

An independent catalog needs usable content, selection and persistence, not a rewritten URL. Missing original material must remain visible as a gap.

## 8. Limits of the original proposal

The missing assistant data, separate exchange path and remote pages are distinct problems. New-class packaging, signing continuity and runtime testing are also independent; see the [current limitations](../development/known-limitations.md). The project does not need to revive vendor authentication or payment.

## 9. What was never proven

This is the most important paragraph in the document.

- **This study did not test a stub end to end on a device.** The "populated `RewardInfo`
  restores `aye()` and `ayb()`" conclusion is a code-path argument, not an observation.
  The code path is short and the sink is real, but the claim is `[inferred]`.
- No build was installed this pass; the device was not attached.
- Whether the two AES key literals in the tree are used for which payload was not
  re-verified here; `def/ath.smali:9` defines one constant (value withheld, see SPEC §8)
  and the in-box servant package uses a different literal per prior work `[reported]`.
- Whether `static.mimikko.cn` and `api1.mimikko.cn` are *currently* unreachable was not
  probed this pass; the claim that they are dead is `[reported]`. This matters: if they
  are alive, the failure model changes.

## Sources

- `<repo>/archived/decoded/smali_classes3/def/ath.smali` (`:9`, `:11`, `:15`–`:53`, `:73`–`:110`)
- `<repo>/archived/decoded/smali/com/mimikko/common/network/a.smali` (`:335`, `:340`)
- `<repo>/archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali` (`:769`, `:1448`–`:1531`, `:3124`–`:3210`, `:3933`–`:3945`, `:4717`–`:4721`)
- `<repo>/archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/b$1.smali` (`:81`–`:104`)
- `<repo>/archived/decoded/smali/com/mimikko/mimikkoui/feature_store/ui/WebShopActivity.smali` (`:143`)
- `<repo>/archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/function/sign/SignActivity.smali` (`:27`, `:1882`)
- `<repo>/archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/function/resign/CheckInRuleView.smali` (`:7`, `:127`)
- `<repo>/archived/decoded/smali_classes2/com/mimikko/wallpaper/activity/WallpaperListActivity.smali` (`:189`)
- `<repo>/archived/decoded/smali_classes2/com/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity.smali` (`:22`, `:28`)
- `<repo>/archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_core_service/LauncherDefine.smali` (`:7`, `:15`, `:23`)
- `<repo>/archived/decoded/res/xml/t.xml` (cleartext traffic permitted)
- `<repo>/<local>/dependencies/lib/**` (no Live2D native library)
- `<repo>/<local>/decompiled/com/mimikko/servant/beans/RewardInfo.java`
- `<repo>/<local>/decompiled/def/zt.java`
- `<repo>/<local>/historical/research/network/legacy/retrofit_endpoints.txt` (0 bytes)
- `<repo>/<local>/historical/docs-planning/工程现状报告_给高级模型.md` (`engineering status report`, §3.2, §4.1–§4.5, §6.1)
- `<repo>/<local>/historical/docs-planning/README_v19_改造可行性.md` (`v19 modification feasibility`, §4, §5, §6 Q1)
- `<repo>/<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` (`network-failure root cause and assistant-page diagnosis`, lines 97–140, 195–210)
- Scratch: `<local>/_scratch/B2/apkcmp.py`, `<local>/_scratch/B2/axml_pool.py`
