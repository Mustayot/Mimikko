# Network, data and business-system recovery

What the archived build talks to, what it keeps on the device, and which parts of the
product survive with no server at all. This document is the network and data module's
record: the wire contract re-derived from the bytecode, the persistence inventory, and
a per-feature verdict.

Pass date: 2026-12-12. Evidence tags per SPEC §5. No device, no emulator and no
network probe was used this pass, so every runtime consequence below is `[inferred]`
from code and every number is `[verified]` from a file or a query. The endpoint
difference list lives in `data/contracts/endpoint-coverage.md`; the bean field tables
live in `data/contracts/servant-beans.md`. Neither is duplicated here.

## 1. What was measured

| Thing | Method | Result |
|---|---|---|
| Retrofit surface | Re-extracted every `Lretrofit2/http/*` annotation from `archived/decoded/smali*/**` and compared record by record with `data/contracts/retrofit-endpoints.json` | 116/116 identical, 0 missing, 0 extra, 0 renamed |
| Envelope behaviour | Read `BaseObserver` and `ErrorCode` instruction by instruction | success code is **0**; two auth codes; three failure routes |
| Response body types | Parsed the `dalvik.annotation.Signature` attribute on each of the 116 interface methods | four distinct body shapes |
| Servant beans | Re-extracted every field and `@SerializedName` from `com/mimikko/servant/beans` | 118 instance fields, 63 explicit names, 55 implicit |
| SharedPreferences | Whole-tree scan for `Context.getSharedPreferences` literals and for key literals in every first-party class | 17 preferences files, 169 key-convention literals |
| SQLite / ORM | Code-index query for `@io/requery/Entity`, plus a string scan for `*.db` literals | 8 entities, 9 database files belonging to the application |
| IPC | Manifest provider list plus a read of every `call()` dispatch table | 6 providers, 2 with method tables |
| Offline patches | Whole-tree scan for the patcher's `# PATCH` markers | 13 markers in 7 files |

Commands used, all read-only: `tools/analysis/code-index.py
stats|sql|strings|callers` against `<local>/index/mimikko-index.sqlite`,
plus a throwaway extraction script run from the system temp directory. Nothing was
written into `archived/decoded`.

One caveat about the code index: its `annotations` table holds only **class-level**
annotations (`owner_kind` is `'class'` on all 23,403 rows), so it cannot answer a
Retrofit question at all `[verified]`. Every annotation fact in this document comes
from parsing the smali directly, not from the index.

## 2. The transport, in one paragraph

One Retrofit 2 client over one OkHttp client, with a Gson converter and an RxJava 2
call adapter, constructed as a double-checked singleton in
`com/mimikko/common/network/a.smali:313-404` and reset by `XG()` at `:86-101`
`[verified]`. The base URL is not in the settings class: it is one of two inline
literals at `:335` and `:340`, selected by reading the `Keys` environment boolean
`bIT` at `:331` `[verified]`. The OkHttp client (`:405-515`) sets a
`getCacheDir()/http` disk cache of `0x6400000` bytes (100 MiB), three 15-second
timeouts from a single `const-wide/16 v3, 0xf`, `retryOnConnectionFailure = true`, one
application interceptor that injects the identity headers, and one network
interceptor that forces a stale read `[verified]`.

The application interceptor (`a$a.smali:71-139`) sets `AppID: wjB7LO…` (full value
withheld, SPEC §8) and `Authorization: token=<value>`, falling back to the literal
`none` when no token exists `[verified]`. The network interceptor (`a$c.smali:115-151`)
rewrites a request to `Cache-Control: public, only-if-cached, max-stale=2419200` and
drops `Pragma` when the network is down `[verified]`. 2,419,200 s is 28 days, so for
any cacheable endpoint the app serves a month-old response rather than fail
`[inferred]` for the user-visible effect.

A detail worth knowing before wiring a stub server: **27 of the 116 methods also
declare a literal `token: none` header in their own `@Headers` annotation**
`[verified]`. Those requests carry `token: none` as an ordinary header in addition to
whatever the interceptor composes, so a server that reads the first `token` header it
finds can see `none` even for a logged-in session `[inferred]`.

## 3. The wire model

### 3.1 The envelope, and the success code that was previously unknown

`com/mimikko/common/bean/d` (`.source "HttpResult.java"`) is
`{code: int, msg: String, body: T}` with all three JSON names fixed by `@def.zt`
(Gson `SerializedName`) `[verified]`. One shipped oddity: there is **no `getBody()`**;
the accessor was renamed to `XB()` and the setter to `al(Object)` `[verified]`
(`d.smali:1-117`). Any patch or stub written against the decompiled Java must use the
shipped accessor name.

`data/contracts/status-constants.md` §1 records that the success value of `code` "was
not established". It is established now, from the dispatch itself
(`com/mimikko/common/network/c.smali:177-330`) `[verified]`:

```
c.a(HttpResult)                                          .method at :177
  :192  if-nez getCode()   ->  code == 0  is SUCCESS
        :200  onSuccess(getBody())
        :202  a(true, null)
  :212  const/16 v1, 0x193 ->  403 is an AUTH failure
  :216  const/4  v1, 0x6   ->  6   is an AUTH failure
        -> AuthInvaildCallback.onCalled()
  else  -> log "onNext, error server, code=", then r(code, msg),
           then a(ErrorCode.jk(code))
```

So **success is `code == 0`**, not 200. Both `0x193` (403) and `6` count as
authentication failures and fire the single registered callback. `ErrorCode$Error`
maps `EMPTY` to `0`, which agrees `[verified]`.

This corrects two existing documents. It should be propagated to
`data/contracts/status-constants.md` §1 and to the "Response envelope" section of
`data/contracts/servant-beans.md` by whoever owns them; this pass is scoped to four
files and does not edit them `[verified]`.

### 3.2 The body is not always the bean

The `Signature` attribute on each interface method carries the real generic type, and
it shows four distinct shapes behind the same envelope `[verified]`:

| `body` shape | JSON the server must put inside `body` | Endpoints |
|---|---|---|
| `T`, the bean directly | the bean object | 58 |
| `HttpResponseV2<T>` (`.source "HttpResponseV2.java"`) | `{"Value": <T>}` | 31 |
| `PagedDataSet<T>` (`.source "PagedDataSet.java"`) | `{"total": <long>, "page": <long>, "rows": [<T>, …]}` | 24 |
| `List<T>` | a JSON array | 3 |

The full per-endpoint table is in `data/contracts/endpoint-coverage.md` §6. The
practical consequence: `client/love/GetUserServantInstance` returns the servant bean
directly, while `client/user/GetUserOwnInformation` returns it wrapped in
`{"Value": …}`, and 24 list endpoints return `rows` rather than an array. A stub that
puts the bean one layer off deserialises to `null` with no exception `[inferred]`,
which is indistinguishable at the UI level from a dead server.

Note also that `com/mimikko/servant/beans/ItemPage` (`{"Items": […], "Total": n}`) is a
*different* paging shape from `PagedDataSet` and is used by exactly one endpoint,
`client/Servant/GetServantList` `[verified]`. Three paging conventions coexist.

### 3.3 Request-side encoding

| Encoding | Methods | Notes |
|---|---|---|
| Query parameters | 106 `@Query` | GET dominates |
| `application/x-www-form-urlencoded` | 31 methods, 63 `@Field` | every `@Field` sits inside `@FormUrlEncoded` |
| JSON body | 11 `@Body` | the login / register / update family |
| Multipart upload | 2 methods, `@Multipart` with 1 `@Part` and 2 `@Query` each | `client/Servant/UploadOss`, `client/user/UploadUserActor` |
| Dynamic URL | 2 methods with `@Url` and no literal path | both in `WeatherService` |
| Path substitution | 5 `@Path` | `{userName}`, `{issuedId}`, `{days}/{startTime}` |
| No parameter at all | 24 methods | |

`[verified]`. Two purchase endpoints, `client/Commodity/BuyCommodity` and
`client/Commodity/BuyVip`, are declared **GET with query parameters**
(`def/axr.smali`) `[verified]` — a payment request carried in a URL.

## 4. The servant data model

### 4.1 The field inventory, reproduced exactly

Re-extracted from `archived/decoded/smali_classes2/com/mimikko/servant/beans/**` this
pass `[verified]`:

| Measure | Value |
|---|---|
| `.smali` files, i.e. classes including inner | 31 |
| Top-level bean classes | 22 |
| Instance fields | 118 |
| Fields with an explicit `@def.zt` name | 63 |
| Fields whose JSON name is the Java field name | 55 |
| Static fields (of which 26 carry a literal value) | 32 |

All four counts agree with `data/contracts/servant-beans.md`, and every wire name in
that file's tables was re-read and matches. The classes with no instance fields of
their own are interfaces or builders; the interface-style entities (`Servant`,
`ServantHistoryRecord`) are requery interfaces whose columns come from getters rather
than fields — see §5.2.

### 4.2 Wire names that are misspelled on purpose

| Class | Java field | Wire key | Correct spelling |
|---|---|---|---|
| `RewardInfo` | `nickNames` | **`NicekNames`** | `NickNames` |
| `RewardInfo$NickName` | `name` | **`nicekName`** | `nickName` |
| `PreferenceKey` | `cYi` (constant value) | **`ker_gender`** | `key_gender` |

`[verified]`, read from the annotation values and the constant literal this pass, not
copied. A fourth defect of the same class belongs here: the skin preferences *file* is
literally named `meta-data` (`def/cmp.smali:7,39`) `[verified]`.

These are not cosmetic. Gson does not throw on an unknown or missing key, so a
correctly spelled body produces `null` fields and an empty row, and a correctly spelled
preference key produces "the setting never persists" with no error anywhere
`[verified]` for the mechanism, `[inferred]` for each visible symptom.

### 4.3 Which fields are server-driven state

The distinction that matters for an offline substitute is not "request versus
response" but "who owns the value". `[verified]` for every row, from the read and write
sites named in the right-hand column.

| Field | Written by the server | Local counterpart |
|---|---|---|
| `RewardInfo.energy` / `maxEnergy` | yes, `client/love/GetUserServantInstance` | none; the offline fallback is a default-constructed `RewardInfo` |
| `RewardInfo.love` / `maxLove` | yes, same endpoint | none |
| `RewardInfo.level` | yes, same endpoint | `key_servant_level` exists but is only a cache |
| `RewardInfo.levelInfo` (`AssistLevels`) | yes, same endpoint | none; the voice-tier row reads this table only |
| `RewardInfo.nickNames` (`NicekNames`) | yes, same endpoint | none; the nickname row reads this table only |
| `ServantItemModel.status` | no | local download-state machine (`STATUS_*`, `status-constants.md` §3) |
| `ServantAppearanceData.status` | no | local download-state machine, same file |
| `VoicePackageInfo.status` | no | local state machine, differently numbered (§4 of the same file) |
| `ServantStatus.*` (`lastSignDate`, `love`, `signCount`, …) | yes, `client/user/servantStatus` | none |
| `SignInformation.*` | yes, `client/RewardRuleInfo/GetSignInformation` | none |
| `VipValue.value` | yes | replaced by a forged `UserVipInfo`, §6 |
| `ServantLocalInfo.*` | **no** | persisted locally as JSON under `key_servant_local_infos` |
| `ViewMatrix.tr` | no | served over the servant ContentProvider |

Four of the 22 top-level classes are never populated from the wire —
`ServantLocalInfo` (preferences JSON), `ServantAppearanceData` and `VoicePackageInfo`
(local download-state records) and `ServantOrderSrc` (a Live2D playback request)
`[verified]` from their read and write sites. The other 18 all appear either as a
response body, as a field nested inside one, or as a request payload `[inferred]`.

### 4.4 Outside the servant package

`com.mimikko.common.bean` holds the envelope family plus two unrelated beans: `a` =
`BanInfo`, `b` = `HotKeyWord`, `c` = `HttpResponseV2`, `d` = `HttpResult`, `e` =
`KeyValuePair`, `f` = `PagedDataSet`, and separately `ShareInfo` and `SkinInfo`
`[verified]` from their `.source` lines.

`com.mimikko.user.beans` and `com.mimikko.mimikkoui.feature_checkin.beans` are
**partially** obfuscated: their class names survive but many field names do not, which
is why no field-level contract exists for them `[verified]`. The user and check-in
endpoints can still be served, but only by reproducing the shapes in §3.2 and letting
the app fill `null`s — there is no safe way to guess an obfuscated field name.

One naming trap: there are **two** `SignRecord` types.
`com.mimikko.mimikkoui.feature_checkin.beans.SignRecord` carries the `SIGN_STATUS_*`
constants; `com.mimikko.user.beans.models.SignRecord` is the requery entity with `key`,
`localTime`, `serverTime` and `userId` `[verified]`. They are not interchangeable.

## 5. Local persistence

### 5.1 SharedPreferences

Scanning every first-party class for `Context.getSharedPreferences` with the name
literal in the correct argument register yields 17 preferences files `[verified]`:

| File | Opened by | Purpose |
|---|---|---|
| `mimikko_sp` | `def/bjo`, `def/bjn`, servant library, task guide | the general store: init flags, wallpaper pointers, quick menu |
| `mimikko_servant_sp` | `def/bjo`, servant library | servant id, package version, `has_nml` |
| `mimikko_user_sp` | `def/bjo`, `def/bjv` | `key_user_id`, `key_local_id`, `key_local_avatar`, VIP cache |
| `mimikko_launcher_setting_sp` | `def/bjo` | the `settings_key_*` grid, dock and effect settings |
| `mimikko_city_weather_sp` | `def/bkm` | weather city cache |
| `mimikko_wallpaper` | `def/bjo`, `def/bml` | weekly and random wallpaper state |
| `mimikko_wallpaper_info` | `def/bml` | wallpaper metadata cache |
| `mimikko_wallpaper_search_history` | `def/bml` | wallpaper search history |
| `mimikko_sp_note` | `def/bay`, `def/bas` | note editor state |
| `meta-data` | `def/cmp` | skin name, strategy and the user theme JSON |
| `launcher_market` | `def/avv` | launcher market marker |
| `mimikkoui.launcher.preferences` | `def/avt` | launcher preference mirror |
| `com.mimikkoui.action.resolver.preferences` | `def/avp`, `def/avq` | route resolution cache |
| default `PreferenceManager` file | `def/axl`, weather plugin | the settings screen's own store |
| `pref`, `ip` | `def/arc`, `def/arz`, `def/arv` | third-party: the bundled AMap location SDK |
| `SP_AROUTER_CACHE` | `def/ew`, `def/gj` | third-party: ARouter |

`[verified]` for every row. The first 14 belong to the application; the last three
belong to libraries ProGuard folded into `def/`.

There is no single key list, because the app has **four** constant classes plus many
inline literals. Measured this pass:

| Source | Constants |
|---|---|
| `def/bjn` (`PreferenceKey.java`) | 43 String constants: 6 preferences file names and 37 keys |
| `def/bju` (`UserKeys.java`) | 6 String constants: 1 preferences file name and 5 keys |
| `def/cmp` (`SkinPreference.java`) | 4 String constants: 1 preferences file name and 3 keys |
| `com/mimikko/common/settings/b` (`SettingsConstant.java`) | 38 String constants, of which 37 are `settings_key_*` |
| `com/mimikko/servant/utils/f` (`ServantStatusMaster`), inline | 30 distinct `key_servant_*` literals |
| distinct literals matching the app's key and file naming conventions, whole tree | **169** |

`[verified]`. `169` is the superset, counted by pattern over every first-party class,
and it includes preferences file names and a few rotation prefixes (`random_`,
`weekly_`, `guide_task_shown_`) rather than only leaf keys. It is the number to
reproduce, not a tidy abstraction of it.

Preferences the app relies on but does **not** back up: the backup component
(`def/axn`) lists exactly `launcher.db`, `mimikko_sp.xml`, `mimikko_user_sp.xml`,
`mimikko_launcher_setting_sp.xml`, `mimikko_wallpaper.xml`, `mimikko_note.db` and
`mimikko_sp_note.xml` `[verified]`. **`mimikko_servant_sp` is not in that list**, so
the servant selection and package version do not survive a backup and restore round
`[verified]` for the list, `[inferred]` for the consequence.

### 5.2 SQLite, through requery

Eight classes carry `@io.requery.Entity`, each with `@io.requery.aj` (the Table
annotation) giving the table name `[verified]`:

| Entity | Table | Columns |
|---|---|---|
| `com.mimikko.user.beans.models.User` | `UserInfo` | avatar, continuousSignDays, email, enable, extraInfo, id, modifyUserName, phonenum, qqOpenid, signed, signintime, token, userid, vip, vipInfo, wbOpenid, wxOpenid (17) |
| `com.mimikko.user.beans.models.SignRecord` | `SignRecord` | key, localTime, serverTime, userId (4) |
| `com.mimikko.user.beans.models.ThemeInfo` | `ThemeInfo` | skinAlpha, skinFuzzy, skinImgUrl, skinThemeColor, skinType, themeId (6) |
| `com.mimikko.servant.models.Servant` | `Servant` | interface entity: cover, id (key), language, maxLevel, name, viewMatrix, viewMatrix1 (7 getters) |
| `com.mimikko.servant.models.ServantAction` | `ServantAction` | categoryId, doc, durMsec, fadeInMsec, fadeOutMsec, id, language, level, motionPath, nickname, servantId, soundPath (12) |
| `com.mimikko.servant.models.ServantHistoryRecord` | `ServantHistoryRecord` | interface entity: doc, id, servantId, timeStamp (4 getters) |
| `com.mimikko.mimikkoui.schedule_library.beans.models.Schedule` | `Schedule` | interface entity: customAudio, doc, id, repeatWeek, ringType, timeLong, type, typeExtra, enabled, vibrate (10 getters) |
| `com.mimikko.mimikkoui.weather_widget_feature.beans.models.WeatherPluginItem` | `WeatherPlugin` | checkedTime, color, data, id, name (5) |

`[verified]`. Three of the eight are interfaces whose columns are derived from getters,
and `Servant` carries a `@Convert` on two view-matrix getters so the Live2D matrix is
stored as JSON in a single column `[verified]`.

Database files found by string scan, application ones first `[verified]`:

| File | Owner | Purpose |
|---|---|---|
| `mimikko_user.db` | `def/bma` (`UserUtils`) | the user record that `key_user_id` points at |
| `v2_mimikko.db` | `com/mimikko/servant/utils/g` (`ServantUtils`) | servant list, actions, history |
| `mimikko_note.db` | `def/bat` (`NoteDbManager`) | notes |
| `launcher.db`, `app_icons.db`, `widgetpreviews.db` | `com/android/launcher3` | workspace, icon cache, widget previews |
| `china_cities.db` | `def/bok` (`DBManager`) | city list, also shipped as an asset |
| `filedownloader.db` | `def/aoc` | download queue for the bundled FileDownloader |
| `AndroidVideoCache.db` | `def/yi` | video cache index |

Library databases (`oss_android_sdk.db`, `sonic.db`, `ua.db`, `share.db`, `msp.db`,
`dafile.db`, `logdb.db`, `alsn.db`) are not the application's own `[verified]`.

The code index counts 119 classes under `io/requery/sql` `[verified]`; that is the
bundled ORM, not the application schema.

### 5.3 The IPC channels

Six providers are declared in the manifest `[verified]` (`AndroidManifest.xml` lines
69, 142, 215, 283, 288 and 305):

| Authority | Provider | Exported | Purpose |
|---|---|---|---|
| `com.mimikko.mimikkoui` | `com.mimikko.user.provider.UserProvider` | yes, guarded by `com.mimikko.mimikkoui.user.read` / `.write` | the login-state channel that every HTTP request's token comes from |
| `com.mimikko.mimikkoui.settings` | `com.android.launcher3.LauncherProvider` | yes, guarded by `READ_SETTINGS` / `WRITE_SETTINGS` | launcher settings |
| `com.mimikko.mimikkoui.servant` | `com.mimikko.servant.provider.ServantProvider` | no | Live2D view matrices and servant preferences |
| `com.mimikko.mimikkoui.provider` | `android.support.v4.content.FileProvider` | no | file sharing |
| `com.mimikko.mimikkoui.fileProvider` | Bugly's provider | no | crash-report file sharing |
| `com.mimikko.mimikkoui.album.camera.provider` | `CameraFileProvider` | no | camera capture |

Only two of them carry a **method table** rather than a cursor API, and the client for
one of them is `com/mimikko/common/b` (`LocalResolver.java`) `[verified]`:

- `UserProvider.call()` dispatches **20** method strings: `get_record_sign_info`,
  `get_title_list`, `get_token`, `method_update_task_event`, `save_skin_info`,
  `get_user_name`, `set_request_vip_status_time`, `record_sign_time`,
  `get_user_avatar`, `is_login`, `method_remove_task_event`, `get_vip_status`,
  `get_user_id`, `method_update_task_event_step`, `method_find_task_event`,
  `get_skin_info`, `set_vip_status`, `method_logout`,
  `get_request_vip_status_time`, plus the `value` bundle key `[verified]`.
- `LocalResolver` wraps only **10** of those 20: nine command strings plus the `value`
  key (`b.smali:14-30`) `[verified]`. The other ten are reachable only from code that
  talks to the provider directly.
- `ServantProvider.call()` dispatches seven: `save_view_matrix`, `get_view_matrix`,
  `generate_view_id`, `sp_get_string`, `sp_get_boolean`, `has_servant`, `servant_id`
  `[verified]`.

The transport is `ContentResolver.call(Uri, method, arg, Bundle)` wrapped in a
`try { … } catch (Exception) { return null; }` (`b.smali:284-309`) `[verified]`. Because
a missing or crashed provider degrades to `null` rather than an exception, every
accessor is nullable, and "logged out" and "provider unreachable" are the same state to
the caller `[inferred]`.

`LocalResolver.Xq()` (`is_login`) is patched to `return true` (`b.smali:164-171`), and
a **second, independent** copy of the same patch exists in `UserUtils.Xq()`
(`def/bma.smali:402-409`) `[verified]`. Two sites, not one.

### 5.4 File layout on disk

| Path | Content | Evidence |
|---|---|---|
| `getFilesDir()/servants/<servantId>/` | the unpacked servant package | `ServantUtils.ki()` at `g.smali:3920-3952`; root from `FileUtils.ga()` at `bgw.smali:1141-1158` |
| …/`meta.json` | Live2D model settings | `g.smali:43` |
| …/`actions.json` | the action catalogue | `g.smali:47` |
| …/`action_categories.json`, `default_file_list.json` | action categories, file manifest | `g.smali:45,49` |
| …/`skin_default.json` | default outfit | `g.smali:3900-3912` |
| …/`servant_model.hitarea.json`, `servant_model.physics.json` | packaged inside the servant zip | `def/bkw.smali` |
| `assets/servants/<uuid>.zip` | the in-box package | `ServantInitUtils.smali` |
| `getCacheDir()/http` | the OkHttp response cache, 100 MiB | `a.smali:415-435` |

`[verified]` for every row. The servant tree lives under the **internal** files
directory, not external storage, so it dies with the app and is not user-visible
`[verified]` for the path, `[inferred]` for the consequence.

## 6. Offline runnability, feature by feature

These classifications describe the archive **assuming unavailable services**, not live service status (§10) or product results. Evidence tags in the table grade the code, assets or earlier reports, not a fresh runtime observation. See [recovery status](recovery-status.md) for current objectives.

Three dependency classes:

- **Needs server** — the feature has no local code path that can produce its data; without
  a response it produces an empty or default value, and the UI is grey or silent.
- **Local degradation** — the feature runs, but only because a patch replaced the server
  response with a constant, a default or a locally persisted value. It is not an
  offline design and it does not generalise to data the patch did not anticipate.
- **Fully offline** — no original service required on the studied path; local IPC may still be used.

| Feature | Verdict | Basis |
|---|---|---|
| Desktop shell: home screen, drawer, icon layout, wallpaper, widgets, app hiding, eye shield, notes, album, gallery, camera filter, schedule and alarm, custom skin | **Fully offline** | each reads SharedPreferences or a local SQLite database; none of the 116 endpoints sits on the launch path `[verified]` for the storage, `[inferred]` for the launch path |
| Live2D rendering, idle/talk/sleep motion, tap reactions, physics | **Fully offline** | the model, motions and physics are inside the APK and the engine is pure Java (`docs/architecture/rendering-live2d.md` §7) `[reported]` |
| Servant list, action catalogue, level table | **Local degradation** | the in-box package supplies `actions.json` and `meta.json`, but the network servant list (`client/Servant/GetServantList`) is unavailable in this scenario, so only the packaged servant appears `[verified]` for the endpoints, `[inferred]` for the list |
| Outfit list and outfit switching (dress-up) | **Local degradation** | three patches force a fallback appearance and inject eight outfits from a hard-coded JSON (`b.smali:1151`, `:2864`, `:3423`); the save path was patched to persist locally (`appearance/b.smali:469`); the selection lives under `key_servant_appearance_id`, `key_servant_appearance_name`, `key_servant_color_id` and `key_servant_color_name`, with a hard-coded default outfit id and name `[verified]` |
| Nickname and avatar editing | **Local degradation** | two patches persist them to preferences (`def/bma.smali:1758`, `:1812`) and a third fabricates an in-memory user from `key_local_id` and `key_local_avatar` when the database has no record (`def/bma.smali:205`) `[verified]` |
| VIP level display | **Local degradation** | The patched UI displays a synthetic status, not evidence of an account entitlement (`UserCenterActivity.smali:480`) `[verified]` |
| Assistant-page level row (voice tier) | **Needs server** | reads `RewardInfo.levelInfo` only; the offline fallback `RewardInfo` is default-constructed, so the table is empty and the row is greyed (`b.smali:1448-1531`, `:4711-4725`) `[verified]` |
| Assistant-page nickname row | **Needs server** | reads `RewardInfo.nickNames`; `bt()` still installs one synthetic entry, but the row is then driven by voice-package state that also never arrives `[verified]` for the code, `[reported]` for the on-device symptom |
| Assistant-page exchange button | **Needs server** | needs a successful `client/love/ExchangeReward` round trip and never reads the level or nickname table (`b.smali:3124-3225`) `[verified]` |
| Favourites and energy counters | **Needs server** | `RewardInfo.love` and `energy` come from `client/love/GetUserServantInstance`; the offline value is 0 `[verified]` |
| Voice-package verification ("files incomplete") | **Needs server** | verification is answered by `client/Servant/VerifyFileByLevel` and `client/Servant/VerifyFileByNickname`, which are absent in the offline scenario, so a complete in-box package is reported invalid `[verified]` for the endpoints and code path, `[reported]` for the observed message |
| Login, registration, SMS and OAuth verification | **Needs server**, and never attempted | 38 of the 56 `UserService` methods live under `client/user/` and are account operations; the app does not call them because `is_login` is patched true `[verified]` |
| Check-in and sign-in, make-up sign-in, missions, lottery | **Needs server** | 14 `CheckInService` endpoints plus `client/mission/*` and `client/roll/RollReward`; the sign-in screen also loads a remote H5 page `[verified]` |
| Store, VIP purchase, wallpaper gallery, announcements, news, bangumi, daily share | **Needs server** | remote H5 pages and remote JSON lists with no local copy (`docs/research/offline-feasibility.md` §7; re-verified in §7 below) `[verified]` |
| Weather widget | **External, so possibly alive** | the plugin talks to a third-party weather service rather than to `api1.mimikko.cn`; never probed `[unverified]` |

The historical marker count in §1 and the individual line references below use different units. Use this list to locate patch-dependent behavior, not as a count of restored features.

| File | Lines | What the marker says it does |
|---|---|---|
| `com/mimikko/servant/function/myservant/b.smali` | 1151, 2864, 3423 | appearance fallback, eight injected outfits, dress-up NPE guard |
| `smali_classes2/com/mimikko/servant/function/appearance/b.smali` | 469, 533 | persist the chosen appearance locally; bail out when the model JSON is missing |
| `smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali` | 2592 | force the level label to maximum |
| `smali/com/mimikko/user/function/main/a.smali` | 120, 190, 817, 825 | name-empty semantics, id edit, local rename, removed blocking call |
| `smali_classes2/com/mimikko/user/function/main/a$4.smali` | 134 | use the local image path as the avatar when upload fails |
| `smali_classes2/com/mimikko/user/function/main/UserCenterActivity.smali` | 480 | forge the VIP record |
| `smali/def/bma.smali` | 205, 1758, 1812 | in-memory fallback user; persist the avatar; persist the name |

`[verified]` — these are the patcher's own comments, left in the tree. They are the
load-bearing mechanism behind every "local degradation" verdict above, which is why a
rebuild that loses them loses the offline behaviour entirely.

## 7. The H5 surface, which has no local copy

Re-verified this pass by locating each literal `[verified]`:

| Screen | Literal | Site |
|---|---|---|
| Store | `…/client/web_store/shop_v3/` | `feature_store/ui/WebShopActivity.smali:143` |
| Announcements and check-in board | `https://static.mimikko.cn/billboards/billboards.html` | `feature_checkin/function/sign/SignActivity.smali:27` |
| Wallpaper list | `https://www.mimikko.cn/wallpaper/list?cid=` | `wallpaper/activity/WallpaperListActivity.smali:189` |
| Daily share and buzz | `https://www.mimikko.cn/client/web_store/buzz`, `…/buzz/article#` | `information_feature/function/dailyshare/DailyShareActivity.smali:22,28` |
| Sign-in rules | `https://www.mimikko.cn/client/sign/` | `feature_checkin/function/resign/CheckInRuleView.smali:7` |
| About, notice, set-default guide | `https://www.mimikko.cn/client/about/`, `…/notice/`, `…/set_default_guide/` | `launcher_core_service/LauncherDefine.smali:7,15,23` |

The complete `assets/` inventory contains no store, wallpaper, announcement or news page
`[reported]` (`docs/research/offline-feasibility.md` §7). An independent experience needs its own permitted content and working interactions; it need not reproduce the transport or web stack.

## 8. Error handling and what the user actually sees

### 8.1 The dispatch

Every failure funnels through `BaseObserver`. Read instruction by instruction
`[verified]`:

| Method | Line | Behaviour |
|---|---|---|
| `a(HttpResult)` | 177 | `code == 0` → `onSuccess(body)`; `403` or `6` → auth callback; else log, `r(code, msg)`, then `a(ErrorCode.jk(code))` |
| `onError(Throwable)` | 410 | unwrap to the root cause and log it; `HttpException` → `jj(status)`; `HttpRetryException` → `jj(responseCode)`; anything else → `ey(rootClassName)`; then `a(false, null)` |
| `ey(String)` | 95 | `ErrorCode.n(context, ez(name))` |
| `ez(String)` | 110 | `ConnectException`, `UnknownHostException` and `android.system.GaiException` → **900**; `SocketTimeoutException` → **901**; everything else → **1000** |
| `jj(int)` | 393 | `r(code, null)` |
| `r(int, String)` | 549 | `ErrorCode.n(context, code)` |
| `cE(boolean)` | 387 | empty body, the only true no-op in the chain |
| `aG(boolean)` | 352 | disposes the subscription and, when unsuccessful, calls `a(false, null)` |

### 8.2 What the user sees

`ErrorCode.n(Context, int)` (`ErrorCode.smali:187-338`) `[verified]`:

| Code | Visible behaviour |
|---|---|
| 403 | broadcast `mmn.mimikkoui.USER_LOGIN_OUT`; no toast |
| 16 (`QQ_EXISTS`) | broadcast `mmn.mimikkoui.QQ_HAS_BIND`; no toast |
| 601 (`VERSION_DEPRECATED`) | broadcast `mmn.mimikkoui.VERSION_HAS_DEPRECATED` **and** a modal upgrade dialog, when an activity is available |
| any code with a known message | a toast carrying that message; 900 and 901 both show the "your network is unstable" string |
| **any code with no matching record** | **nothing at all** — `jl(int)` returns `""` for an unknown code and the empty message short-circuits the whole method |

The last row is the mechanism behind almost every "the button does nothing" report: an
unrecognised `code` degrades to complete silence, and so does a `null` from
`ErrorCode.jk(int)` (`:96-129`) reaching an observer that does not override the error
hooks `[verified]` for the mechanism, `[inferred]` for each screen.

### 8.3 Corrections to earlier material

Two claims in earlier revisions prompted corrections. The comparisons below refer to those earlier revisions.

1. **"The success value of `code` was not established"** (`data/contracts/status-constants.md`
   §1 and the "Response envelope" section of `data/contracts/servant-beans.md`). It is
   `0`, read from the `if-nez` at `c.smali:192` — see §3.1 `[verified]`.
2. **"All error overrides are no-ops by default"** (`docs/architecture/network-and-protocols.md`
   §4.1). Two of them are not: `r(int, String)` at `c.smali:549` calls `ErrorCode.n`,
   and `onError(Throwable)` at `:410` classifies the throwable and calls it. The only
   genuinely empty default override is `cE(boolean)` at `:387` `[verified]`. The
   practical difference is that a network failure on a screen which does not override
   `r()` shows the "unstable network" toast rather than nothing.

### 8.4 Constants

The four transport-level codes (`ERROR_CONNECT` 900, `ERROR_TIMEOUT` 901, `bJZ` 1000,
`bKa` 113), the 103 `ErrorCode$Error` records and the three broadcast action strings are
tabulated in `data/contracts/status-constants.md`. That table was spot-checked against
`ErrorCode.smali:1-40` and `c.smali:44-52` this pass and its values are correct
`[verified]`. The one number it lacks is the success code, above.

## 9. Historical client compatibility constraints

These observations concern only the original client interface [reported]. They do not require a replacement to mirror the API, account assumptions, cache behavior or web stack. The [product vision](../product/vision.md) calls for independent user journeys, not a server replica.

1. Answer `GET`/`POST` on the same 116 relative paths; the base URL is one of two
   literals in `a.smali:335,340`.
2. Emit `{"code": 0, "msg": <string>, "body": <…>}`; `code` 0 is success and an unknown
   non-zero code is silent.
3. Emit the right `body` layer per endpoint: bare bean, `{"Value": …}`,
   `{"total","page","rows"}`, or an array (58 / 31 / 24 / 3 endpoints).
4. Use `NicekNames`, `nicekName` and `ker_gender` verbatim for those three fields, and
   keep the preferences file named `meta-data`.
5. Accept that 27 endpoints carry a stray `token: none` header, and that every request
   also carries `AppID` and `Authorization: token=<value>`.
6. Expect the client to be always-logged-in and to never show a login prompt.
7. Expect up to 28 days of stale cached responses for cacheable endpoints.
8. Serve the six H5 pages as well if the corresponding screens matter; they are not part
   of the REST surface.

Whether a device actually accepts such a server is **untested**: no build was installed
and no listener was reached this pass `[unverified]`.

## 10. Open questions

| Question | Why it is open |
|---|---|
| Are `api1.mimikko.cn` and `www.mimikko.cn` actually unreachable today? | Not probed; this session's network policy did not allow a live check, and the claim that they are dead is inherited `[unverified]` |
| What do the 24 `PagedDataSet` endpoints do when `total` and `rows` disagree? | The client-side paging arithmetic is in obfuscated presenters and was not traced `[unverified]` |
| Which of the 20 `UserProvider` methods does shipped code exercise? | Only the 10 wrapped by `LocalResolver` were enumerated; the other ten need a per-method call-site count `[unverified]` |
| Does `mimikko_servant_sp` sitting outside the backup set cause visible loss? | Follows from the backup list, never observed on a device `[inferred]` |
| Do the two `SignRecord` types ever cross a serialisation boundary? | Both exist; no shared wire field was found `[unverified]` |

## Sources

- `archived/decoded/smali_classes3/def/{blo,bky,awc,bmi,axy,bjx,axa,bal,axr}.smali` —
  all 116 `Lretrofit2/http/*` annotations and all `dalvik.annotation.Signature`
  attributes, re-parsed this pass.
- `archived/decoded/smali/com/mimikko/common/network/a.smali:58-101,153-274,313-404,405-515`
  — Retrofit and OkHttp construction, cache, timeouts, subscription helpers.
- `archived/decoded/smali/com/mimikko/common/network/a$a.smali:71-139`,
  `a$c.smali:115-151` — identity headers and the forced-stale cache rewrite.
- `archived/decoded/smali/com/mimikko/common/network/c.smali:44-52,95-166,177-330,352-402,404-510,541-558`
  — the envelope dispatch, the throwable classifier and every error hook.
- `archived/decoded/smali/com/mimikko/common/network/ErrorCode.smali:1-40,96-169,187-338`
  — error records, lookup, and every user-visible branch.
- `archived/decoded/smali/com/mimikko/common/bean/{a,b,c,d,e,f,ShareInfo,SkinInfo}.smali`
  — the envelope family and the two wrapper shapes.
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/**` (31 files) — field
  inventory, `@def/zt` values, static constants.
- `archived/decoded/smali_classes2/com/mimikko/servant/utils/f.smali:276-1030` and
  `g.smali:43-49,3900-3952` — servant setting persistence and the on-disk package
  layout.
- `archived/decoded/smali_classes3/def/{bjn,bjo,bju,bjv,cmp,axn,axl,bat,bok,bma,bmc,bgw,ath}.smali`
  — every preference key and file name, the backup set, the user and VIP helpers.
- `archived/decoded/smali/com/mimikko/common/settings/b.smali` — the `settings_key_*`
  inventory.
- `archived/decoded/smali/com/mimikko/common/b.smali:14-30,164-171,284-309,324-347` —
  the provider channel, its method table and the `is_login` patch.
- `archived/decoded/smali_classes2/com/mimikko/{user,servant}/provider/*.smali` — the
  two `call()` dispatch tables.
- `archived/decoded/AndroidManifest.xml:69,142,215,283,288,305` — the six provider
  declarations and their permissions.
- `archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali:1151,1448-1531,2864,3124-3225,3423,4711-4725`,
  `smali_classes2/com/mimikko/servant/function/appearance/b.smali:469,533`,
  `smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali:2592`,
  `smali/com/mimikko/user/function/main/a.smali:120,190,817,825`,
  `smali_classes2/com/mimikko/user/function/main/a$4.smali:134`,
  `smali_classes2/com/mimikko/user/function/main/UserCenterActivity.smali:480`,
  `smali/def/bma.smali:135-246,205,402-409,1758,1812` — the 13 patch sites.
- `archived/decoded/smali/**` and `smali_classes2/**` — the H5 URL constants in
  `WebShopActivity`, `SignActivity`, `WallpaperListActivity`, `DailyShareActivity`,
  `CheckInRuleView` and `LauncherDefine`, re-located this pass.
- `data/contracts/retrofit-endpoints.json`, `data/contracts/endpoint-coverage.md`,
  `data/contracts/servant-beans.md`, `data/contracts/status-constants.md` — the
  contracts compared against.
- `data/mappings/symbols/network.json` — recovered names for the classes and methods
  cited above.
- `docs/architecture/network-and-protocols.md` §3, §4.1, §6, §8;
  `docs/research/offline-feasibility.md` §2, §3, §7 — the material this pass extends or
  corrects.
- code index: `<local>/index/mimikko-index.sqlite`, queried through
  `tools/analysis/code-index.py stats|sql|strings|callers`.
