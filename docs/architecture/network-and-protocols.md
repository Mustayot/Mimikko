# Network layer and protocols

The archived build's network stack is a single Retrofit 2 client over OkHttp with a
Gson envelope, discovered and configured from a small set of classes. This document
maps it, records the exact constants, and resolves two claims from the prior pass that
turned out to be wrong.

Machine-readable contract tables (endpoint paths, request/response field names, header
sets) are maintained separately under `data/contracts/` — they are another agent's
deliverable and are **not duplicated here**. Pointers in §7.

## 1. Where the configuration lives

Three classes hold everything:

| Class | `.source` | File | Role |
|---|---|---|---|
| `def/ath` | `Keys.java` | `smali_classes3/def/ath.smali` (225 lines) | Endpoint and feature-flag *switchboard* |
| `com.mimikko.common.network.a` | `ApiTool.java` | `smali/com/mimikko/common/network/a.smali` (534 lines) | Retrofit/OkHttp construction, request execution, RxJava bridging |
| `com.mimikko.common.network.c` | `BaseObserver.java` | `smali/com/mimikko/common/network/c.smali` | Envelope unwrapping and error dispatch |

Supporting types in the same package `[verified]`:

| Class | `.source` |
|---|---|
| `network.b` | `AuthInvaildCallback.java` — `onCalled()` |
| `network.d` | `Payload.java` — interface with `toJson()`; the type parameter every REST group implements |
| `network.e` | `RetryWithDelay.java` — an RxJava `Function` for retry-with-backoff |
| `network.ErrorCode`, `$Error`, `$a` | `ErrorCode.java` |
| `bean.d` | `HttpResult.java` — **the wire envelope** (§4) |

## 2. The endpoint switchboard: `def/ath` (`Keys.java`)

Constants as declared `[verified]`:

| Field | Value | Used? |
|---|---|---|
| `APP_ID` | `wjB7LO…` (full value withheld, SPEC §8) | **yes** — injected as the `AppID` header (§3.3) |
| `bIS` | `mimikk…` (19-char AES key, full value withheld) | **yes** — the same literal is repeated in `AESUtils` |
| `bIT` | `false` | **yes** — the environment switch (§2.2) |
| `bIU` | `false` | not read anywhere `[verified]` |
| `bIV` | `https://api3.mimikko.cn` | **no** — zero references `[verified]` |
| `bIW` | `https://api1.mimikko.cn/` | **no** — zero references `[verified]` |
| `bIX` | `http://api1.dev.mimikko.cn/` | **no** — zero references `[verified]` |
| `bIY` | `http://test.api1.mimikko.cn/` | **no** — zero references `[verified]` |
| `bIZ` | `http://rap2api.taobao.org/app/mock/18391/` | not read `[verified]` |
| `bJa` | `http://p-c1.int.mimikko.cn/api/v1/` | not read `[verified]` |
| `bJb` | `https://www.mimikko.cn` | not read directly (derived values used) `[verified]` |
| `bJf` | `mimikkoui` | not read `[verified]` |
| `bJg` | `http://dev.static001.mimikko.cn` | not read directly `[verified]` |
| `bJh` | `https://www.mimikko.cn/client/web_store` | not read directly `[verified]` |
| `bJk` | `http://dev.bms2.mimikko.cn/shop_v2/` | not read directly `[verified]` |
| `bJo` | `https://www.mimikko.cn/client/web_store/steam/` | assigned to `bJt` |
| `bJi` | computed in `<clinit>` | **yes** — base for all H5 URLs |
| `bJj` | `bJi + "/shop_v2/"` | assigned to `bJp` when `bIT == false` |
| `bJl` | `bJi + "/daily_amway_detail/html/dailyAmway.html"` | copied to `bJq` |
| `bJm` | `bJi + "/news_detail/html/news.html"` | copied to `bJr` |
| `bJn` | `bJi + "/shop_activity_detail/html/shopBanner.html"` | copied to `bJs` |
| `bJp` | effective shop base | **yes** (dev-settings screen) |
| `bJq` | daily-recommendation H5 | **yes** — 3 call sites |
| `bJr` | news H5 | **yes** — 3 call sites |
| `bJs` | shop-banner H5 | **yes** — 3 call sites |
| `bJt` | Steam store H5 | **yes** — 3 call sites |
| `bJu`, `bJv`, `bJw` | `false`, `true`, `false` | **yes** — feature flags |

### 2.1 `<clinit>` derivation

`def/ath.smali:77-213` `[verified]`:

```
bJi = bIT ? "http://dev.static001.mimikko.cn" : "https://www.mimikko.cn/client/web_store"
bJj = bJi + "/shop_v2/"
bJl = bJi + "/daily_amway_detail/html/dailyAmway.html"
bJm = bJi + "/news_detail/html/news.html"
bJn = bJi + "/shop_activity_detail/html/shopBanner.html"
bJp = bIT ? "http://dev.bms2.mimikko.cn/shop_v2/" : bJj
bJq = bJl ; bJr = bJm ; bJs = bJn ; bJt = "https://www.mimikko.cn/client/web_store/steam/"
bJu = false ; bJv = true ; bJw = false
```

So **one boolean (`bIT`) moves the entire H5/static surface between production and dev.**
That is the app's "environment switching", and it is the only place a single toggle has
that reach.

### 2.2 Who flips `bIT`

`bIT` is a non-final static, written from three places `[verified]`:

| Writer | Line | Context |
|---|---|---|
| `def/axe.smali` | `:1394` (`sput-boolean`) | persisted-settings restore path (same class also reads `bJu`/`bJv`/`bJw` at `:1338-1356` and writes them at `:1400-1533`) |
| `feature_launcher_settings/utils/DevelopAppLife.smali` | `:145` | the hidden **Develop** settings screen |
| `DevelopAppLife.smali` | `:53, :227, :234, :245, :252, :263, :290` | reads/writes the adjacent flags and the H5 bases `bJp`/`bJq`/`bJr`/`bJs`/`bJt` |

`DevelopAppLife` is declared in the manifest as an `AppLifeModule`
(`AndroidManifest.xml:148`) and its `enable()` returns `def/bgp.afV()` — i.e. it is
present but inert in a release build `[verified]`. The screen it references is
`...feature_launcher_settings.ui.activity.DevelopActivity`
(`AndroidManifest.xml:200`) `[verified]`.

Practical consequence: **a runtime override of every endpoint already exists in the
product**, behind a debug gate. Anyone re-pointing the app at a private server can
either reverse `def/axe`'s persistence format or simply flip
`DevelopAppLife.enable()` to `true` — a one-method patch `[inferred]`.

### 2.3 Correction: the Retrofit base URL is *not* in `def/ath`

`<local>/historical/docs-planning/工程现状报告_给高级模型.md` §4.1 states the network master switch is
`def/ath.smali` and that changing domains costs "about 8 lines of strings" there, with
the Retrofit base cited as `common/network/a.smali:335 / :340` `[reported]`.

Verified this pass:

- `bIV` (`https://api3.mimikko.cn`), `bIW`, `bIX`, `bIY` appear **only in their own field
  declarations** in `def/ath.smali`. A whole-tree search for
  `Ldef/ath;->bI[VWXY]` returns **zero** matches `[verified]`.
- The Retrofit base URL is an **inline literal** at
  `com/mimikko/common/network/a.smali:335` (`"http://test.api1.mimikko.cn/"`) and
  `:340` (`"https://api1.mimikko.cn/"`), selected by reading `def/ath.bIT` at `:331`
  `[verified]`.

So the correct statement is: **two literals in one method** control the REST API base,
and they are duplicated rather than read from `Keys`. `def/ath` controls the H5/static
base and the feature flags. A single-constant repoint would require editing both files;
the `bIT` toggle already covers both because `a.smali:331` reads it too.

`bIV`/`bIW`/`bIX`/`bIY` being dead is a genuine artefact: an earlier revision derived the
base from `Keys`, the shipping code inlined it, and the constants were left behind. Do
not "fix" the constants — nothing reads them, so editing them changes nothing.

## 3. Retrofit and OkHttp setup

### 3.1 Singleton construction

`com.mimikko.common.network.a.cl(Context)` — `declared-synchronized`, double-checked,
caches into a static `retrofit` field, and is reset by `XG()`
(`a.smali:86-99`, which nulls `retrofit`, `bJP`, `bJQ`) `[verified]`.

`bJP`/`bJQ` are declared but never used except to be nulled — two abandoned second
clients `[verified]` (2 references each, both in the declaration and in `XG()`).

Construction `[verified]`, `a.smali:313-395`:

```java
new Retrofit.Builder()
  .baseUrl( ath.bIT ? "http://test.api1.mimikko.cn/" : "https://api1.mimikko.cn/" )  // :331-344
  .client( cm(context) )                                                             // :70
  .addConverterFactory( GsonConverterFactory.create() )                              // :71
  .addCallAdapterFactory( RxJava2CallAdapterFactory.create() )                       // :72
  .build();
```

Gson for the body, RxJava 2 for the return type. Every service interface therefore
returns `io.reactivex.Observable<...>` (`def/bky`, etc.) `[verified]`.

### 3.2 OkHttp client

`a.smali:405-...` (`cm`) `[verified]`:

| Setting | Value |
|---|---|
| Disk cache | `new Cache(new File(context.getCacheDir(), "http"), 0x6400000)` → **100 MiB** |
| `connectTimeout` / `readTimeout` / `writeTimeout` | `0xf` = **15 s** each |
| `retryOnConnectionFailure` | `true` |
| Application interceptor | `a$a` (§3.3) |
| Debug interceptors | `a$d` and `a$e`, added **only** when `def/bgp.cSU` is `true` |
| Network interceptor | `a$c` (§3.4) |

### 3.3 Identity headers — `a$a`

The single application interceptor injects, on every request `[verified]`
(`smali/com/mimikko/common/network/a$a.smali`):

| Header | Value |
|---|---|
| `AppID` | the `Keys.APP_ID` literal (`wjB7LO…`, withheld) |
| `Authorization` | `token=<value>`, where `<value>` is `LocalResolver.getToken()`, or the literal `none` when no token exists |

The token comes from the `ContentProvider` channel described in §6 — **not** from
SharedPreferences `[verified]`. This is the practical link between "login state" and
"every HTTP request".

Note the header is `token=…`, not `Bearer …`. The modern line uses
`Authorization: Bearer <token>` (`<local>/historical/research/network/modern/api_context.txt`) `[reported]`,
so the two lines are not wire-compatible.

### 3.4 Offline behaviour — `a$c`

The network interceptor is a **cache-forcing** interceptor `[verified]`
(`smali/com/mimikko/common/network/a$c.smali`): when the network is unavailable and a
cached response exists, it rewrites the request to

```
Cache-Control: public, only-if-cached, max-stale=2419200
Pragma: (removed)
```

`2,419,200` seconds = **28 days**. So the app will serve a month-old API response
rather than fail, for any endpoint whose response was cacheable `[verified]` for the
constant, `[inferred]` for the user-visible effect. This is worth knowing before
concluding "the API returned stale data" is a server bug.

### 3.5 Execution bridge

`ApiTool` wraps RxJava subscriptions so that a presenter can hand over an
`Observable` plus an observer plus an error UI handle:

| Method | Signature | Purpose |
|---|---|---|
| `a(Observable, Observer)` | `a.smali:153` | subscribe on IO, observe on main |
| `a(Observable, Observer, def/bnu)` | `a.smali:210` | same plus an error presenter |
| `a(Observable)` → `ObservableSource` | `a.smali:123`, `:275` | retry composition with `network.e` (`RetryWithDelay`) |
| `N(File)` → `okhttp3.y$b` | `a.smali:58` | multipart file part builder (`multipart/form-data`) |
| `a(b)` | `a.smali:144` | register the `AuthInvaildCallback` |

`[verified]`.

## 4. Request / response envelope

The wire shape is `com.mimikko.common.bean.d` — `.source "HttpResult.java"` `[verified]`:

```java
class HttpResult<T> {
    @def.zt("code") private int    code;
    @def.zt("msg")  private String msg;
    @def.zt("body") private T      body;
}
```

`def/zt` is `SerializedName.java` — a Gson annotation the obfuscator renamed, with
members `value()` and `HY()` (the `alternate` array) `[verified]`. The string values
`code`, `msg`, `body` are therefore the literal JSON keys, not field names `[verified]`.

Every Retrofit method therefore returns `Observable<HttpResult<Payload>>`. For example
`def/bky.jy(String servantId)` returns
`Observable<HttpResult<com.mimikko.servant.beans.RewardInfo>>` `[verified]`.

`BaseObserver` (`network.c`) unwraps it `[verified]`:

```
c.a(HttpResult)      :177   onNext
  code == success     -> onSuccess(body)
  code == AUTH error  -> log "onNext, error AUTH, code=" + msg ; AuthInvaildCallback.onCalled()
  otherwise           -> log "onNext, error server, code=" + msg ; dispatch ErrorCode.Error
c.onError(Throwable) :410   log "onError, msg=" + message
c.ez(String)         :110   maps throwable class names to ints, special-cases
                            "android.system.GaiException"  (:130)
```

That last special case is the DNS/`EPERM` path — the app already has a dedicated branch
for "name resolution failed", which is exactly the failure the missing `INTERNET`
permission produced `[verified]` for the code, `[reported]` for the diagnosis
(`<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` §1).

### 4.1 The silent-failure property

`BaseObserver` is an abstract class whose contract is
`onSuccess(T)` (abstract, `c.smali:541`) plus optional overrides
`a(ErrorCode$Error)` (`:328`), `a(Z, ErrorCode$Error)` (`:339`), `aG(Z)` (`:352`),
`cE(Z)` (`:387`), `r(int, String)` (`:549`) `[verified]`.

The earlier claim in this section — that **all error overrides are no-ops by
default** — is `[reportedly superseded]`. Re-read instruction by instruction, only one
of them is empty:

| Override | Line | Default behaviour |
|---|---|---|
| `r(int, String)` | `:549` | calls `ErrorCode.n(context, code)`, which toasts the code's message, broadcasts on 403 / 16 / 601, and shows a modal upgrade dialog on 601 |
| `onError(Throwable)` | `:410` | unwraps the root cause and logs it, then routes `HttpException` and `HttpRetryException` status codes through `jj(int)` → `r(...)`, and every other throwable through `ey(...)` → `ez(...)` → 900 / 901 / 1000 → `ErrorCode.n` |
| `a(ErrorCode$Error)` / `a(Z, ErrorCode$Error)` | `:328`, `:339` | delegate to `cE(Z)` |
| `cE(Z)` | `:387` | the only genuinely empty default: `return-void` |

`[verified]`. So a transport failure on a screen that overrides nothing still shows
the "your network is unstable" toast (code 900) `[verified]` for the code path,
`[inferred]` for what the user sees.

The real silent-failure mechanism is a different one: **an unrecognised `code`**.
`ErrorCode.jl(int)` returns the empty string when no record matches
(`ErrorCode.smali:131-169`), `ErrorCode.jk(int)` returns `null` (`:96-129`), and
`ErrorCode.n` short-circuits on that empty message (`:191-200`, jumping to `:340`, the
bare `return-void`), so an unknown non-zero code produces **no UI at all**. Note
also that success is `code == 0`, not 200, and that both `403` and `6` are treated as
authentication failures (`c.smali:192`, `:212`, `:216`) `[verified]`.

That is why a presenter overriding only `onSuccess` and `cE(Z)` — logging — still
produces "tap does nothing, no toast, nothing in logcat but a debug line": not because
the defaults are empty, but because the code it receives maps to no known error
`[verified]` for the mechanism, `[reported]` for which screens exhibit it.

This matters for any stub-server work: a wrong field name in a canned response is
indistinguishable, at the UI level, from a dead server `[inferred]`.

## 5. Contract field names that must be spelled exactly as shipped

Prior material records two vendor typos in the `RewardInfo` JSON keys `[reported]`
(`<local>/historical/docs-planning/工程现状报告_给高级模型.md` §4.4). Verified against the annotation values
in `smali/com/mimikko/servant/beans/RewardInfo$Level.smali` and `$NickName.smali`
`[verified]`:

| Java field | Wire key |
|---|---|
| `level` | `Level` |
| `energy` / `maxEnergy` | `Energy` / `MaxEnergy` |
| `love` / `maxLove` | `Favorability` / `MaxFavorability` |
| `levelInfo` | `AssistLevels` |
| `nickNames` | **`NicekNames`** (sic) |
| `NickName.id` | `nickNameId` |
| `NickName.language` | `language` |
| `NickName.name` | **`nicekName`** (sic) |

`[verified]`. Returning `NickNames` / `nickName` silently yields `null` fields — Gson
does not throw on unknown or missing keys — which then produces an empty table and a
disabled UI row, with no exception anywhere.

## 6. The `ContentProvider` login-state channel

Login state, token, VIP status and skin info are **not** in SharedPreferences. They are
served over a `ContentProvider` (`LocalResolver`) so that sibling processes and sibling
apps sharing `cn.mimikko.uid.shared` see one source of truth.

`com.mimikko.common.b` — `.source "LocalResolver.java"`
(`smali/com/mimikko/common/b.smali`, 389 lines) `[verified]`:

### 6.1 Initialisation

```
b.init(Context, String applicationId)   :349-380
  sContext = context.getApplicationContext()
  CONTENT_URI = Uri.parse("content://" + applicationId + "")
```

`AppBaseLife` calls it at `WZ():81` with `def/bgp.APPLICATION_ID`, which was itself read
from the manifest `<meta-data name="applicationId" value="com.mimikko.mimikkoui"/>`
(`AndroidManifest.xml:70`) `[verified]`. So the authority is the package name, and there
is a matching provider declared at `AndroidManifest.xml:215` —
`com.mimikko.user.provider.UserProvider`, exported, guarded by
`com.mimikko.mimikkoui.user.read` / `.write` `[verified]`.

### 6.2 Transport

```
call(method, arg, extras)                       :284-308
  sContext.getContentResolver()
    .call(CONTENT_URI, method, arg, extras)
  -- catch (Exception) -> return null
```

So the whole channel is `ContentResolver.call(Uri, String method, String arg, Bundle)` —
a provider-defined method table, not a `query()`/`cursor` cursor-style API. The
`catch (Exception) → null` at `:308` is why every accessor is nullable and why a missing
provider degrades to "logged out" rather than crashing `[verified]`.

### 6.3 Method table

Method string constants `[verified]` (`b.smali:14-30`):

| Constant | Method string | Accessor |
|---|---|---|
| `bHw` | `get_request_vip_status_time` | `Xn():J` |
| `bHx` | `set_request_vip_status_time` | `bW(J)` |
| `bHy` | `get_vip_status` | `Xm():Z` (stale-time check), `Xo():Z` |
| `bHz` | `set_vip_status` | `cA(Z)` |
| `bHA` | `method_logout` | `Xl()` |
| `bHB` | `get_token` | `getToken():String` |
| `bHC` | `get_skin_info` | `Xp():SkinInfo` |
| `bHD` | `is_login` | `Xq():Z` |
| `bHE` | `save_skin_info` | `a(int,int,int,int,String)` |
| `Ez` | `value` | the `Bundle` key carrying the payload |

### 6.4 `Xq()` is hard-wired to `true`

```
b.smali:164  .method public static Xq()Z
             .locals 3
             const/4 v0, 0x1
             return v0
```

`[verified]`. Three registers are declared and one is used — the classic signature of a
method whose body was replaced, which is how the prior pass detected it
(`<local>/historical/research/architecture/00_总纲与阅读指南.md` §5 `[reported]`, `[verified]` here).

**Consequence:** the app always believes it is logged in. Every feature that gates on
login proceeds to make a real, authenticated request with whatever token the provider
returns (possibly `none`), and fails silently rather than prompting. That is why the
exchange button in the assistant page does nothing at all instead of saying "please log
in" `[verified]` for the code path in §8.2, `[reported]` for the on-device observation.

## 7. Where the contract tables live

The machine-readable endpoint and schema tables — paths, HTTP methods, query/body
parameter names, response field names — belong in `data/contracts/`. They are being
produced there by another agent and are deliberately **not** restated here, because a
duplicated table is a table that will drift.

What this document establishes is the *shape* those tables describe:

- One REST base URL, selected by `def/ath.bIT` at `com/mimikko/common/network/a.smali:331`.
- All paths are relative to that base and were extracted from
  `@retrofit2.http.GET` / `@retrofit2.http.POST` annotation values on the service
  interfaces (`def/bky` = `ServantService.java` is the largest, with 21 methods).
- All responses are `HttpResult{code,msg,body}` (§4), so the contract has two layers:
  the envelope (fixed) and the `body` type (per endpoint).
- Two header fields participate in every call: `AppID` and `Authorization: token=…` (§3.3).

Endpoint annotations observed in `def/bky` alone `[verified]`:
`client/Download/GetServantPackageOnlySound`, `client/Servant/VerifyFileByLevel`,
`client/RewardRuleInfo/GetSignInformation`, `client/Servant/GetServantList?startIndex=0&count=12`,
`client/Servant/GetIsOpenServantTools`, `client/Commodity/GetUserOwnCommodityByServantId`,
`client/love/share`, `client/love/sign`, `client/Download/GetServantPackageNickname`,
`client/Servant/SetDefaultServant`, `client/Download/GetServant`, `client/Servant/languages`,
`apiclient/skin/info`, `client/user/servantStatus`, `client/love/GetUserServantInstance`,
`client/love/ExchangeReward`, `client/Servant/VerifyFileByNickname`.

Prior material reports a full-scan total of 195 annotation values / 109 distinct paths,
of which 102 are `client/*` `[reported]`. The ready-made listing
`<local>/historical/research/network/legacy/retrofit_endpoints.txt` is a **0-byte file** `[verified]` — the
prior pass noted this and the number had to be re-derived by scanning `[reported]`.

## 8. Verifying the "three broken assistant features, one root cause" claim

The claim (prior material, repeatedly) is that the three dead rows on the "my servant"
page — voice-level (`aye()`), nickname (`ayb()`), exchange (`axU()`) — are one bug: a
single `RewardInfo` sink (`b(RewardInfo)`) that never receives data
`[reported]` (`<local>/historical/docs-planning/工程现状报告_给高级模型.md` §4.2,
`<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` §3, §8).

The call chain was re-traced this pass. All line numbers are in
`smali/com/mimikko/servant/function/myservant/b.smali` (4,781 lines,
`.source "MyServantPresenter.java"`) `[verified]`.

### 8.1 The chain, proven end to end

```
onResume()  .method at :4594
  ayk()                                      .method at :1310
    dfV.jy(servantId)                        :1322   -> GET client/love/GetUserServantInstance
    ApiTool.a(observable, new b$4(), h)      :1340

b$4  (extends com.mimikko.common.network.c<RewardInfo>, .source MyServantPresenter.java)
  a(RewardInfo)                              .method at :43
    log " requestGetRewardInfo onSuccess RewardInfo "   :47
    if (p1 != null)                          :65
      b.a(b, RewardInfo)                     :70     -> synthetic accessor b.smali:366
      b.a(b)                                 :75     -> ayh()

b(RewardInfo)                                .method at :1448
  :1452  dhC = p1                                        // the sink assignment
  :1461  bs( p1.getLevelInfo() )                         // fills dhA
  :1470  bt( p1.getNickNames() )                         // fills dhB
  :1484  dhv = max(getServantLevel(), p1.getLevel())
  then   listener.bZ(love, maxLove), listener.ca(energy, maxEnergy),
         aye(), ayg(), listener.fd(...), listener.fe(...)

bs(List<Level>)                              .method at :1613
  :1624-1626  if (p1 == null) return-void                // null list -> no clear, no fill
  :1630  dhA.clear()
  :1653  dhA.put(level.level, level.description)         // ← the level table

bt(List<NickName>)                           .method at :1688
  :1700  dhB.clear()
  :1707-1709  dhB.add( new NickName("默认称呼", language) )   // "default appellation", synthetic entry
  :1732  dhB.addAll(list) if the list is non-null

aye()                                        .method at :769
  :787   dhA.get(servantLevel)    -> current-level description
  :811   dhA.get(dhv)             -> max-level description
  :820-849  both empty -> the row is greyed and non-clickable
```

So `b(RewardInfo)` **is** the single data sink, `aye()` **does** read exactly the table
that `b()` fills, and there is exactly one production call site
(`b$4.a` → synthetic `a(b, RewardInfo)` at `:366` → `b(RewardInfo)`) plus one offline
fallback call site (§8.3) `[verified]`.

### 8.2 Where the claim stops holding

`axU()` (`:3124`, the exchange action) does **not** read `dhA` or `dhB`
`[verified]`:

```
axU()  .method at :3124
  :3128  invoke-static com.mimikko.common.b.Xq()Z
         :3134-3152  if false -> toast servant_go_to_login (:3147) ; return
         //  Xq() is hard-wired true (§6.4), so this branch never fires
  :3157-3170  if (dhC != null && dhC.getEnergy() <= 0)
                -> toast servant_not_energy_values (:3184) ; return
         //  dhC is null on the offline path, so this branch also never fires
  :3204  dfV.jz(servantId)   -> GET client/love/ExchangeReward
  :3222  ApiTool.a(observable, new b$1(), h)   -> silent on failure
```

and `dfV.jz` maps to `GET client/love/ExchangeReward` returning
`HttpResult<RewardInfo>` (`smali_classes3/def/bky.smali:476-500`) `[verified]`.

Therefore:

- `axU()` depends on **its own second HTTP round trip**. It never consults `dhA`.
  Filling `dhA` with a stub will make `aye()` live but leaves `axU()` dead, because
  `axU()` needs a *successful* `ExchangeReward` response.
- Conversely, if `ExchangeReward` answered, it would itself produce a `RewardInfo` and
  flow back through `b(RewardInfo)` at `:4721`'s sibling path — so at the *data* level
  the single-sink framing survives.

### 8.3 The offline fallback that proves the sink is reachable

`onResume()` (`:4594`) contains the fallback `[verified]`:

```
:4711-4713   if (!this.dht)
:4716-4719       new RewardInfo()                    // all fields default: 0 / null
:4721            b(RewardInfo)                       // ← the sink IS called offline
:4725            aye()                               // and re-run directly
```

So on a dead server the sink is still invoked — with an **empty** `RewardInfo`. That is
precisely why the symptom is "the row is grey and dead" rather than "the page crashes",
and why `bt()` still installs its synthetic `默认称呼` ("default appellation") entry (so `dhB.size() >= 1`, and
`ayb()`'s guard at `:3940-3946` passes on `dhB.size()` but is then driven by
`dhw`/`VoicePackageInfo` state) `[verified]`.

### 8.4 Verdict

| Part of the claim | Holds? |
|---|---|
| There is one `RewardInfo` sink, `b(RewardInfo)` at `:1448` | **Yes** `[verified]` |
| `aye()` reads the table that sink fills | **Yes** `[verified]` |
| All three symptoms trace to "no `RewardInfo` ever arrives from the server" | **Yes, as an upstream cause** `[verified]` |
| Stubbing one `RewardInfo` locally revives all three | **No** `[verified]` — `axU()` needs a second, independent `client/love/ExchangeReward` round trip and does not read `dhA` at all |
| Stubbing at the HTTP layer (both endpoints) revives all three | **Plausible** `[inferred]` — not tested on device |

Recommended framing for downstream docs: *"one shared fault upstream (no `RewardInfo`
from `GetUserServantInstance`), two shared effects (`aye`, `ayb`) and one independent
effect (`axU`, which needs `ExchangeReward`)."* The prior shorthand "one stub fixes all
three" is **wrong** and should not be repeated
`[verified]` against `:3124-3225`, `:1448-1500`, `:4711-4725`.

## 9. Legacy HTTP vs modern transport

The two lines are not related at the protocol level.

| Aspect | Legacy (archived, 2.7.6 code base) | Modern (4.4.x) |
|---|---|---|
| HTTP client | OkHttp + Retrofit 2 + RxJava 2 | OkHttp/Kotlin coroutines, and `axios` inside the H5 bundle |
| RPC | none | **gRPC via Square Wire** — `com.squareup.wire.GrpcClient`, `GrpcCall`, `GrpcStreamingCall`, `GrpcMethod`, `GrpcStatus`, `RealGrpcStreamingCall` `[reported]` (`<local>/historical/research/network/modern/新版_grpc细节.txt`) |
| Contracts | Retrofit annotation strings + Gson beans | protobuf (`<local>/historical/research/network/modern/新版_proto.txt`, 41 KB) `[reported]` |
| Auth header | `AppID: …` + `Authorization: token=…` `[verified]` | `Authorization: Bearer <token>` `[reported]` (`api_context.txt`) |
| API base | one host, two literals (§2.3) | `https://cloudx.mimikko.cn/` and `https://alpha-api1.mimikko.cn:8443/interface` `[reported]` |
| Envelope | `HttpResult{code,msg,body}` `[verified]` | not established `[unverified]` |
| Endpoint style | `client/<Area>/<Method>` GET/POST | gRPC service/method + REST `/interface/<path>` |
| Schemas | Gson + `@def.zt("Key")` | protobuf `.proto` |
| Local IPC | `ContentProvider.call()` (§6) | Kotlin `com.mimikko.app.lib.*`, intended scheme router `mimikko://mimikko.cn/home` etc. `[reported]` |

Only the legacy column is verified against code in this repository. The modern column is
`[reported]` throughout: the 4.4.2 APK is **not** in this workspace — only extracted
material and notes. Do not treat the modern column as a specification without
re-deriving it.

The migration implication: a private server that answers the legacy REST surface cannot
serve a 4.4.x client, and vice versa. The two are separate backends.

## 10. Summary of corrections

1. "Network master switch is `def/ath`; changing domains ≈ 8 lines there" `[reported]`
   → the REST base URL is two inline literals in
   `com/mimikko/common/network/a.smali:335,340`, and `bIV`/`bIW`/`bIX`/`bIY` are
   unreferenced `[verified]`. `def/ath` governs the H5/static surface and the feature
   flags, and its `bIT` boolean is read by the Retrofit builder too.
2. "Two AES keys, division of labour unverified" `[reported]` → one key constant, used at
   16 bytes for AES-128-CBC/zero-IV/PKCS5 (`rendering-live2d.md` §6) `[verified]`.
3. "The three broken assistant features are one root cause, one stub fixes all"
   `[reported]` → partially wrong; `axU()` needs its own endpoint. See §8.4 `[verified]`.
4. "Login state is faked" `[reported]` → more precisely, `LocalResolver.Xq()`
   (`is_login`) is patched to `return true`; the provider channel and every other method
   on it are authentic `[verified]`.
5. "All `BaseObserver` error overrides are no-ops by default, hence the silence"
   `[reported]` → only `cE(Z)` (`c.smali:387`) is empty. `r(int, String)` (`:549`) and
   `onError(Throwable)` (`:410`) both classify the failure and reach `ErrorCode.n`, which
   toasts a known message. The silence comes from an **unknown `code`**: `ErrorCode.jl(int)`
   then returns `""` and that presenter short-circuits it. The success value is `code == 0`,
   not 200. See §4.1 `[verified]`.

## Sources

- `archived/decoded/smali_classes3/def/ath.smali` (`Keys.java`, lines 1-225)
- `archived/decoded/smali/com/mimikko/common/network/a.smali` (`ApiTool.java`, lines 58-99, 123-275, 296-410, 405-515)
- `archived/decoded/smali/com/mimikko/common/network/a$a.smali`, `a$c.smali`, `a$d.smali`, `a$e.smali`
- `archived/decoded/smali/com/mimikko/common/network/b.smali` (`AuthInvaildCallback.java`), `c.smali` (`BaseObserver.java`, lines 95-166 for the throwable classifier, 177-330 for the envelope dispatch, 352-402, 410-510 for `onError`, 541-558 for `onSuccess` and `r(int, String)`), `d.smali` (`Payload.java`), `e.smali` (`RetryWithDelay.java`), `ErrorCode*.smali` (`ErrorCode.smali` lines 96-129 for `jk`, 131-169 for `jl`, 187-340 for `n`)
- code-index: `tools/analysis/code-index.py callers <index> 'Lcom/mimikko/common/network/ErrorCode;->jk'` returns two call sites, both inside `c.a(HttpResult)` at `c.smali:177`; `... 'Lcom/mimikko/common/network/ErrorCode;->n'` returns four, including `c.r(int, String)` at `c.smali:549`
- `archived/decoded/smali/com/mimikko/common/bean/d.smali` (`HttpResult.java`)
- `archived/decoded/smali/com/mimikko/common/b.smali` (`LocalResolver.java`, lines 14-380)
- `archived/decoded/smali/com/mimikko/common/AppBaseLife.smali:75-86`
- `archived/decoded/smali_classes3/def/bky.smali` (`ServantService.java`, full annotation index)
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/RewardInfo.smali`, `RewardInfo$Level.smali`, `RewardInfo$NickName.smali`
- `archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali` (lines 109, 366, 1310-1340, 1448-1500, 1613-1760, 3124-3225, 3933-4094, 4594-4740)
- `archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/b$4.smali` (whole file, 118 lines)
- `archived/decoded/smali_classes3/def/axe.smali:1338-1533`
- `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife.smali:40-290`
- `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/a.smali:248-724`
- `archived/decoded/AndroidManifest.xml:70,148,200,215`
- `data/contracts/` (machine-readable tables — owned by another agent; linked, not duplicated)
- `<local>/historical/research/network/legacy/*.txt` (incl. `retrofit_endpoints.txt`, 0 bytes)
- `<local>/historical/research/network/modern/api_context.txt`, `新版_grpc细节.txt`, `新版_proto.txt`, `scheme_router.txt`
- `<local>/historical/docs-planning/工程现状报告_给高级模型.md` §4.1, §4.2, §4.4, §6.1
- `<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` §1, §2, §3, §8
- `<local>/historical/research/architecture/00_总纲与阅读指南.md` §5
