# Original M266 servant-proxy animation checkpoint

Refs #11 and #33. This experiment renders the **existing** five 115×115
Mengmengnai vectors from `archived/decoded/assets/lottie/mmn`. It does not
touch the archived source, or bundle art in an ordinary build. The optional path below binds the two
locally rendered day/night animations for an Android engineering comparison.

[Axw's initializer](../../archived/decoded/smali/def/axw.smali#L89) loads this
directory into the original M266 Lottie view. [Its tap handler](../../archived/decoded/smali/def/axw.smali#L762)
opens the dedicated [Servant page](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java),
which routes to My servant, Bangumi and Schedule, or exits. This is not the
large Cubism figure or a replacement for it. The maintained [M266 page](../../docs/research/floating-motion.md#m266-assistant-page) uses the same ordinary app route with or without this opt-in artwork. Ordinary floating control still opens Desktop tools unless Assistant actions are explicitly enabled.

## Local reproduction

Obtain the [official registry archive](https://registry.npmjs.org/@lottiefiles/dotlottie-web/-/dotlottie-web-0.83.2.tgz)
for `@lottiefiles/dotlottie-web@0.83.2` and verify the registry SHA-512:

```text
MMI4RVcFtB5Vjv9mwbP8oWsSqy4N7GO2P+jwHVLo4GjbYAdR4Z7seK3rR7YefpcfayWrsQogaORMBzv6YFWntQ==
```

Extract the verified package into a separate scratch directory, without
running install lifecycle scripts. Then, from a full checkout:

```sh
node experiments/servant-proxy/render.mjs /path/to/extracted/package /path/to/new/scratch-evidence
```

Provide an existing scratch parent outside the repository. The script requires
pinned source hashes, uses only local bytes, and writes selected 115×115 RGBA
frames and measured metadata to the new directory. Do not track the package,
rendered frames or outputs.

## Observed

Host renderer on checkout inputs at `8d964c4e0df196db53917216f06828f3b058baf2`: distinct
pixel buffers were 7/60 for alert, 9/120 for idle, 90/90 for sleep, 25/25 for
system, and 90/90 for talk. Every frame included both drawn and transparent
pixels. That verifies the original vector data renders independently of
Cubism.

## Optional Android companion-proxy comparison

The separate private build uses the original **idle** and **sleep** clips,
rasterized from their checked-in vectors, not redesigned icons. [ServantBallProxy](../../reference/source/def/ServantBallProxy.java#L58-L87)
takes its initial clip at view creation from [TimeCodeFinder](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/d.java#L153-L165):
sleep from 23:00 to before 06:00 local time, idle otherwise. An already attached
view keeps its clip on focus changes. The original service can also return to
the clock-selected default after an action; this comparison does not port that
service or map the other three clips to invented actions.

Use a full checkout with the ordinary offline build dependencies already
populated, Node 22+, and Pillow 13.0.0 with libwebp 1.6.0:

```sh
node experiments/servant-proxy/render.mjs /path/to/extracted/package /path/to/new/scratch-evidence --sequences
python3 -B experiments/servant-proxy/encode-preview.py --clip idle /path/to/new/scratch-evidence/idle-sequence.rgba /path/to/new/scratch-evidence/idle.webp
python3 -B experiments/servant-proxy/encode-preview.py --clip sleep /path/to/new/scratch-evidence/sleep-sequence.rgba /path/to/new/scratch-evidence/sleep.webp
./gradlew --offline --no-build-cache --no-configuration-cache -PlocalServantProxy=true \
  -PservantProxyIdle=/path/to/new/scratch-evidence/idle.webp \
  -PservantProxySleep=/path/to/new/scratch-evidence/sleep.webp :app:assembleDebug
```

Both sources are 115×115 RGBA at 60 fps. The encoder rounds frame boundaries
to milliseconds and verifies all decoded pixels across the full original
timing, including any merged equal-frame durations.

| Clip | Source frames | Verified encoded ranges | Duration | Bytes | SHA-256 |
|---|---:|---:|---:|---:|---|
| Idle | 120 | 17 | 2,000 ms | 5,794 | `9b441872124897f508129aab1ca263cf18301e2908a3fabf51b9917f0e958d6e` |
| Sleep | 90 | 90 | 1,500 ms | 34,822 | `1ea2633a734e7e5273392d44b5c8521c3f24ebb11f08ca390eabafedd49a4254` |

The source-controlled build guard requires both exact outputs from outside
the repository. No media or player binaries are committed by this experiment.
Default, release, or CI builds do not use the option. The entire opt-in build
uses `build/private-servant-proxy-preview`, including the APK, merged manifest
and intermediates. The ordinary app keeps `app/build`. Do not combine this
comparison with `localClassic`, `localSettingsArt` or `deviceFixture`.
Audit the private APK before switching back; a normal build can remove its
stale APK output. Never upload or publish a private copy.

### Re-enter the Assistant miniature from another mode

The [original mode manager](../../reference/source/com/mimikko/mimikkoui/float_ball/d.java#L212-L237)
keeps a same-type selection, but constructs a new Assistant proxy when
switching back from another mode. The [floating view](../../reference/source/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.java#L466-L478)
retires the old proxy and inflates the new one. Only that new Assistant
view reads the local hour. Existing views still keep their current clip
across an ordinary focus change.

In the private art build, hold the floating control, select Mute or
Memory, and later select Assistant. Previously this reused the clip from
Home construction, leaving the figure awake after 23:00 or asleep after
06:00. A changed, owned mode selection now reads the same existing clip
paths for the new visit. It stops earlier artwork, plays the new drawable
only when Home regains ownership, and uses the normal Assistant label and
route if the selected art is missing or unreadable. The same mode, a
dismissed chooser, ordinary builds and transient focus changes do not
request another clip. No private build rule, media, background timer,
route, mode ID, tint or voice preference changes.

The [native-signature host](../../tests/ci/test_floating_memory_proxy.py)
exercises the actual menu, selected mode, asset lookup, drawable ownership
and resulting Assistant entry. It does not decode the real art on Android;
installed pixels, mode delivery and paired official 2.7.6 are **NOT_RUN**.

### Build and host evidence

On isolated Linux x86-64, Gradle 8.11.1, JDK 21 and Android SDK 35, the strict
offline baseline private APK contained only the pinned idle clip. The
candidate private APK verified its debug signature and contained exactly the
two pinned WebPs, without their raw Lottie inputs. An ordinary build after
the private build contained no `local-m266` assets; all five ordinary asset
checksums matched the baseline. A missing sleep file, a same-length sleep
file with the wrong digest, and a simulated CI request were all rejected
before creating a private APK or changing previously staged bytes. The
[host route](../../tests/ci/test_floating_memory_proxy.py) failed on idle at
23:00 before the repair and checked both hour boundaries, missing-art fallback,
ordinary routing and playback ownership afterward. This is build and host
evidence, not installed Android rendering or a paired 2.7.6 comparison.

On Android 28+, enable the existing optional floating control, then observe a fresh view before and after 23:00 and 06:00, focus loss while still visible, dock/drag, app exit and return. Tap the original-art control to open the maintained Assistant page. My Assistant opens the local profile/settings owner; Schedule opens the existing all-tasks route. Bangumi remains unavailable and no substitute full-size character is shown. Android execution, original icon/transition details, mode-dependent miniature art, menu interactions, L1 comparison and Cubism remain NOT_RUN.

## Local proxy selection and master voice

[PROVISIONAL L3] [FloatBallView's hold handler](../../reference/source/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.java#L323)
opens the mode menu, and [the manager](../../reference/source/com/mimikko/mimikkoui/float_ball/d.java)
chooses and persists the proxy ID. The private artwork is used by Assistant
(0) and one-tap mute (2); Memory stays the existing read-only text mode. Long press selects the
proxy without executing it; the choice survives Home recreation. Tap on the
voice proxy toggles the [ServantMuteProxy](../../archived/decoded/smali_classes3/def/axv.smali#L190)
master voice preference, never media/system volume and never the separate
interaction-voice choice. The Home switch and the optional proxy reflect each
other. Switching to voice stops the selected miniature clip; switching to Assistant restores
it only while the window is eligible for playback. With ordinary Assistant actions off, tap and hold remain tools and side-switching. Positioning is unchanged in both modes.

In addition to the two preview clips, the local build verifies and stages the
two original state vectors `fv.xml` and `fw.xml` (L3 resource IDs 0x7f0801a5 and 0x7f0801a6); no copy of
artwork enters source control. The Screenshot proxy and original menu skin
are outside this comparison; actual Android playback and the full Cubism
character remain unverified. No cross-app overlay or capture permission is added.
