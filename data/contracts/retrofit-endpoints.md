# Retrofit endpoint inventory

Every HTTP interface in the archived v19 build, read out of the Retrofit 2
annotations in the bytecode (`archived/decoded/smali_classes3/def/*.smali`), not
out of the decompiler. The previous inventory file
`<local>/historical/research/network/legacy/retrofit_endpoints.txt` is 0 bytes, so this replaces it.

## Summary

| Measure | Value |
| --- | --- |
| Interface classes | 9 |
| Methods carrying an HTTP-method annotation | 116 |
| `@GET` | 69 |
| `@POST` | 47 |
| Methods with a literal path | 114 |
| Distinct path strings | 109 |
| Distinct paths under `client/` | 102 |
| Methods taking the URL from `@Url` (no literal path) | 2 |

The prior claim was "195 annotation values / 109 real paths / 102 under `client/*`".
The two path counts reproduce exactly (109 and 102). The 195 is not reproducible
from any count I can construct: the build contains 116 HTTP-method annotations and
109 distinct paths. Treat the 195 as superseded.

## Base URLs

Both are `Retrofit.Builder.baseUrl(...)` literals in
`archived/decoded/smali/com/mimikko/common/network/a.smali` (`.source "HttpsUtils.java"`),
selected by the `bIT` environment flag in `archived/decoded/smali_classes3/def/ath.smali`
(`.source "Keys.java"`):

| Mode | Base URL | Line |
| --- | --- | --- |
| Production | `https://api1.mimikko.cn/` | `a.smali:340` |
| Test | `http://test.api1.mimikko.cn/` | `a.smali:335` |

Paths in the tables below are relative to that base unless they start with `/`.
The `apiclient/` and `booklet/` prefixes resolve on the same base and are kept
verbatim.

## Endpoints by interface

`Method` is the obfuscated Java method name, which is what you grep for in smali.
`Params` lists the annotated parameters in declaration order.

### `def/awc` (original name `CheckInService`)

`archived/decoded/smali_classes3/def/awc.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `client/Game/GetGamesByMonth` | `d` | Query(date), Query(startIndex), Query(count) | Cache-Control: public, max-age=1800; token: none |
| GET | `client/RewardRuleInfo/GetSignInformation` | `acV` | - | Cache-Control: no-cache |
| POST | `client/RewardRuleInfo/SignAndSignInformationV2` | `fz` | Field(servantId) | Cache-Control: no-cache |
| GET | `client/RewardRuleInfo/SignAndSignInformationV2/{userName}` | `fy` | Path(userName) | Cache-Control: no-cache |
| GET | `client/RewardRuleInfo/SignAndSignInformationV3` | `acS` | - | Cache-Control: no-cache |
| GET | `client/ban/getManyToday` | `acX` | - | Cache-Control: public, max-age=1800; token: none |
| GET | `client/dailysignin/log/{days}/{startTime}` | `k` | Path(startTime), Path(days) | Cache-Control: no-cache |
| GET | `client/love/GetSharingInfomation` | `acW` | - | Cache-Control: no-cache |
| GET | `client/love/getcanresigntimes` | `acT` | - | Cache-Control: no-cache |
| GET | `client/love/getsignoperation` | `acU` | - | Cache-Control: no-cache |
| POST | `client/love/resign` | `a` | Body(p1), Query(servantId) | Cache-Control: no-cache |
| POST | `client/love/resign` | `e` | Body(p1), Query(servantId) | Cache-Control: no-cache |
| POST | `client/love/share` | `fA` | Field(servantId) | Cache-Control: no-cache |
| GET | `client/user/GetUserSignedInformation` | `fx` | Query(servantId) | Cache-Control: no-cache |

### `def/axa` (original name `HelpService`)

`archived/decoded/smali_classes3/def/axa.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `client/HelpEntry/GetHelpEntriesByTypeId` | `e` | Query(helpEntryTypeId), Query(startIndex), Query(count) | Content-Type: application/json; Accept: application/json; Cache-Control: public, max-age=600; token: none |
| GET | `client/HelpEntry/GetHelpEntryIsCommon` | `bk` | Query(startIndex), Query(count) | Content-Type: application/json; Accept: application/json; Cache-Control: public, max-age=600; token: none |
| GET | `client/HelpEntry/GetHelpEntryTypeIsCommon` | `bj` | Query(startIndex), Query(count) | Content-Type: application/json; Accept: application/json; Cache-Control: public, max-age=600; token: none |
| GET | `client/HelpEntry/GetIntroduction` | `aec` | - | Content-Type: application/json; Accept: application/json; Cache-Control: public, max-age=600; token: none |

### `def/axr` (original name `BuyService`)

`archived/decoded/smali_classes3/def/axr.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `client/Commodity/BuyCommodity` | `b` | Query(commodityId), Query(channel), Query(type), Query(num) | Cache-Control: public, no-cache |
| GET | `client/Commodity/BuyVip` | `a` | Query(vipPriceId), Query(channel), Query(type), Query(num) | Cache-Control: public, no-cache |

### `def/axy` (original name `NewsCenterService`)

`archived/decoded/smali_classes3/def/axy.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `booklet/daily_buzz/articles/latest` | `ahO` | - | Cache-Control: public, max-age=600; token: none |
| GET | `client/News/GetDayRecommends` | `bp` | Query(startIndex), Query(count) | Cache-Control: public, max-age=600; token: none |
| GET | `client/News/GetLastedDayRecommend` | `ahN` | - | Cache-Control: public, max-age=600; token: none |
| GET | `client/News/GetNewsByDate` | `a` | Query(newsType), Query(startIndex), Query(count), Query(isChoiceness) | Cache-Control: public, max-age=600; token: none |
| GET | `client/News/GetNewsByFuzzyKey` | `c` | Query(key), Query(fuzzy), Query(startIndex), Query(count) | Cache-Control: public, max-age=600; token: none |
| GET | `client/News/GetNewsTypes` | `bo` | Query(startIndex), Query(count) | Cache-Control: public, max-age=86400; token: none |

### `def/bal` (original name `BanService`)

`archived/decoded/smali_classes3/def/bal.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `client/ban/GetBangumiHotKeywords` | `bz` | Query(startIndex), Query(count) | Cache-Control: public, max-age=1800; token: none |
| POST | `client/ban/GetBangumiListByIds` | `aQ` | Body(p1) | Cache-Control: public, max-age=1800 |
| GET | `client/ban/GetBangumisByFuzzyKey` | `f` | Query(key), Query(startIndex), Query(count) | Cache-Control: public, max-age=1800; token: none |
| GET | `client/ban/getManyToday` | `acX` | - | Cache-Control: public, max-age=1800; token: none |

### `def/bjx` (original name `WeatherService`)

`archived/decoded/smali_classes3/def/bjx.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `client/weather/get` | `iB` | Query(city) | Cache-Control: public, max-age=1800 |
| GET | `client/weather/getCityWeatherUrl` | `iC` | Query(city) | Cache-Control: public, max-age=1800; token: none |
| GET | `client/weather/threedaysweather` | `iE` | Query(city) | Cache-Control: public, max-age=1800; Content-Type: application/json;charset=UTF-8; token: none |
| GET | `(from @Url)` | `iD` | Url(p1), Url(dynamic) | Cache-Control: public, max-age=100; token: none |
| GET | `(from @Url)` | `iF` | Url(p1), Url(dynamic) | Cache-Control: public, max-age=100; token: none |

### `def/bky` (original name `ServantService`)

`archived/decoded/smali_classes3/def/bky.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `apiclient/skin/info` | `jF` | Query(appearanceId) | Cache-Control: no-cache |
| GET | `client/Commodity/GetUserOwnCommodityByServantId` | `b` | Query(servantId), Query(language), Query(servantLevel), Query(version) | Cache-Control: no-cache |
| GET | `client/Download/GetServant` | `jD` | Query(servantId) | Cache-Control: no-cache |
| GET | `client/Download/GetServantPackageNickname` | `jB` | Query(servantPackageId) | Cache-Control: no-cache |
| GET | `client/Download/GetServantPackageOnlySound` | `F` | Query(servantPackageId), Query(version) | Cache-Control: no-cache |
| GET | `client/RewardRuleInfo/GetSignInformation` | `acV` | - | Cache-Control: no-cache |
| GET | `client/Servant/GetIsOpenServantTools` | `ayq` | - | Cache-Control: no-cache |
| GET | `client/Servant/GetServantList?startIndex=0&count=12` | `ayp` | - | Cache-Control: no-cache |
| GET | `client/Servant/SetDefaultServant` | `jC` | Query(servantId) | Cache-Control: no-cache |
| GET | `client/Servant/VerifyFileByLevel` | `a` | Query(servantId), Query(level), Query(language), Query(version) | Cache-Control: no-cache |
| GET | `client/Servant/VerifyFileByNickname` | `k` | Query(assistNicknameId), Query(version), Query(level) | Cache-Control: no-cache |
| GET | `client/Servant/languages` | `jE` | Query(servantId) | Cache-Control: no-cache |
| GET | `client/love/ExchangeReward` | `jz` | Query(servantId) | Cache-Control: no-cache |
| GET | `client/love/GetUserServantInstance` | `jy` | Query(servantId) | Cache-Control: no-cache |
| POST | `client/love/share` | `fA` | Field(servantId) | Cache-Control: no-cache |
| POST | `client/love/sign` | `jA` | Field(servantId) | Cache-Control: no-cache |
| GET | `client/user/servantStatus` | `jx` | Query(servantId) | Cache-Control: no-cache |

### `def/blo` (original name `UserService`)

`archived/decoded/smali_classes3/def/blo.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| POST | `/apiclient/suggestion/add` | `a` | Field(attachList), Field(content), Field(email), Field(phoneNumber), Field(qqNumber), Field(type) | Cache-Control: no-cache |
| GET | `/apiclient/suggestion/suggestions` | `cg` | Query(page), Query(size) | Cache-Control: no-cache |
| GET | `/apiclient/suggestion/{issuedId}` | `pp` | Path(issuedId) | Cache-Control: no-cache |
| POST | `apiclient/suggestion/comment/add` | `a` | Field(attachList), Field(body), Field(issueIid) | Cache-Control: no-cache |
| GET | `apiclient/suggestion/comment/{issuedId}` | `pq` | Path(issuedId) | Cache-Control: no-cache |
| POST | `client/Exchange/Exchange` | `lv` | Query(exchangeItemId) | Cache-Control: no-cache |
| GET | `client/Exchange/GetExchangeItems` | `cf` | Query(startIndex), Query(count) | Cache-Control: no-cache |
| GET | `client/Exchange/GetUserExchange` | `aCE` | - | Cache-Control: no-cache |
| GET | `client/InvitationCode/GetCanGetInvitaionCodeCounts` | `ls` | Query(invitationCodeEnum) | Cache-Control: public, no-cache |
| GET | `client/InvitationCode/GetInvitationCode` | `lt` | Query(invitationCodeEnum) | Cache-Control: public, no-cache |
| GET | `client/News/GetLastedDayRecommend` | `aCH` | - | Cache-Control: no-cache |
| POST | `client/Servant/UploadOss` | `a` | Part(p1), Query(uploadFileds) | Cache-Control: no-cache |
| POST | `client/mission/ExchangeMissions` | `lw` | Field(missionId) | Cache-Control: no-cache |
| GET | `client/mission/GetUserMissionsGroupByTypeId` | `a` | Query(missionTypeId), Query(startIndex), Query(count), Query(isCompeleted) | Cache-Control: public, no-cache |
| GET | `client/mission/GetUserUnionRechargeMissions` | `aCF` | - | Cache-Control: no-cache |
| POST | `client/roll/RollReward` | `aCI` | - | Cache-Control: no-cache |
| GET | `client/upload/auth` | `aCL` | - | Cache-Control: no-cache |
| POST | `client/upload/update` | `c` | Field(themeTypeId), Field(pellucidity), Field(fuzziness), Field(themeColor), Field(imageUrl) | Cache-Control: no-cache |
| POST | `client/user/BindWithEmail` | `aq` | Field(email), Field(code) | Cache-Control: no-cache |
| POST | `client/user/BindWithOauth` | `k` | Field(type), Field(openId), Field(access_token) | Cache-Control: no-cache |
| POST | `client/user/BindWithPhoneNumber` | `ap` | Field(phoneNumber), Field(code) | Cache-Control: no-cache |
| GET | `client/user/GetTitleByUserId` | `ce` | Query(startIndex), Query(count) | Cache-Control: public, no-cache |
| GET | `client/user/GetUserIsVipByUserId` | `aCC` | - | Cache-Control: public, no-cache |
| GET | `client/user/GetUserOwnInformation` | `aCD` | - | Cache-Control: public, no-cache |
| GET | `client/user/GetUserVipByUserId` | `aCB` | - | Cache-Control: public, no-cache |
| GET | `client/user/GetUserVipInfo` | `aCJ` | - | Cache-Control: no-cache |
| POST | `client/user/LoginWithOauth` | `e` | Body(p1) | Cache-Control: no-cache |
| POST | `client/user/LoginWithPayload` | `d` | Body(p1) | Content-Type: application/json; Accept: application/json; Cache-Control: no-cache |
| POST | `client/user/ModifyPassword` | `ao` | Field(oldpasswordhash), Field(password) | Cache-Control: no-cache |
| POST | `client/user/ModifyUserName` | `lu` | Field(userName) | Cache-Control: public, no-cache |
| POST | `client/user/RegisterByEmailWithUserName` | `b` | Body(p1) | Content-Type: application/json; Accept: application/json; Cache-Control: no-cache |
| POST | `client/user/RegisterByOauth` | `c` | Body(p1) | Cache-Control: no-cache |
| POST | `client/user/RegisterByPhoneWithUserName` | `a` | Body(p1) | Content-Type: application/json; Accept: application/json; Cache-Control: no-cache |
| POST | `client/user/ResetPasswordWithEmail` | `j` | Field(email), Field(code), Field(password) | Cache-Control: no-cache |
| POST | `client/user/ResetPasswordWithPhone` | `i` | Field(phone), Field(code), Field(password) | Cache-Control: no-cache |
| POST | `client/user/UnbindEmailWithEmail` | `au` | Field(email), Field(code) | Cache-Control: no-cache |
| POST | `client/user/UnbindEmailWithPhoneNumber` | `as` | Field(phoneNumber), Field(code) | Cache-Control: no-cache |
| POST | `client/user/UnbindOauthWithEmail` | `f` | Field(type), Field(email), Field(code) | Cache-Control: no-cache |
| POST | `client/user/UnbindOauthWithPhoneNumber` | `e` | Field(type), Field(phoneNumber), Field(code) | Cache-Control: no-cache |
| POST | `client/user/UnbindPhoneNumberWithEmail` | `at` | Field(email), Field(code) | Cache-Control: no-cache |
| POST | `client/user/UnbindPhoneNumberWithPhoneNumber` | `ar` | Field(phoneNumber), Field(code) | Cache-Control: no-cache |
| POST | `client/user/UpUserVipLevel` | `aCK` | - | Cache-Control: no-cache |
| POST | `client/user/UpdateUserInformation` | `f` | Body(p1) | Cache-Control: public, no-cache |
| POST | `client/user/UpdateUserOwnInformation` | `g` | Body(p1) | Cache-Control: public, no-cache |
| POST | `client/user/UploadUserActor` | `a` | Part(p1), Query(fileName), Query(isUpload) | Cache-Control: no-cache |
| POST | `client/user/emailIdVerify` | `lp` | Field(email) | Cache-Control: no-cache |
| GET | `client/user/getUserExpInfo` | `aCG` | - | Cache-Control: public, no-cache |
| POST | `client/user/rebindEmail` | `l` | Field(newEmail), Field(email), Field(code) | Cache-Control: no-cache |
| POST | `client/user/rebindPhoneWithValidation` | `m` | Field(newPhone), Field(phoneNumber), Field(code) | Cache-Control: no-cache |
| POST | `client/user/rebindemailIdVerify` | `lr` | Field(email) | Cache-Control: no-cache |
| POST | `client/user/rebindsmsIdVerify` | `ln` | Field(phone) | Cache-Control: no-cache |
| POST | `client/user/signinVerify` | `lo` | Field(email) | Cache-Control: no-cache |
| POST | `client/user/smsIdVerify` | `ll` | Field(phone) | Cache-Control: no-cache |
| POST | `client/user/smsPasswordVerify` | `lm` | Field(phone) | Cache-Control: no-cache |
| POST | `client/user/smsSigninVerify` | `lk` | Field(phone) | Cache-Control: no-cache |
| POST | `client/user/verify` | `lq` | Field(email) | Cache-Control: no-cache |

### `def/bmi` (original name `WallpaperService`)

`archived/decoded/smali_classes3/def/bmi.smali`

| Verb | Path | Method | Params | Headers |
| --- | --- | --- | --- | --- |
| GET | `client/wallpaperCategoryV2/GetAllWallpaperCategories` | `t` | Query(order), Query(startIndex), Query(count), Query(collectionCount) | Cache-Control: public, max-age=3600; token: none |
| GET | `client/wallpaperCategoryV2/GetWallpaperCategories` | `a` | Query(order), Query(startIndex), Query(count), Query(IsSpecial) | Cache-Control: public, max-age=3600; token: none |
| GET | `client/wallpaperCollectionV2/GetAllWallpaperCollections` | `w` | Query(order), Query(startIndex), Query(count) | Cache-Control: public, max-age=3600; token: none |
| GET | `client/wallpaperCollectionV2/GetHotKeywordsList` | `bz` | Query(startIndex), Query(count) | Cache-Control: public, max-age=3600; token: none |
| GET | `client/wallpaperCollectionV2/GetWallpaperCollectionsByCategoryId` | `h` | Query(categoryId), Query(order), Query(startIndex), Query(count) | Cache-Control: public, max-age=3600; token: none |
| POST | `client/wallpaperCollectionV2/GetWallpaperCollectionsByTags` | `a` | Body(p1), Query(order), Query(startIndex), Query(count) | Cache-Control: public, max-age=3600; token: none |
| GET | `client/wallpaperV2/GetWallpapersByCategoryId` | `g` | Query(categoryId), Query(order), Query(startIndex), Query(count) | Cache-Control: public, max-age=3600; token: none |
| GET | `client/wallpaperV2/GetWallpapersByCollectionId` | `f` | Query(collectionId), Query(order), Query(startIndex), Query(count) | Cache-Control: public, max-age=3600; token: none |

## Minimum viable set for an offline replacement server

These are the calls the assistant page, the appearance page and the exchange
page make before anything is displayed. Serving them with correct bodies is the
smallest set that makes those three screens work:

| Verb | Path | Interface | Method |
| --- | --- | --- | --- |
| GET | `client/love/GetUserServantInstance` | `def/bky` | `jy` |
| GET | `client/Servant/languages` | `def/bky` | `jE` |
| GET | `client/Servant/VerifyFileByLevel` | `def/bky` | `a` |
| GET | `client/Servant/VerifyFileByNickname` | `def/bky` | `k` |
| GET | `client/Exchange/GetExchangeItems` | `def/blo` | `cf` |
| POST | `client/Exchange/Exchange` | `def/blo` | `lv` |
| GET | `client/user/GetUserOwnInformation` | `def/blo` | `aCD` |
| GET | `client/user/GetUserIsVipByUserId` | `def/blo` | `aCC` |

All eight exist in the build and are listed above with their real signatures.

## Notes and limits

- Every interface lives in `smali_classes3/def/`, i.e. all nine API interfaces are
  obfuscated. The recovered names come from `data/mappings/class-name-map.json`.
- `def/blo` (`UserService`) carries 56 of the 116 annotations, more than the other
  eight interfaces combined.
- The response envelope is `com.mimikko.common.bean.d` (`.source "HttpResult.java"`)
  with fields `body`, `code`, `msg`; see `servant-beans.md`.
- The gRPC / protobuf surface of the *newer* 4.4.x line is a different protocol and
  is not covered here; the material for it is
  `<local>/historical/research/network/modern/新版_grpc端点.txt` and `新版_proto.txt`, and it is
  reported, not verified.
## Sources

- `archived/decoded/smali_classes3/def/{blo,bky,awc,bmi,axy,bjx,axa,bal,axr}.smali`
- `archived/decoded/smali/com/mimikko/common/network/a.smali`,
  `archived/decoded/smali_classes3/def/ath.smali`
- `data/mappings/class-name-map.json`
- `<local>/historical/research/network/legacy/retrofit_endpoints.txt` (0 bytes, replaced by this file)
- `<local>/historical/research/network/modern/新版_grpc端点.txt`, `<local>/historical/research/network/modern/新版_proto.txt`
