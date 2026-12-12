# Status and result-code constants

Every numeric status constant in the archived v19 build that a replacement
backend or an offline patch has to reproduce, with the exact place it was read
from. All values below were re-read from the bytecode this pass; values in
earlier notes (`<local>/historical/research/network/legacy/status_consts.txt`, 493 bytes) contained
no numbers at all and could not be used.

## 1. HTTP envelope code

`com.mimikko.common.bean.d` (`.source "HttpResult.java"`) is the response
envelope of every Retrofit call; its `code` field is the server result code.

| Field | Type | Where |
| --- | --- | --- |
| `code` | `int` | `archived/decoded/smali/com/mimikko/common/bean/d.smali` |
| `msg` | `String` | same |
| `body` | `T` | same |

The success value of `code` is **0**. The comparison site is
`BaseObserver.a(HttpResult)` (`com/mimikko/common/network/c.smali`, `.method` at
`:177`), read instruction by instruction:

```
:192  if-nez v0, :cond_0      # v0 = getCode(); code == 0 -> success
      :200  onSuccess(body)   # the body accessor is XB(), not getBody()
      :202  a(true, null)
:212  const/16 v1, 0x193      # 403 -> authentication failure
:216  const/4  v1, 0x6        # 6   -> authentication failure
      AuthInvaildCallback.onCalled()
```

`[verified]`. Two consequences a replacement server has to honour:

- **Two** codes mean "authentication failed", not one: `403` (`0x193`) and `6`. Both
  reach the single registered `AuthInvaildCallback`; every other non-zero code goes to
  `r(code, msg)` and then `ErrorCode.jk(code)`.
- The success value is `0`, **not `200`**. A server that puts `200` in `code` is
  treated as a generic server error. This agrees with `ErrorCode$Error` mapping
  `EMPTY` to `0` (section 2).

## 2. `ErrorCode$Error` - the named server error table

`com.mimikko.common.network.ErrorCode$Error` is an enum whose constructor is
`(String name, int ordinal, int code, String msg)`. It holds **103** error records:
101 declared as enum constants plus two extra `static final` instances
(`UserNameFormatAllNum`, `UserNameContainSensitive`). The `code` integers are what
the server returns in `HttpResult.code`.

Source: `archived/decoded/smali/com/mimikko/common/network/ErrorCode$Error.smali`.
The `Message` column is the prepared user-facing text carried by the record
(`\uXXXX` escapes decoded; quoted as data, not as prose).

| Constant | Code | Message |
| --- | --- | --- |
| `EMPTY` | 0 | - |
| `SYSTEM` | 1 | `系统错误` |
| `IO` | 2 | `系统错误` |
| `APPID` | 3 | `系统错误` |
| `JSON` | 4 | `系统错误` |
| `PARAM` | 5 | `系统错误` |
| `AUTH` | 6 | `您刚刚已经在其他客户端登录了哦( ・ˍ・) (・ˍ・ )请重新登录~` |
| `NO_USER` | 7 | `查无此人( ・ˍ・) (・ˍ・ )` |
| `PASSWORD` | 8 | `密码和设定的不一样哎！Σ (OoO) !!!` |
| `PASSWORD_FORMAT` | 9 | `格式必须是：英文＋数字的组合哦( >ˍ< )` |
| `TOO_MANY_TIMES` | 10 | `阁下的操作过于频繁啦！( >ˍ< )……休息！休息一下~( >ˍ< )` |
| `VERIFY_FAILED` | 11 | `验证码的暗号没有对上哦(・ˍ・ )(・ˍ・ )(・ˍ・ )` |
| `USER_EXISTS` | 12 | `用户已存在了！( >ˍ< )` |
| `PHONE_FORMAT` | 13 | `手机号是……能打call的11位数字的吧( ・ˍ・) (・ˍ・ )` |
| `PHONE_EXISTS` | 14 | `该号码已经注册过其他兽耳桌面账号了呀(・ˍ・)？ ` |
| `OAUTH_FAILED_QQ` | 15 | `QQ拒绝了我们的申请呢( ・ˍ・) (・ˍ・ )请您尝试开启QQ对我们的授权吧(QAQ)` |
| `QQ_EXISTS` | 16 | `该QQ号已经注册过其他兽耳桌面账号了呀(・ˍ・)？ ` |
| `QQ_USER_BINDED` | 17 | `您的账号已经绑定过其他的QQ了呀(・ˍ・)？ ` |
| `OAUTH_FAILED_WX` | 18 | `微信拒绝了我们的申请呢( ・ˍ・) (・ˍ・ )请您尝试开启微信对我们的授权吧(QAQ)` |
| `WX_EXISTS` | 19 | `该微信号已经注册过其他兽耳桌面账号了呀(・ˍ・)？ ` |
| `WX_USER_BINDED` | 20 | `您的账号已经绑定过其他的微信了呀(・ˍ・)？ ` |
| `OAUTH_FAILED_WB` | 21 | `微博拒绝了我们的申请呢( ・ˍ・) (・ˍ・ )请您尝试开启微博对我们的授权吧(QAQ)` |
| `WB_EXISTS` | 22 | `该微博号已经注册过其他兽耳桌面账号了呀(・ˍ・)？ ` |
| `WB_USER_BINDED` | 23 | `您的账号已经绑定过其他的微博了呀(・ˍ・)？ ` |
| `NO_OPTIONAL_BINDED_ID` | 24 | `请您回想一下寄几的“操作”吧( • ‿ • )` |
| `EMAIL_FORMAT` | 25 | `Email的格式有些奇怪哦( ・ˍ・) (・ˍ・ )` |
| `EMAIL_EXISTS` | 26 | `这个Email已经被绑定过了呀(・ˍ・)？ ` |
| `PHONE_NUMBER_MATCH_ERROR` | 27 | `手机号和绑定的不一样哎！Σ (OoO) !!!` |
| `EMAIL_MATCH_ERROR` | 28 | `邮箱和绑定的不一样哎！Σ (OoO) !!!` |
| `BANGUMI_ERROR` | 29 | `您的网络环境不太稳定……所以获取新番失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `CLIENT_VERSION_INFO_ERROR` | 30 | `您的网络环境不太稳定……所以获取版本号失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `SERVANT_INSTANCE_ERROR` | 31 | `您的网络环境不太稳定……所以获取助手状态失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `EXCHANGE_REWARD_ERROR` | 32 | `您的网络环境不太稳定……所以兑换能量值失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `UPDATE_ERROR` | 33 | `您的网络环境不太稳定……所以更新信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `SIGN_ERROR` | 34 | `您的网络环境不太稳定……所以签到失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `REQUEST_CAPTCHAS_ERROR` | 35 | `阁下的获取验证码的操作次数过多……请稍后再试哦！( >ˍ< )` |
| `REGISTER_ERROR` | 36 | `您的网络环境不太稳定……所以注册失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `LOGIN_ERROR` | 37 | `您的网络环境不太稳定……所以登录失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `BIND_ERROR` | 38 | `您的网络环境不太稳定……所以绑定失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `UNBIND_ERROR` | 39 | `您的网络环境不太稳定……所以解绑失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `WEATHER_ERROR` | 40 | `您的网络环境不太稳定……所以获取天气信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `PHONE_USER_BINDED` | 41 | `账号已绑定过手机` |
| `CODE_VERIFY_ERROR` | 42 | `验证码不正确` |
| `NO_BANGUMIS_INFO_BY_DATE` | 44 | `这一天……没有番剧更新呢( ・ˍ・) (・ˍ・ )` |
| `NO_BANGUMI_SUBSCRIBE_INFO` | 45 | `您还没有开始追番呢( ・ˍ・) (・ˍ・ )请点击“追番”二字开启追番之路吧！` |
| `GET_BANGUMI_SUBSCRIBE_INFO_FAILURE` | 46 | `您的网络环境不太稳定……所以获取追番信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `ADD_BANGUMI_SUBSCRIBE_FAILURE` | 47 | `由于添加追番信息的数据过多所以堵车了呢( ・ˍ・) (・ˍ・ )请您稍后再试试吧！` |
| `GET_BANNER_BILLBOARD_FAILURE` | 48 | `您的网络环境不太稳定……所以获取活动信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `GET_BILLBOARD_INFO_FAILURE` | 49 | `您的网络环境不太稳定……所以获取公告板信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `GET_RULE_FAILURE` | 50 | `您的网络环境不太稳定……所以获取规则信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `OUT_OF_BUY_RANGE` | 51 | `该商品是限量购买的哦(・o・) ` |
| `UNSATISFIED_BUY_RULE` | 52 | `您还没有满足购买条件哦( ・ˍ・) (・ˍ・ )` |
| `UNSATISFIED_LEVEL_UP_RULE` | 53 | `您还没有满足升级条件哦( ・ˍ・) (・ˍ・ )` |
| `MAX_VIP_LEVEL` | 54 | `您已经是VIP最~高级了呢( >ˍ< )` |
| `GET_USER_INFO_FAILURE` | 55 | `您的网络环境不太稳定……所以获取用户信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `INVITATION_CODE_OVERDUE` | 56 | `您的邀请码已经过期了哦( ・ˍ・) (・ˍ・ )` |
| `INVITATION_CODE_BOUND` | 57 | `您的邀请码已经被绑定过了哦( ・ˍ・) (・ˍ・ )` |
| `INVITATION_CODE_TYPE_ERROR` | 58 | `请您回想一下寄几的“操作”吧( • ‿ • )` |
| `INVITATION_CODE_BEEN_USED` | 59 | `您的邀请码已经被使用过了哦( ・ˍ・) (・ˍ・ )` |
| `EXCHANGE_CERTIFICATE_BEEN_USED` | 60 | `您的兑换券已经被使用过了哦( ・ˍ・) (・ˍ・ )` |
| `EXCHANGE_CERTIFICATE_BOUND_FAILURE` | 61 | `您的网络环境不太稳定……所以兑换券绑定失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `EXCHANGE_CERTIFICATE_BOUND` | 62 | `您的兑换券已经被绑定过了哦( ・ˍ・) (・ˍ・ )` |
| `OUT_OF_CREDIT` | 63 | `存款……空空的……(・ˍ・) ` |
| `OUT_OF_ROLL` | 64 | `随机次数已耗尽( ・ˍ・) (・ˍ・ )` |
| `UNSUPPORT_PAY_WAY` | 66 | `请您回想一下寄几的“操作”吧( • ‿ • )` |
| `COMMODITY_SOLD_OUT` | 67 | `您没有抢到这件商品，TA已经被下架了呢(QAQ)` |
| `GET_RECHARGE_ORDER_FAILURE` | 69 | `您的网络环境不太稳定……所以获取充值订单失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！还是说……您还没有充值订单记录呢( ・ˍ・) (・ˍ・ )` |
| `NO_MIN_VIP_LEVEL` | 70 | `获取VIP最低等级的数据出现问题了呢……请稍后再试试吧！如未解决请联系官方人员来处理呢(QAQ)` |
| `ALREADY_OWN` | 71 | `这款商品您已经购买过了呀！( >ˍ< )` |
| `BUY_FAILURE` | 72 | `购买失败了呢……请您重新尝试一下吧！( >ˍ< )` |
| `USER_MATCH_ERROR` | 73 | `阁下请遵照用户信息中填写的数据进行操作哦(・ˍ・) ` |
| `NOT_OWN` | 74 | `您还未拥有该商品哦( ・ˍ・) (・ˍ・ )……` |
| `SOURCE_NOT_EXIT` | 75 | `获取资源数据出现问题了呢……请稍后再试试吧！如未解决请联系官方人员来处理呢(QAQ)` |
| `GET_SERVANT_PACKAGE_INFO_FAILURE` | 77 | `获取助手包信息数据出现问题了呢……请稍后再试试吧！如未解决请联系官方人员来处理呢(QAQ)` |
| `NO_GAME_INFO_BY_DATE` | 78 | `这个月……并没有游戏发售呢！( ・ˍ・) (・ˍ・ )` |
| `GET_COMMON_HELP_ENTRY_FAILURE` | 79 | `您的网络环境不太稳定……所以获取常见问题信息失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `NO_INTRODUCTION_TYPE` | 80 | `获取说明书类型数据出现问题了呢……请稍后再试试吧！如未解决请联系官方人员来处理呢(QAQ)` |
| `GET_INVITATION_CODE_COUNTS_FAILURE` | 81 | `您的网络环境不太稳定……所以获取邀请码次数失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `GET_INVITATION_CODE_FAILURE` | 82 | `您的网络环境不太稳定……所以获取邀请码失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `NO_NEWS_INFO_BY_DATE` | 83 | `这一天……没有新闻信息呢( ・ˍ・) (・ˍ・ )` |
| `NO_REWARD_RULE_INFO` | 84 | `暂时……没有签到规则的信息哦( ・ˍ・) (・ˍ・ )` |
| `GET_COMMODITY_DETAIL_FAILURE` | 85 | `获取商品详情数据出现问题了呢……请稍后再试试吧！如未解决请联系官方人员来处理呢(QAQ)` |
| `GET_EMPTY_WALLPAPER` | 86 | `获取不到相应数据(QAQ)` |
| `USER_NAME_EXISTS` | 87 | `已经有其他人抢先注册了呢QAQ……请换个名字再试试吧！` |
| `UserNameContainSensitive` | 88 | `根据相关法律法规 您的名字中有禁止事项哦……( ・ˍ・) (・ˍ・ )请您文明上网` |
| `UserNameFormatAllNum` | 89 | `用户名不可以是纯数字的哦……( >ˍ< )` |
| `USER_NAME_EXISTS_TWO` | 102 | `已经有其他人抢先注册了呢QAQ……请换个名字再试试吧！` |
| `INVITE_CODE_NOT_EXIST` | 108 | `邀请码不存在哦....` |
| `UPDATE_FAILURE` | 109 | `您的网络环境不太稳定……所以上传失败了呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `USERNAME_FORMAT_ERROR` | 110 | `您输入的用户名格式不对哦……( ・ˍ・) (・ˍ・ ))用别的名字试试看吧！` |
| `ADD_SERVANT_FAILURE` | 111 | `阁下的邀请码已经过期了哦……( ・ˍ・) (・ˍ・ )请试试使用其他邀请码吧！` |
| `VERIFY_TIME_OUT` | 112 | `阁下的验证码已经过期了哦……( ・ˍ・) (・ˍ・ )` |
| `VERIFY_NO_DOWNLOAD_PERMISSION` | 113 | - |
| `FORBIDDEN` | 403 | `您的账号已经在其它客户端登录了哦( ・ˍ・) (・ˍ・ )` |
| `NOT_FOUND` | 404 | `服务器暂时可能出现一点问题……请您查看最新微博或群公告哦(QAQ)` |
| `SERVER_ERROR` | 500 | `服务器突然崩溃(QAQ)我们正加紧修复ing……请您耐心等待(QAQ)` |
| `GATEWAY_ERROR` | 502 | `当前服务已被关闭，恢复的时候可以再次访问……( >ˍ< )` |
| `SERVER_CLOSE_ERROR` | 503 | `当前用户访问较多，请稍后再试……( >ˍ< )` |
| `NET_FAILED` | 504 | `您的网络环境不太稳定呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `NET_CHECK_IN_FAILED` | 555 | `当前 0 点签到人数过多，请阁下稍后再尝试哟！ヽ(✿ﾟ▽ﾟ)ノ` |
| `VERSION_DEPRECATED` | 601 | `阁下当前的应用版本太低了，赶快去升级吧~` |
| `NO_NET` | 900 | `您的网络环境不太稳定呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |
| `TIMEOUT` | 901 | `您的网络环境不太稳定呢( ・ˍ・) (・ˍ・ )请稍后再试试吧！` |

## 3. `ServantAppearanceData` - appearance download state

Source: `archived/decoded/smali_classes2/com/mimikko/servant/beans/ServantAppearanceData.smali`
(inline field constants, `.field public static final STATUS_x:I = 0xN`).

| Constant | Value | Meaning |
| --- | --- | --- |
| `STATUS_NOMARL` | 0 | nothing to do (upstream spelling of "normal") |
| `STATUS_CHECKED` | 1 | remote check done |
| `STATUS_UNCHECKED` | 2 | not checked yet |
| `STATUS_NEED_DOWNLOAD` | 3 | package must be downloaded |
| `STATUS_NEED_UPDATE` | 4 | local package is older than the remote one |
| `STATUS_IS_DOWNLOADING` | 5 | download in flight |
| `STATUS_IS_UNZIPING` | 6 | unpacking in flight |
| `STATUS_DOWNLOAD_FAILED` | 7 | download failed |
| `STATUS_UNZIP_FAILED` | 8 | unpack failed |

## 4. `VoicePackageInfo` - voice package state

Source: `archived/decoded/smali_classes2/com/mimikko/servant/beans/VoicePackageInfo.smali`.

| Constant | Value |
| --- | --- |
| `STATUS_NONE` | -1 |
| `STATUS_NEED_CHECK` | 0 |
| `STATUS_CHECKING` | 1 |
| `STATUS_VALIDATE` | 2 |
| `STATUS_NEED_DOWNLOAD` | 3 |
| `STATUS_NEED_UPDATE` | 4 |
| `STATUS_DOWNLOAD_FAILED` | 5 |
| `STATUS_UNZIP_FAILED` | 6 |
| `STATUS_DOWNLOADING` | 7 |
| `STATUS_UNZIPPING` | 8 |
| `STATUS_CHECK_FAILED` | 9 |

### The numbering does not match the appearance states

The two state machines reuse constant names with different numbers. Getting this
wrong silently mislabels state, so both are listed side by side:

| Constant name | `ServantAppearanceData` | `VoicePackageInfo` |
| --- | --- | --- |
| `STATUS_NEED_DOWNLOAD` | 3 | 3 |
| `STATUS_NEED_UPDATE` | 4 | 4 |
| `STATUS_DOWNLOAD_FAILED` | **7** | **5** |
| `STATUS_UNZIP_FAILED` | **8** | **6** |
| `STATUS_NOMARL` / `STATUS_NONE` | 0 (`NOMARL`) | -1 (`NONE`) |

## 5. Sign-in record states

`com.mimikko.mimikkoui.feature_checkin.beans.SignRecord`
(`archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/beans/SignRecord.smali`):

| Constant | Value |
| --- | --- |
| `SIGN_STATUS_NOT` | 1 |
| `SIGN_STATUS_SUCCESS` | 2 |
| `SIGN_STATUS_FAIL` | 3 |

Note that the set starts at 1: 0 is not a sign-in state here.

## 6. `ReSignBean` - make-up sign-in state

`com.mimikko.mimikkoui.feature_checkin.function.resignin.a`
(`.source "ReSignBean.java"`):

| Constant | Value |
| --- | --- |
| `STATUS_NONE` | 0 |
| `bWS` | 1 |
| `bWT` | 2 |
| `bWU` | 3 |

Only the first constant kept its name; the other three were renamed by ProGuard
and their meaning is `[unverified]`.

## 7. `ShopJsMethods` - store callback codes

`com.mimikko.mimikkoui.feature_store.ui.ShopJsMethods` is an enum with eight
constants. The ordinal is the value handed back to the H5 shop page:

| Ordinal | Constant |
| --- | --- |
| 0 | `APP_NOT_EXIST` |
| 1 | `PROCESS_IS_RUNNING` |
| 2 | `PURCHASING_SUCCESS` |
| 3 | `USER_CANCEL_BY_ONESELF` |
| 4 | `NETWORK_ERROR` |
| 5 | `TIME_OUT` |
| 6 | `OWNED_COMMODITY` |
| 7 | `OTHER_REASON` |

## 8. Transport-level codes

`com.mimikko.common.network.ErrorCode` static fields:

| Field | Value | Register |
| --- | --- | --- |
| `ERROR_CONNECT` | 900 (`0x384`) | client-local |
| `ERROR_TIMEOUT` | 901 (`0x385`) | client-local |
| `bJZ` | 1000 (`0x3e8`) | renamed by ProGuard, meaning `[unverified]` |
| `bKa` | 113 (`0x71`) | renamed by ProGuard, meaning `[unverified]` |

The same class declares three broadcast action strings, which are part of the
observable behaviour of the app and are worth reproducing verbatim:

| Field | Value |
| --- | --- |
| `bKb` | `mmn.mimikkoui.USER_LOGIN_OUT` |
| `bKc` | `mmn.mimikkoui.QQ_HAS_BIND` |
| `bKd` | `mmn.mimikkoui.VERSION_HAS_DEPRECATED` |

## 9. Not established

- What the H5 shop page does with each `ShopJsMethods` ordinal; only the enum
  ordering is verified here.
- Whether `ErrorCode$Error.code` values are also returned by the newer 4.4.x
  line. Its protobuf status codes are a different set and were not mapped.

## Sources

- `archived/decoded/smali/com/mimikko/common/bean/d.smali`
- `archived/decoded/smali/com/mimikko/common/network/c.smali` (`BaseObserver.java`,
  lines 95-166, 177-330, 352-402, 410-510, 549-558 — the envelope dispatch, the
  throwable classifier and every error hook)
- `archived/decoded/smali/com/mimikko/common/network/ErrorCode.smali`,
  `ErrorCode$Error.smali` (error lookup at 96-169, user-visible branches at 187-338)
- code-index: `tools/analysis/code-index.py callers <index> 'Lcom/mimikko/common/network/ErrorCode;->jk'`
  returns exactly two call sites, both inside `c.a(HttpResult)` at `c.smali:177`
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/ServantAppearanceData.smali`
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/VoicePackageInfo.smali`
- `archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/beans/SignRecord.smali`
- `archived/decoded/smali/com/mimikko/mimikkoui/feature_checkin/function/resignin/a.smali`
- `archived/decoded/smali/com/mimikko/mimikkoui/feature_store/ui/ShopJsMethods.smali`
- `<local>/historical/research/network/legacy/status_consts.txt` (493 bytes, no numbers, superseded)
