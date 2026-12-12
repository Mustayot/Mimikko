# 0006. Native libraries are excluded from version control

- Status: Accepted; superseded in part by `0009-track-the-build-inputs-in-the-private-remote.md` (the ten libraries are now tracked at `archived/decoded/lib/`; the ABI and ELF32 invariants are unchanged)
- Date: 2026-12-12

## Context

The archived APK ships five native libraries in two 32-bit ABIs — ten files, 2.49 MB
total `[verified]`:

| Library | ABI coverage | Origin | Loaded by |
|---|---|---|---|
| `libBugly.so` | `armeabi-v7a`, `x86` | Tencent Bugly crash reporting | `com.tencent.bugly…NativeCrashHandler` |
| `libpingpp.so` | `armeabi-v7a`, `x86` | Ping++ payment SDK, NDK r20 | `com.pingplusplus.android.crypto.Crypt.<clinit>` |
| `librsjni.so` | `armeabi-v7a`, `x86` | AOSP RenderScript JNI bridge | framework RenderScript runtime |
| `libRSSupport.so` | `armeabi-v7a`, `x86` | AOSP RenderScript CPU reference implementation | `librsjni.so` via `dlopen` |
| `libweibosdkcore.so` | `armeabi-v7a`, `x86` | Sina Weibo SDK, GCC 4.6 (2012) | no reachable Java caller in this DEX |

Every one is `ELF32` and `ET_DYN`; there is no `arm64-v8a` directory and no 64-bit ELF
anywhere in the APK or in the official 2.7.6 build `[verified]`. The Live2D engine is
**not** among them — the Cubism runtime in this build is pure Java
(`../architecture/rendering-live2d.md` §2, §7).

Two facts made this a decision rather than an accident:

1. All ten files must be present for a rebuild to stay entry-equivalent, **including the
   two whose Java side is unreachable**. `apktool b` copies `lib/` verbatim, so dropping
   any of them changes the entry set and `verify-build.ps1` reports payload differences.
2. All ten are exactly recoverable from the baseline APK. Extracting the `lib/` entries
   from `archived.apk` reproduced the ten files byte for byte, with per-file SHA-256
   values verified and no extras `[verified]`
   (`../development/external-assets-and-dependencies.md` §6.3).

So the content is (a) somebody else's binary, (b) required for the equivalence claim,
and (c) derivable from a file the project already requires.

## Decision

1. **`archived/decoded/lib/` is not tracked.** `.gitignore` excludes it by path, and the
   `*.so` rule excludes native binaries anywhere.
2. **The files are supplied from `<local-archive>/dependencies/lib/`**, or re-extracted
   from the baseline APK with the recorded per-file hashes as the check.
3. **`rebuild.ps1 -StageAssets` copies them in**; a missing directory or a count other
   than ten is a hard error, because a build without them is not the archived build.
4. **The ABI set is an invariant, not a preference.** `Test-ArchivedDecoded.ps1` asserts
   that exactly `armeabi-v7a` and `x86` are present, that no `arm64-v8a` exists, and that
   every `.so` is ELF32 with the machine type its ABI implies.
5. **No 64-bit variants will be produced.** 64-bit builds of Bugly, Ping++, RenderScript
   and the Weibo SDK would have to come from their vendors; their sources are not
   available and the platform requirement is out of this project's hands.

## Consequences

- The repository holds no third-party binary blobs, which keeps the tracking policy
  defensible and the tree diffable.
- Cost accepted, and it is the sharpest trade-off in this repository: **a fresh clone
  cannot produce a byte-faithful rebuild until the libraries are restored.** The
  protected claim is not "the clone builds", it is "the rebuild is equivalent when the
  documented inputs are present", and equivalence is the claim worth keeping.
- The failure is loud. There is no path through the build that silently omits ten payload
  entries; the count and presence checks precede the assembly.
- Recovery is cheap and verifiable: extract from the baseline APK, compare against ten
  recorded hashes. The recovery procedure and the hashes are in
  `../development/external-assets-and-dependencies.md` §6.3.
- The ABI constraint is now stated where a reader will meet it before they waste time:
  a 64-bit-only userspace cannot install this package, and nothing in this project can
  fix that.
- The two RenderScript libraries stay despite having no reachable Java caller. They are
  evidence of a dependency that was on the compile classpath and pruned by ProGuard on
  the Java side only, and removing them would change the payload.

## Alternatives considered

- **Track all ten `.so` files.** Rejected: they are four vendors' binaries, redistributed
  under no licence this project can grant, and they are exactly derivable from a file the
  project already requires in order to verify anything.
- **Track only the three "live" libraries and drop the RenderScript pair.** Rejected: the
  payload would differ from the baseline in two entries, which converts a clean
  equivalence result into an explained exception forever, and the two files are only
  ~1.2 MB.
- **Track the baseline APK instead, so `lib/` is always derivable.** Rejected: that trades
  ten small blobs for one 74 MB vendor APK. The baseline stays in the archive.
- **Ship a stub `lib/` so the build proceeds.** Rejected: a build with stub libraries
  passes assembly and produces an APK that is silently wrong — the exact failure mode the
  refusal exists to prevent.
- **Add `arm64-v8a` support.** Not available: no 64-bit build of any of the four vendors'
  libraries exists in any workspace, and writing one is out of scope by three orders of
  magnitude.

## Sources

- `../../archived/README.md` "Native libraries and the ABI gap" — the per-library origin,
  the ELF32 finding, the absence of `arm64-v8a`, and why all ten files must stay.
- `../development/external-assets-and-dependencies.md` §3, §6.3 — the extracted-file
  table with sizes and SHA-256 values, and the extraction command.
- `../../tools/build/rebuild.ps1` lines 12–26, 233–254 — the presence check, the
  ten-file count check and its refusal message.
- `../../tests/build/Test-ArchivedDecoded.ps1`, `../../tests/build/README.md` — the ABI
  and ELF32 assertions.
- `../architecture/rendering-live2d.md` §2, §7 — the verified absence of a native Live2D
  library and the resolution of the 32-bit question.
- `../architecture/overview.md` §5.1 — the native-library table and the RenderScript
  orphaning explanation.
- `../development/known-limitations.md` items 1 and 5 — the untested runtime and the
  unbuildable fresh clone that this decision accepts.
- `.gitignore` lines 80–84, 127–129 — the exclusion rules.
- `0004-non-distributable-inputs-come-from-a-local-archive.md` — the general mechanism
  this decision is an instance of.
