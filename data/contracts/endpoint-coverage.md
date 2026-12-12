# Endpoint coverage: measured code versus recorded contract

A re-derivation of the whole Retrofit surface from the frozen smali, compared
record by record against `retrofit-endpoints.json`. This file records the
difference list; it does not restate the contract.

Pass date: 2026-12-12. Evidence tags per SPEC §5. Every number below was measured
this pass from `archived/decoded/**` and from the code index
(`<local>/index/mimikko-index.sqlite`); none was copied from an earlier
document.

## 1. Result

| Question | Answer |
|---|---|
| Endpoints present in code | **116** `[verified]` |
| Endpoints recorded in `retrofit-endpoints.json` | **116** `[verified]` |
| Records matching on every compared attribute | **116** `[verified]` |
| Endpoints present in code but missing from the contract | **0** `[verified]` |
| Endpoints recorded in the contract but absent from the code | **0** `[verified]` |
| Endpoints renamed or moved since the contract was written | **0** `[verified]` |

There is nothing to add, remove or rename. `retrofit-endpoints.json` was **not**
modified by this pass; §7 gives the reason.

## 2. How the re-derivation was done

The contract was not consulted while extracting. Extraction walked every `.smali`
file under `archived/decoded/smali*/` and rebuilt each method's annotation set from
the `.annotation runtime Lretrofit2/http/…;` blocks — the same bytecode route
`retrofit2.ServiceMethod$Builder` uses at runtime. The comparison key was the full
method identity, `owner + name + parameter descriptor`, not the name alone, because
five interface method names occur more than once (`UserService.a` six times,
`UserService.c`/`e`/`f` twice each, `WallpaperService.a` twice) and a name-only key
silently collapses those overloads. `[verified]`

A whole-tree scan for `Lretrofit2/http/` returns 35 files: 24 of them are the
annotation definitions themselves plus the two Retrofit engine classes, and the
remaining **9** are the service interfaces. No tenth interface exists anywhere in
the tree. `[verified]`

## 3. Attribute-by-attribute comparison

| Attribute | Records compared | Mismatches |
|---|---|---|
| HTTP verb (`@GET` / `@POST`) | 116 | 0 |
| Path literal | 116 | 0 |
| `dynamic_url` (no literal path, takes `@Url`) | 116 | 0 |
| Parameter annotations — kind, parameter register and value | 189 parameter annotations | 0 |
| `@Headers` value lists | 158 header lines in 116 records | 0 |
| `@FormUrlEncoded` presence | 116 | 0 |
| `@Multipart` presence | 116 | 0 |
| `method` name | 116 | 0 |
| `signature` (parameter descriptor and return type) | 116 | 0 |

`[verified]`

## 4. Re-derived counts against the contract's own `counts` block

| Measure | Re-derived | Contract | Agree |
|---|---|---|---|
| HTTP-method annotations | 116 | 116 | yes |
| `GET` | 69 | 69 | yes |
| `POST` | 47 | 47 | yes |
| Literal-path methods | 114 | 114 | yes |
| Distinct paths | 109 | 109 | yes |
| Distinct paths under `client/` | 102 | 102 | yes |
| Methods with no literal path (`@Url`) | 2 | 2 | yes |
| Interface classes | 9 | 9 | yes |

`[verified]`

Measures the contract does not carry, derived here: 189 parameter annotations in
total (`@Query` 106, `@Field` 63, `@Body` 11, `@Path` 5, `@Url` 2, `@Part` 2), 24
methods with no parameter at all, 31 `@FormUrlEncoded` methods, 2 `@Multipart`
methods, and 11 distinct `@Headers` strings. `[verified]`

## 5. Interface inventory

| Obfuscated | `.source` | Annotations | Smali |
|---|---|---|---|
| `def/blo` | `UserService.java` | 56 | `smali_classes3/def/blo.smali` |
| `def/bky` | `ServantService.java` | 17 | `smali_classes3/def/bky.smali` |
| `def/awc` | `CheckInService.java` | 14 | `smali_classes3/def/awc.smali` |
| `def/bmi` | `WallpaperService.java` | 8 | `smali_classes3/def/bmi.smali` |
| `def/axy` | `NewsCenterService.java` | 6 | `smali_classes3/def/axy.smali` |
| `def/bjx` | `WeatherService.java` | 5 | `smali_classes3/def/bjx.smali` |
| `def/axa` | `HelpService.java` | 4 | `smali_classes3/def/axa.smali` |
| `def/bal` | `BanService.java` | 4 | `smali_classes3/def/bal.smali` |
| `def/axr` | `BuyService.java` | 2 | `smali_classes3/def/axr.smali` |

`[verified]`. The `.source` line is the only naming authority; the recovered names
in `data/mappings/symbols/network.json` come from it.

## 6. The response body shape, which the contract does not record

`retrofit-endpoints.json` records the request side completely and the response side
only as `signature`. The `body` type of `HttpResult<T>` is carried by the
`dalvik.annotation.Signature` attribute, not by the plain descriptor, so it is
recoverable but absent from the contract. It matters, because the envelope is up to
three layers deep and a replacement server must emit the right middle layer.
`[verified]`

| `body` shape | JSON the server must put inside `body` | Endpoints |
|---|---|---|
| `T`, the bean directly | the bean object | 58 |
| `HttpResponseV2<T>` | `{"Value": <T>}` | 31 |
| `PagedDataSet<T>` | `{"total": <long>, "page": <long>, "rows": [<T>, ...]}` | 24 |
| `List<T>` | a JSON array | 3 |

`[verified]`. The outer wrapper is `HttpResult` on all 116:
`{"code": <int>, "msg": <string>, "body": <...>}`.

The distinction is load-bearing and easy to get wrong:
`client/love/GetUserServantInstance` and `client/love/ExchangeReward` return the
servant bean **directly**, while most of `UserService` and `CheckInService` wrap the
same kind of data one level deeper in `{"Value": ...}`. A canned response that puts
the bean one layer off produces a `null` body with no exception, exactly like a dead
server. `[inferred]`

### Full table

Every endpoint, the verb, the path, the obfuscated interface method that declares
it, and the type the client will try to deserialise `body` into. Paths are verbatim
from the annotation, including the two that carry no path at all.

| Service | Verb | Path | Method | Response `body` type |
|---|---|---|---|---|
| `UserService` | POST | `/apiclient/suggestion/add` | `a` | `java/lang/Void` |
| `UserService` | GET | `/apiclient/suggestion/suggestions` | `cg` | `user/function/feedback/list/b<user/function/feedback/list/a>` |
| `UserService` | GET | `/apiclient/suggestion/{issuedId}` | `pp` | `def/blj` |
| `UserService` | POST | `apiclient/suggestion/comment/add` | `a` | `java/lang/Void` |
| `UserService` | GET | `apiclient/suggestion/comment/{issuedId}` | `pq` | `List<def/blh>` |
| `UserService` | POST | `client/Exchange/Exchange` | `lv` | `HttpResponseV2<user/beans/InviteExchangeResponse>` |
| `UserService` | GET | `client/Exchange/GetExchangeItems` | `cf` | `PagedDataSet<user/beans/InviteExchangeItem>` |
| `UserService` | GET | `client/Exchange/GetUserExchange` | `aCE` | `HttpResponseV2<user/beans/UserInvitationExchange>` |
| `UserService` | GET | `client/InvitationCode/GetCanGetInvitaionCodeCounts` | `ls` | `HttpResponseV2<java/lang/Integer>` |
| `UserService` | GET | `client/InvitationCode/GetInvitationCode` | `lt` | `HttpResponseV2<user/beans/InvitationCode>` |
| `UserService` | GET | `client/News/GetLastedDayRecommend` | `aCH` | `HttpResponseV2<def/blk>` |
| `UserService` | POST | `client/Servant/UploadOss` | `a` | `HttpResponseV2<java/lang/String>` |
| `UserService` | POST | `client/mission/ExchangeMissions` | `lw` | `HttpResponseV2<user/beans/AwardExchangeModel>` |
| `UserService` | GET | `client/mission/GetUserMissionsGroupByTypeId` | `a` | `PagedDataSet<user/function/task/d>` |
| `UserService` | GET | `client/mission/GetUserUnionRechargeMissions` | `aCF` | `user/function/award/d` |
| `UserService` | POST | `client/roll/RollReward` | `aCI` | `HttpResponseV2<def/bll>` |
| `UserService` | GET | `client/upload/auth` | `aCL` | `user/beans/OSSBean` |
| `UserService` | POST | `client/upload/update` | `c` | `HttpResponseV2<user/beans/UserInformation>` |
| `UserService` | POST | `client/user/BindWithEmail` | `aq` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/BindWithOauth` | `k` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/BindWithPhoneNumber` | `ap` | `user/beans/models/UserEntity` |
| `UserService` | GET | `client/user/GetTitleByUserId` | `ce` | `PagedDataSet<user/beans/UserTitle>` |
| `UserService` | GET | `client/user/GetUserIsVipByUserId` | `aCC` | `HttpResponseV2<java/lang/Boolean>` |
| `UserService` | GET | `client/user/GetUserOwnInformation` | `aCD` | `HttpResponseV2<user/beans/UserInformation>` |
| `UserService` | GET | `client/user/GetUserVipByUserId` | `aCB` | `HttpResponseV2<user/beans/UserVipSampleInfo>` |
| `UserService` | GET | `client/user/GetUserVipInfo` | `aCJ` | `user/beans/UserVipInfoBean` |
| `UserService` | POST | `client/user/LoginWithOauth` | `e` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/LoginWithPayload` | `d` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/ModifyPassword` | `ao` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/ModifyUserName` | `lu` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/RegisterByEmailWithUserName` | `b` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/RegisterByOauth` | `c` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/RegisterByPhoneWithUserName` | `a` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/ResetPasswordWithEmail` | `j` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/ResetPasswordWithPhone` | `i` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/UnbindEmailWithEmail` | `au` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/UnbindEmailWithPhoneNumber` | `as` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/UnbindOauthWithEmail` | `f` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/UnbindOauthWithPhoneNumber` | `e` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/UnbindPhoneNumberWithEmail` | `at` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/UnbindPhoneNumberWithPhoneNumber` | `ar` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/UpUserVipLevel` | `aCK` | `HttpResponseV2<java/lang/Boolean>` |
| `UserService` | POST | `client/user/UpdateUserInformation` | `f` | `HttpResponseV2<user/beans/UpdateUserInfo>` |
| `UserService` | POST | `client/user/UpdateUserOwnInformation` | `g` | `HttpResponseV2<user/beans/UserInformation>` |
| `UserService` | POST | `client/user/UploadUserActor` | `a` | `HttpResponseV2<user/beans/UserInformation>` |
| `UserService` | POST | `client/user/emailIdVerify` | `lp` | `java/lang/Void` |
| `UserService` | GET | `client/user/getUserExpInfo` | `aCG` | `user/function/task/UserInfoModel` |
| `UserService` | POST | `client/user/rebindEmail` | `l` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/rebindPhoneWithValidation` | `m` | `user/beans/models/UserEntity` |
| `UserService` | POST | `client/user/rebindemailIdVerify` | `lr` | `java/lang/Void` |
| `UserService` | POST | `client/user/rebindsmsIdVerify` | `ln` | `java/lang/Void` |
| `UserService` | POST | `client/user/signinVerify` | `lo` | `java/lang/Void` |
| `UserService` | POST | `client/user/smsIdVerify` | `ll` | `java/lang/Void` |
| `UserService` | POST | `client/user/smsPasswordVerify` | `lm` | `java/lang/Void` |
| `UserService` | POST | `client/user/smsSigninVerify` | `lk` | `java/lang/Void` |
| `UserService` | POST | `client/user/verify` | `lq` | `java/lang/Void` |
| `ServantService` | GET | `apiclient/skin/info` | `jF` | `servant/beans/VerifyAppearanceResponse` |
| `ServantService` | GET | `client/Commodity/GetUserOwnCommodityByServantId` | `b` | `PagedDataSet<servant/beans/ServantProduct>` |
| `ServantService` | GET | `client/Download/GetServant` | `jD` | `HttpResponseV2<java/lang/String>` |
| `ServantService` | GET | `client/Download/GetServantPackageNickname` | `jB` | `HttpResponseV2<common/bean/e>` |
| `ServantService` | GET | `client/Download/GetServantPackageOnlySound` | `F` | `HttpResponseV2<common/bean/e>` |
| `ServantService` | GET | `client/RewardRuleInfo/GetSignInformation` | `acV` | `servant/beans/SignInformation` |
| `ServantService` | GET | `client/Servant/GetIsOpenServantTools` | `ayq` | `HttpResponseV2<java/lang/Boolean>` |
| `ServantService` | GET | `client/Servant/GetServantList?startIndex=0&count=12` | `ayp` | `servant/beans/ItemPage<servant/beans/ServantItemModel>` |
| `ServantService` | GET | `client/Servant/SetDefaultServant` | `jC` | `HttpResponseV2<servant/beans/ServantItemModel>` |
| `ServantService` | GET | `client/Servant/VerifyFileByLevel` | `a` | `HttpResponseV2<servant/beans/PackageInfo>` |
| `ServantService` | GET | `client/Servant/VerifyFileByNickname` | `k` | `HttpResponseV2<servant/beans/PackageInfo>` |
| `ServantService` | GET | `client/Servant/languages` | `jE` | `HttpResponseV2<java/util/List<servant/beans/PackageInfo;>>` |
| `ServantService` | GET | `client/love/ExchangeReward` | `jz` | `servant/beans/RewardInfo` |
| `ServantService` | GET | `client/love/GetUserServantInstance` | `jy` | `servant/beans/RewardInfo` |
| `ServantService` | POST | `client/love/share` | `fA` | `HttpResponseV2<java/lang/Integer>` |
| `ServantService` | POST | `client/love/sign` | `jA` | `servant/beans/ServantStatus` |
| `ServantService` | GET | `client/user/servantStatus` | `jx` | `servant/beans/ServantStatus` |
| `CheckInService` | GET | `client/Game/GetGamesByMonth` | `d` | `PagedDataSet<mimikkoui/feature_checkin/beans/GamesInformation>` |
| `CheckInService` | GET | `client/RewardRuleInfo/GetSignInformation` | `acV` | `mimikkoui/feature_checkin/beans/SignInformation` |
| `CheckInService` | POST | `client/RewardRuleInfo/SignAndSignInformationV2` | `fz` | `mimikkoui/feature_checkin/beans/SignInformation` |
| `CheckInService` | GET | `client/RewardRuleInfo/SignAndSignInformationV2/{userName}` | `fy` | `mimikkoui/feature_checkin/beans/SignInformation` |
| `CheckInService` | GET | `client/RewardRuleInfo/SignAndSignInformationV3` | `acS` | `mimikkoui/feature_checkin/beans/SignInformation` |
| `CheckInService` | GET | `client/ban/getManyToday` | `acX` | `PagedDataSet<common/bean/a>` |
| `CheckInService` | GET | `client/dailysignin/log/{days}/{startTime}` | `k` | `mimikkoui/feature_checkin/beans/SignRecordWrapper` |
| `CheckInService` | GET | `client/love/GetSharingInfomation` | `acW` | `HttpResponseV2<common/bean/ShareInfo>` |
| `CheckInService` | GET | `client/love/getcanresigntimes` | `acT` | `mimikkoui/feature_checkin/beans/ReSignTimes` |
| `CheckInService` | GET | `client/love/getsignoperation` | `acU` | `PagedDataSet<mimikkoui/feature_checkin/beans/WeekSignStatus>` |
| `CheckInService` | POST | `client/love/resign` | `e` | `PagedDataSet<mimikkoui/feature_checkin/beans/WeekSignStatus>` |
| `CheckInService` | POST | `client/love/resign` | `a` | `PagedDataSet<mimikkoui/feature_checkin/beans/WeekSignStatus>` |
| `CheckInService` | POST | `client/love/share` | `fA` | `HttpResponseV2<java/lang/Integer>` |
| `CheckInService` | GET | `client/user/GetUserSignedInformation` | `fx` | `mimikkoui/feature_checkin/beans/ServantSignStatus` |
| `WallpaperService` | GET | `client/wallpaperCategoryV2/GetAllWallpaperCategories` | `t` | `PagedDataSet<wallpaper/beans/WallpaperCategory>` |
| `WallpaperService` | GET | `client/wallpaperCategoryV2/GetWallpaperCategories` | `a` | `PagedDataSet<wallpaper/beans/WallpaperCategory>` |
| `WallpaperService` | GET | `client/wallpaperCollectionV2/GetAllWallpaperCollections` | `w` | `PagedDataSet<wallpaper/beans/WallpaperCollection>` |
| `WallpaperService` | GET | `client/wallpaperCollectionV2/GetHotKeywordsList` | `bz` | `PagedDataSet<common/bean/b>` |
| `WallpaperService` | GET | `client/wallpaperCollectionV2/GetWallpaperCollectionsByCategoryId` | `h` | `PagedDataSet<wallpaper/beans/WallpaperCollection>` |
| `WallpaperService` | POST | `client/wallpaperCollectionV2/GetWallpaperCollectionsByTags` | `a` | `PagedDataSet<wallpaper/beans/WallpaperCollection>` |
| `WallpaperService` | GET | `client/wallpaperV2/GetWallpapersByCategoryId` | `g` | `PagedDataSet<wallpaper/beans/Wallpaper>` |
| `WallpaperService` | GET | `client/wallpaperV2/GetWallpapersByCollectionId` | `f` | `PagedDataSet<wallpaper/beans/Wallpaper>` |
| `NewsCenterService` | GET | `booklet/daily_buzz/articles/latest` | `ahO` | `List<mimikkoui/information_feature/function/dailyshare/a>` |
| `NewsCenterService` | GET | `client/News/GetDayRecommends` | `bp` | `mimikkoui/information_feature/function/amway/a` |
| `NewsCenterService` | GET | `client/News/GetLastedDayRecommend` | `ahN` | `HttpResponseV2<mimikkoui/information_feature/beans/DailySuggestionModel>` |
| `NewsCenterService` | GET | `client/News/GetNewsByDate` | `a` | `mimikkoui/information_feature/beans/NewsModel` |
| `NewsCenterService` | GET | `client/News/GetNewsByFuzzyKey` | `c` | `mimikkoui/information_feature/beans/NewsModel` |
| `NewsCenterService` | GET | `client/News/GetNewsTypes` | `bo` | `mimikkoui/information_feature/beans/TabModel` |
| `WeatherService` | GET | `client/weather/get` | `iB` | `mimikkoui/weather_widget_feature/beans/Weather` |
| `WeatherService` | GET | `client/weather/getCityWeatherUrl` | `iC` | `java/lang/String` |
| `WeatherService` | GET | `client/weather/threedaysweather` | `iE` | `java/lang/String` |
| `WeatherService` | GET | `<@Url>` | `iD` | `mimikkoui/weather_widget_feature/beans/Weather` |
| `WeatherService` | GET | `<@Url>` | `iF` | `List<mimikkoui/weather_widget_feature/beans/Weather>` |
| `HelpService` | GET | `client/HelpEntry/GetHelpEntriesByTypeId` | `e` | `PagedDataSet<mimikkoui/feature_launcher_settings/beans/HelpModel>` |
| `HelpService` | GET | `client/HelpEntry/GetHelpEntryIsCommon` | `bk` | `PagedDataSet<mimikkoui/feature_launcher_settings/beans/HelpModel>` |
| `HelpService` | GET | `client/HelpEntry/GetHelpEntryTypeIsCommon` | `bj` | `PagedDataSet<mimikkoui/feature_launcher_settings/beans/HelpTypeModel>` |
| `HelpService` | GET | `client/HelpEntry/GetIntroduction` | `aec` | `HttpResponseV2<mimikkoui/feature_launcher_settings/beans/HelpModel>` |
| `BanService` | GET | `client/ban/GetBangumiHotKeywords` | `bz` | `PagedDataSet<common/bean/b>` |
| `BanService` | POST | `client/ban/GetBangumiListByIds` | `aQ` | `PagedDataSet<common/bean/a>` |
| `BanService` | GET | `client/ban/GetBangumisByFuzzyKey` | `f` | `PagedDataSet<common/bean/a>` |
| `BanService` | GET | `client/ban/getManyToday` | `acX` | `PagedDataSet<common/bean/a>` |
| `BuyService` | GET | `client/Commodity/BuyCommodity` | `b` | `HttpResponseV2<com/google/gson/n>` |
| `BuyService` | GET | `client/Commodity/BuyVip` | `a` | `HttpResponseV2<com/google/gson/n>` |

## 7. Why `retrofit-endpoints.json` was not modified

Two candidate changes were considered and both were rejected.

1. **Correction.** There is nothing to correct: all 116 records match on every
   attribute the file carries (§3). Editing a correct file to look busy is the
   failure mode this repository's rules forbid.
2. **Addition.** The response body type of §6 is a real gap, but adding it would
   desynchronise the JSON from `retrofit-endpoints.md` and from
   `data/contracts/README.md`, neither of which this pass is scoped to update. A
   machine table and its prose companion must move together, so the shape is
   recorded here along with the endpoint list that carries it. A later pass that can
   update all three files at once should promote it into the JSON as a
   `response_body` field.

## 8. What this file does not cover

- **Server behaviour.** Paging semantics, cache-header effect, retry rules and which
  codes each endpoint can return are not observable from the client alone.
- **The H5 surface.** The store, wallpaper, announcement, sign-in-rule and
  daily-buzz screens are remote HTML, not Retrofit endpoints; their URL constants
  live elsewhere (see `docs/research/network-data-recovery.md` §6).
- **Non-Retrofit HTTP.** Image loading, OSS uploads and the weather plugin's own
  requests do not go through these interfaces.
- **The modern 4.4.x line.** A different protocol (gRPC over protobuf); no code for
  it is in this repository.

## Sources

- `archived/decoded/smali_classes3/def/{blo,bky,awc,bmi,axy,bjx,axa,bal,axr}.smali`
  — every `Lretrofit2/http/*` annotation and every `dalvik.annotation.Signature`
  attribute, re-read this pass.
- `archived/decoded/smali/com/mimikko/common/bean/{c,d,f,e}.smali` — the envelope
  and the two intermediate wrappers (`Value`; `total`/`page`/`rows`).
- `archived/decoded/smali/com/mimikko/common/network/a.smali:313-404` — Retrofit
  and Gson/RxJava adapter construction.
- `data/contracts/retrofit-endpoints.json` — the contract compared against.
- `data/contracts/retrofit-endpoints.md`, `data/contracts/README.md` — the prose
  companion and the directory conventions.
- `data/mappings/symbols/network.json` — recovered interface names used in §5.
- `docs/research/network-data-recovery.md` — the mechanism behind every claim
  made here.
- code index: `<local>/index/mimikko-index.sqlite`, queried through
  `tools/analysis/code-index.py sql|strings|callers`.
