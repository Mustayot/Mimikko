# Original M266 servant-proxy animation checkpoint

Refs #11 and #33. This experiment renders the **existing** five 115×115
Mengmengnai vectors from `archived/decoded/assets/lottie/mmn`. It does not
touch the archived source, or bundle art in an ordinary build. The optional path below binds a single
locally rendered idle animation for an Android engineering comparison.

[Axw's initializer](../../archived/decoded/smali/def/axw.smali#L89) loads this
directory into the original M266 Lottie view. [Its tap handler](../../archived/decoded/smali/def/axw.smali#L762)
opens the dedicated [Servant page](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java),
which routes to My servant, Bangumi and Schedule, or exits. This is not the
large Cubism figure or a replacement for it. The maintained floating button
currently uses a text control and opens local Desktop tools; do not silently
replace that working action with a different destination.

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

The animated preview is the original **idle** clip rasterized from the checked-in
vector, not a redesigned icon. The other four original clips have host render
evidence but are not fed new hypothetical app states. Use a full checkout with
the ordinary offline build dependencies already populated, Node 22+, and Pillow
13.0.0 with libwebp 1.6.0:

```sh
node experiments/servant-proxy/render.mjs /path/to/extracted/package /path/to/new/scratch-evidence --idle-sequence
python3 -B experiments/servant-proxy/encode-idle.py /path/to/new/scratch-evidence/idle-sequence.rgba /path/to/new/scratch-evidence/idle.webp
./gradlew --offline --no-build-cache --no-configuration-cache -PlocalServantProxy=true \
  -PservantProxyIdle=/path/to/new/scratch-evidence/idle.webp :app:assembleDebug
```

The renderer spec is 120 RGBA frames at 60 frames/sec. The local WebP encoder
rounds frame boundaries to milliseconds and verifies all decoded RGBA frames
against the entire 2-second input including merged equal-frame durations.
Observed: 17 encoded ranges, 5,794 bytes, SHA-256 `9b441872124897f508129aab1ca263cf18301e2908a3fabf51b9917f0e958d6e`.
The source-controlled build guard permits only these exact local output bytes
from outside the repository. No media or player binaries are committed by this
experiment. Default, release, or CI builds do not use the option. The entire
opt-in build uses `build/private-servant-proxy-preview`, including the APK,
the merged manifest and all intermediates. The ordinary app keeps `app/build`.
Do not combine this comparison with `localSettingsArt` or `deviceFixture`.

On Android 28+, enable the existing optional floating control, then observe idle
animation, focus loss while still visible, dock/drag, app exit and return. Tap the original-art control to open
the private Assistant page; Schedule opens the existing all-tasks route, Back
or Exit dismisses it, and Bangumi remains explicitly unavailable. My Assistant
opens the shared local P9/M123 route described below. If the private activity
is missing or disabled, the existing
Desktop tools action still works. This local activity does not invent a substitute full-size
character. Android execution, full original page layout, mode-dependent
miniature art, menu interactions, L1 comparison and Cubism remain NOT_RUN.

## Local proxy selection and master voice

[PROVISIONAL L3] [FloatBallView's hold handler](../../reference/source/com/mimikko/mimikkoui/float_ball/ball/FloatBallView.java#L323)
opens the mode menu, and [the manager](../../reference/source/com/mimikko/mimikkoui/float_ball/d.java)
chooses and persists the proxy ID. The maintained local build exposes the two
implemented modes: Assistant (0) and one-tap mute (2). Long press selects the
proxy without executing it; the choice survives Home recreation. Tap on the
voice proxy toggles the [ServantMuteProxy](../../archived/decoded/smali_classes3/def/axv.smali#L190)
master voice preference, never media/system volume and never the separate
interaction-voice choice. The Home switch and the optional proxy reflect each
other. Switching to voice stops idle animation; switching to Assistant restores
it only while the window is eligible for playback. Default non-opt-in tap,
hold and positioning remain unchanged.

The local build verifies and stages only the two original state vectors
`fv.xml` and `fw.xml` (L3 resource IDs 0x7f0801a5 and 0x7f0801a6); no copy of
artwork enters source control. Screenshot and memory proxies, the full original
menu presentation, actual Android playback and original character remain
unverified/unimplemented. No cross-app overlay or capture permission is added.


## My Assistant from the private floating page

**PROVISIONAL, #11/M266.** L3 [ServantPageActivity binds `btn_servant`](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java#L70-L74).
Its [`aE(View)` handler](../../archived/decoded/smali_classes2/com/mimikko/servant/function/servant/ServantPageActivity.smali#L76-L96)
opens `/servant/my`, separate from Bangumi, Schedule and Exit. The private
opt-in activity now opens the same local [My Assistant](../../app/src/main/java/org/mimikko/launcher/assistant/MyAssistantRoute.java)
and M123 settings as Service Home. It does not open or prepare an original
catalog: Outfit and Outfit color are disabled with guidance to check them
from Home. The ordinary P9 route still owns its wardrobe eligibility and
no-provider messaging. Voice and Show/Touch here are the real shared local
preferences, not per-activity copies. Back closes only the current modal;
stopping the floating page revokes both modal owners, and a later visit can
reopen the persisted values without old callbacks closing or writing to it.

The optional manifest, build gate, floating artwork and Launcher3 are
unchanged. Host entry verification:
`python3 tests/ci/test_my_assistant_entry.py` (six methods, 69 assertions
across P9/M123 and private M266); five production sources compiled against API
35 with symbolic resources and an unchanged Planner entry stand-in. No
assembly, device interaction, L1 comparison, launcher touch registration,
or full-size original playback was run. For Android validation, exercise the
floating activity, select My Assistant, change Show/Touch, Back twice and
reopen, then separately exercise Schedule, disabled Bangumi and Exit.
