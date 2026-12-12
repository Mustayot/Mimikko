# `data/contracts` - interface and data contracts

Everything a replacement backend, or a patch that has to fake a backend response,
needs to reproduce byte for byte: the HTTP surface, the bean field names, the status
codes and the on-disk asset formats.

## Files

| File | What it is | Derived from |
| --- | --- | --- |
| `retrofit-endpoints.json` | machine-readable endpoint inventory, 116 records | Retrofit 2 annotations in the bytecode |
| `retrofit-endpoints.md` | the same, grouped by interface, plus the minimum viable set | same |
| `servant-beans.md` | serialised field names for all 22 top-level bean classes | `@SerializedName` in the bytecode, cross-checked against the decompiler output |
| `status-constants.md` | every numeric status / result code and where it came from | inline constant fields and enum constructors in the bytecode |
| `asset-formats.md` | bundle layouts, payload encryption, filename conventions | the actual assets plus the crypto classes in the bytecode |
| `README.md` | this file | - |

## Evidence grading used in these files

| Grade | Meaning in this directory |
| --- | --- |
| `[verified]` | re-read or recomputed this pass from a file that stays in the repository |
| `[reported]` | taken from earlier project material; the source is named, the claim was not re-run |
| `[inferred]` | reasoned from structure (bytecode shape, protobuf layout) without a positive observation |
| `[unverified]` | asserted somewhere but not tested, or tested and inconclusive |

Two structural rules were kept:

- Every count in these files was measured this pass, not copied. Where a prior
  number disagreed, the measured number is given and the old one is named.
- No file in this directory depends on `<local>/decompiled/**`,
  `<local>/deobfuscated/**`, or any path containing a Windows reserved device
  name. `aux.java` is the only such file in the trees and it is excluded material.

## How each file was derived

### `retrofit-endpoints.*`

Parse `retrofit2` HTTP-method annotations out of
`archived/decoded/smali_classes3/def/*.smali`. Nine obfuscated interface classes
carry all 116 of them:

| Obfuscated | Recovered name | Annotations |
| --- | --- | --- |
| `def/blo` | `UserService` | 56 |
| `def/bky` | `ServantService` | 17 |
| `def/awc` | `CheckInService` | 14 |
| `def/bmi` | `WallpaperService` | 8 |
| `def/axy` | `NewsCenterService` | 6 |
| `def/bjx` | `WeatherService` | 5 |
| `def/axa` | `HelpService` | 4 |
| `def/bal` | `BanService` | 4 |
| `def/axr` | `BuyService` | 2 |

The bytecode was used rather than the decompiler output because jadx drops two of
the annotations (the two `@GET` methods that take their URL from `@Url` and carry no
literal path), so a decompiler-only scan reports 114.

The prior material claimed "195 annotation values". That number is not reproducible
from any count that can be constructed here - the build has 116 HTTP-method
annotations and 109 distinct paths - so it is marked superseded rather than
reconciled. The prior "109 real paths" and "102 under `client/*`" reproduce exactly.

### `servant-beans.md`

For each class in `com.mimikko.servant.beans`, the serialised name of a field is its
`@SerializedName` value when present and its Java field name when absent. Both were
extracted from the smali and cross-checked field by field against the decompiled
Java; the two extractions agree on all 118 instance fields.

This is the package where the upstream spelling bugs live, and reproducing them
verbatim matters more than any other detail in this directory:
`NicekNames` and `nicekName`. A backend that returns correctly spelled names will
deserialise to `null` without raising, and the UI shows an empty row.

### `status-constants.md`

Read from inline constant fields
(`.field public static final X:I = 0xN`) and from the `ErrorCode$Error` enum
constructor `(String, int, int, String)`. The `ErrorCode$Error` table had to be
reconstructed by reading the `<clinit>` register flow, since the integers are only
visible as constructor arguments.

The earlier `<local>/historical/research/network/legacy/status_consts.txt` is 493 bytes containing
`<clinit>` bodies with no numbers at all, so it could not be used and is superseded.

### `asset-formats.md`

Container layouts come from opening the actual archives; the encryption parameters
come from the crypto call sites in the bytecode plus one decryption performed this
pass. The legacy key is redacted to its first six characters with
`(full key withheld)`; the algorithm, mode, IV, padding and key derivation path are
all documented in full.

## What this directory does not cover

- The gRPC / protobuf API of the newer 4.4.x line. It is a different protocol and no
  code for it is in the repository; material is
  `<local>/historical/research/network/modern/新版_grpc端点.txt`, `新版_proto.txt`.
- `com.mimikko.user.beans` and the other bean packages. Only
  `com.mimikko.servant.beans` is fully un-obfuscated, which is why it is the one
  that can be turned into a contract without guesswork.
- Server behaviour beyond field names: paging semantics, auth headers, retry rules.
  The `@Headers` values in the endpoint inventory are all that was observed.

## Sources

- `archived/decoded/smali_classes3/def/{blo,bky,awc,bmi,axy,bjx,axa,bal,axr}.smali`
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/*.smali`
- `archived/decoded/smali/com/mimikko/common/bean/d.smali`
- `archived/decoded/smali/com/mimikko/common/network/ErrorCode.smali`,
  `ErrorCode$Error.smali`
- `<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip`
- `<local>/historical/research/network/legacy/*` (the prior dumps, several of them unusable - see above)
- `<local>/historical/research/security/asset-encryption-modern/*`
- `data/mappings/class-name-map.json` (recovered interface names)
