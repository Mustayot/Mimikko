# Servant bean contract (`com.mimikko.servant.beans`)

Serialisation contract for the beans in `com.mimikko.servant.beans`. The class
names and field names here are **not** obfuscated, so this package is directly
readable in the build and is the safest place to derive an interface contract from.

## How the wire names work

The beans are Gson-serialised. Gson renames the annotation `SerializedName` to
`def.zt` (`.source "SerializedName.java"`, `archived/decoded/smali/def/zt.smali`),
so a field parses from:

- the `@SerializedName` value when one is present;
- **the Java field name verbatim** when it is absent.

Both cases occur in this package, which is why the tables below carry an
`Serialised name` column that is filled for every row.

## Counts

| Measure | Value |
| --- | --- |
| Top-level bean classes | 22 |
| All classes in the package (including inner) | 31 |
| Instance fields | 118 |
| Fields with an explicit `@SerializedName` | 63 |
| Fields whose JSON name is the Java field name | 55 |

The prior material said "about 21 bean classes". The measured number is 22
top-level classes; there are also %d inner classes. Two packages are often
confused with this one: `com.mimikko.user.beans` and
`com.mimikko.mimikkoui.feature_checkin.beans` hold different, partially
obfuscated types and are out of scope here.

## Field tables

`Serialised name` is what the JSON body must contain. `Explicit` means an
`@SerializedName` was present; `implicit` means Gson falls back to the Java
field name - still the exact string you must send.

### `ItemPage`

Generic paged list wrapper.

Only two fields; `T` is the item type.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `Items` | `items` | List<T> | explicit |
| `Total` | `total` | int | explicit |

### `PackageInfo`

Downloadable package descriptor.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `ServantPackId` | `id` | String | explicit |
| `Language` | `language` | String | explicit |
| `Level` | `level` | int | explicit |
| `FileNameAndMD5` | `verify` | PackageVerify | explicit |

### `PackageVerify`

Per-file MD5 map for package verification.

All JSON names are implicit.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `motions` | `motions` | Map<String, String> | implicit |
| `mouths` | `mouths` | Map<String, String> | implicit |
| `voices` | `voices` | Map<String, String> | implicit |

### `RewardInfo`

Response of the assistant-page refresh call.

Highest-risk contract in the project. `nickNames` is spelled `NicekNames` on the wire and the nickname text is spelled `nicekName`.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `Energy` | `energy` | int | explicit |
| `Level` | `level` | int | explicit |
| `AssistLevels` | `levelInfo` | List<Level> | explicit |
| `Favorability` | `love` | int | explicit |
| `MaxEnergy` | `maxEnergy` | int | explicit |
| `MaxFavorability` | `maxLove` | int | explicit |
| `NicekNames` | `nickNames` | List<NickName> | explicit |

### `RewardInfo$Level`

Nested in `RewardInfo.levelInfo`.

Invariant: `description`/`value` are lower-case.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `description` | `description` | String | explicit |
| `value` | `level` | int | explicit |

### `RewardInfo$NickName`

Nested in `RewardInfo.nickNames`.

The `nicekName` spelling bug lives here.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `nickNameId` | `id` | String | explicit |
| `language` | `language` | String | explicit |
| `nicekName` | `name` | String | explicit |

### `ServantAppearance`

One appearance (outfit) of a servant.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `ColourList` | `colors` | List<ServantColor> | explicit |
| `CommodityImageUrl` | `cover` | String | explicit |
| `AppearanceDisplayName` | `displayName` | String | explicit |
| `CommodityPacksMd5` | `hash` | String | explicit |
| `ServantAppearanceId` | `id` | String | explicit |
| `AppearanceName` | `name` | String | explicit |

### `ServantAppearanceData`

Runtime appearance record used for download/verify state.

Carries the `STATUS_*` constants in `status-constants.md`.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `appearanceColors` | `appearanceColors` | List<ServantColor> | implicit |
| `appearanceDisplayName` | `appearanceDisplayName` | String | implicit |
| `appearanceId` | `appearanceId` | String | implicit |
| `appearanceName` | `appearanceName` | String | implicit |
| `cover` | `cover` | String | implicit |
| `hash` | `hash` | String | implicit |
| `status` | `status` | int | implicit |

### `ServantColor`

One colour variant of an appearance.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `ColourValue` | `color` | String | explicit |
| `DisplayName` | `displayName` | String | explicit |
| `ServantAppearanceColourId` | `id` | String | explicit |
| `ColourName` | `name` | String | explicit |

### `ServantFileAction`

One action inside `actions.json`.

All JSON names implicit.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `handler` | `handler` | String | implicit |
| `language` | `language` | String | implicit |
| `level` | `level` | int | implicit |
| `md5` | `md5` | String | implicit |
| `nickName` | `nickName` | String | implicit |
| `servantId` | `servantId` | String | implicit |
| `tag` | `tag` | String | implicit |

### `ServantFileAction$Builder`

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `handler` | `handler` | String | implicit |
| `language` | `language` | String | implicit |
| `level` | `level` | int | implicit |
| `md5` | `md5` | String | implicit |
| `nickName` | `nickName` | String | implicit |
| `servantId` | `servantId` | String | implicit |
| `tag` | `tag` | String | implicit |

### `ServantItemModel`

List row model for the servant list.

`status` is the only un-annotated field, so its JSON name is the literal `status`.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `Favorability` | `favorability` | int | explicit |
| `ServantImageUrl` | `imageUrl` | String | explicit |
| `IsDefault` | `isDefault` | Boolean | explicit |
| `Level` | `level` | int | explicit |
| `MaxFavorability` | `maxFavorability` | int | explicit |
| `ServantName` | `name` | String | explicit |
| `ServantResource` | `resource` | String | explicit |
| `ServantId` | `servantId` | String | explicit |
| `status` | `status` | int | implicit |

### `ServantLocalInfo`

Locally persisted servant state.

No `@SerializedName` at all: every JSON name is the Java field name.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `appearanceDisplayName` | `appearanceDisplayName` | String | implicit |
| `appearanceId` | `appearanceId` | String | implicit |
| `colorId` | `colorId` | String | implicit |
| `colorName` | `colorName` | String | implicit |
| `id` | `id` | String | implicit |
| `lan` | `lan` | String | implicit |
| `level` | `level` | int | implicit |
| `nickName` | `nickName` | String | implicit |

### `ServantMotionPackage`

Motion package descriptor.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `ServantMotionPackageId` | `id` | String | explicit |
| `ServantVoicePackageList` | `voices` | List<ServantVoicePackageItem> | explicit |

### `ServantOrderSrc`

Playback request passed to the Live2D layer.

Not a network bean; used by the asset pipeline.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `actionName` | `actionName` | String | implicit |
| `needPlaySound` | `needPlaySound` | boolean | implicit |
| `src` | `src` | String | implicit |
| `streamType` | `streamType` | int | implicit |

### `ServantProduct`

Store product entry.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `DataJson` | `dataJson` | String | explicit |
| `ServantProductId` | `id` | String | explicit |
| `ServantProductName` | `name` | String | explicit |
| `Resource` | `resource` | String | explicit |
| `ServantIdList` | `servantId` | String | explicit |

### `ServantProductData`

Store product payload.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `ServantAppearance` | `appearance` | ServantAppearance | explicit |
| `ServantPackId` | `id` | String | explicit |
| `ServantMotionPackage` | `motionPackage` | ServantMotionPackage | explicit |
| `ResourcePath` | `resource` | String | explicit |
| `ServantId` | `servantId` | String | explicit |
| `ServantPackType` | `type` | int | explicit |
| `ServantVoicePackage` | `voicePackage` | ServantVoicePackage | explicit |

### `ServantStatus`

Daily sign / share / reward counters.

Dates, so Gson serialises them in its default date format.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `lastRewardDate` | `lastRewardDate` | Date | implicit |
| `lastShareDate` | `lastShareDate` | Date | implicit |
| `lastSignDate` | `lastSignDate` | Date | implicit |
| `level` | `level` | int | implicit |
| `love` | `love` | long | implicit |
| `signCount` | `signCount` | int | implicit |

### `ServantVoicePackage`

Voice package descriptor.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `ServantVoicePackageId` | `id` | String | explicit |
| `Language` | `language` | String | explicit |
| `Level` | `level` | int | explicit |
| `Salutation` | `salutation` | String | explicit |

### `ServantVoicePackageItem`

One voice file inside a motion package.

`servantVoicePackageId` is typed `Object`, not `String`.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `Language` | `language` | String | explicit |
| `Level` | `level` | int | explicit |
| `Salutation` | `salutation` | String | explicit |
| `ServantVoicePackageId` | `servantVoicePackageId` | Object | explicit |

### `SignInformation`

Sign-in banner.

Four of five fields are implicit and capitalised on the wire: `Date`, `Description`, `Name`, `Reward`.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `Date` | `Date` | Date | implicit |
| `Description` | `Description` | String | implicit |
| `Name` | `Name` | String | implicit |
| `PictureUrl` | `PictureUrl` | String | explicit |
| `Reward` | `Reward` | int | implicit |

### `VerifyAppearanceResponse`

Response of an appearance verification call.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `md5` | `md5Value` | String | explicit |
| `path` | `path` | String | explicit |

### `ViewMatrix`

Live2D draw matrix.

`tr` is 16 floats; the same array is embedded in the legacy bundle `meta.json`.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `tr` | `tr` | float[] | explicit |

### `VipValue`

Wrapper for a boolean VIP flag.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `Value` | `value` | boolean | explicit |

### `VoicePackageInfo`

Runtime voice-package record.

Carries a second, differently numbered `STATUS_*` set.

| Serialised name | Java field | Type | Namespace |
| --- | --- | --- | --- |
| `language` | `language` | Language (enum) | implicit |
| `level` | `level` | int | implicit |
| `levelDisplayName` | `levelDisplayName` | String | implicit |
| `nickName` | `nickName` | String | implicit |
| `nickNameId` | `nickNameId` | String | implicit |
| `pid` | `pid` | String | implicit |
| `servantId` | `servantId` | String | implicit |
| `status` | `status` | int | implicit |

## Spelling bugs that must be reproduced verbatim

These are original upstream typos. "Fixing" them silently breaks the contract:
Gson leaves the field `null` and the UI shows an empty row with no exception.

| Class | Serialised name | Correct spelling would be |
| --- | --- | --- |
| `RewardInfo` | `NicekNames` | `NickNames` |
| `RewardInfo$NickName` | `nicekName` | `nickName` |

Both were re-read from the bytecode this pass
(`archived/decoded/smali_classes2/com/mimikko/servant/beans/RewardInfo.smali` and
`RewardInfo$NickName.smali`), not copied from earlier prose.

## Response envelope

Every Retrofit call is wrapped in `com.mimikko.common.bean.d`
(`.source "HttpResult.java"`):

| Serialised name | Java field | Type |
| --- | --- | --- |
| `body` | `body` | `T` (generic) |
| `code` | `code` | `int` |
| `msg` | `msg` | `String` |

The success value of `code` was **not** established this pass; the check site is
inside obfuscated code and grep did not resolve it. Do not assume `200`.
## Sources

- `archived/decoded/smali_classes2/com/mimikko/servant/beans/*.smali` (fields and `def/zt` annotations)
- `archived/decoded/smali/def/zt.smali` (`.source "SerializedName.java"`)
- `archived/decoded/smali/com/mimikko/common/bean/d.smali` (`.source "HttpResult.java"`)
- `<local>/decompiled/com/mimikko/servant/beans/*.java` (cross-check only; not retained)
- `data/contracts/status-constants.md`, `data/contracts/asset-formats.md`
