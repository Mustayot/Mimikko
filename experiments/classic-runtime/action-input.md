# Classic named actions and Home gesture input

**PROVISIONAL #11.** This extends the qualified Classic path only. The
development fixture, ordinary readiness and Launcher3 input ownership do not
change.

## Recovered readable action schedule

[L3 resource constants](../../archived/decoded/smali_classes3/def/ben%24a.smali)
identify `times = 0x7f15001c`; [public.xml](../../archived/decoded/res/values/public.xml)
maps it to [xml/a2](../../archived/decoded/res/xml/a2.xml). This ordinary,
readable original input gives the ordered named-action bands:

| Named suffix | Start | End |
| --- | --- | --- |
| morning | 06:00 | 09:00 |
| noon | 11:00 | 13:00 |
| night | 18:00 | 20:00 |
| latenight | 23:00 | 06:00 |

[TimeCodeFinder](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/d.java)
compares hours and minutes with strict endpoint rules and takes the first
match. In particular, its independently tested endpoints do **not** turn
23:00→06:00 into a conventional wrapped range; 23:01 has `latenight`,
00:01 has no suffix, but is still sleeping. The L3 adapter can explicitly
bind these ported bands to a qualified L3 pack. The general adapter still
requires supplied verified bands, and no missing L1 default is inferred.
Career/reminder time windows are separate from named actions and are not
substituted here.

## Action input and interruption

[Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java),
[TouchManager](../../archived/decoded/smali_classes3/def/aul.smali) and
[Live2dManager](../../reference/source/com/mimikko/live2d/view/a.java) establish
confirmed single tap and a one-shot flick after radial displacement strictly
above 100 physical pixels. Tap confirmation tests the last DOWN/MOVE point in
the displayed pose, never the UP location. Flick tests the original DOWN
point against the pose on the first MOVE crossing the threshold: a hit freezes
its action on that MOVE, and a miss consumes the crossing. No hit at DOWN is
required. A later overlapping hit area cannot override the first region, and
no later pose can replace the captured flick action. Home deliberately waits
for an uncancelled UP before dispatching that action so Launcher3 interception
cannot also play the character. This dispatch timing difference requires paired
comparison. Multi-pointer, cancellation, recognition misses, stale windows,
workspace transitions and long-press editing submit no companion action.
For two-finger placement see [Home position](m123-display.md#home-position).

The current prepared variant resolves the hit name through its language, level
and salutation, named time band and priority admission. Keep L3's existing
inclusive order deadline and duration + 10 ms idle scheduling, not a guessed
tap debounce. A higher priority flick can preempt a tap. A suppressed tap
can still run body and mouth; a distinct flick name does not use the L3
`tap_`-only voice gate. The same [first consumed native sample](../../docs/research/classic-playback.md#begin-ordinary-body-mouth-and-speech-at-the-consumed-sample)
reaches ordinary voice, body and lip; the separate forced-package clock
is unchanged. At night a tap requests `awake`; idle uses the recovered
20-second sleep interval. A replaced order cannot reenter through a late idle
callback or queued voice.

## An idle miss leaves an admitted pose running

**PROVISIONAL #11 / C1–C9, same live window.** L3
[ServantControllerService.afE and setupOrder](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L534)
requests idle after the catalogue order's deadline. The
[empty-candidate filter](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L1456)
prevents an unavailable idle from reaching the
[model's body and lip queues](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali#L481).
The catalogue time controls order arbitration, while the
[MTN queue](../../reference/source/jp/live2d/motion/d.java) owns clip time
and fades. These can be different; an idle miss is not a rest command.

A still-visible qualified role now lets its admitted motion and mouth
curves finish naturally when the eligible idle row is absent or refused.
It starts no substitute, reroll, retry or audio. A genuine new action
still uses the existing queues; pause, renderer failure, cover and
retirement still use their existing ownership rules. No clip binding,
deadline, switch, default provider or texture replacement is changed.

The [host test](test_motion_enqueue.py) drives the real performer and
recovered queues with synthetic 10fps body/lip clips and a short catalogue
order. At the daytime-to-nighttime transition, the previous code froze
the last tap sample on a missing sleeping row. The controls also include
an inadmissible row and an accepted sleeping motion. No original media,
installed Android output or official 2.7.6 comparison is established.

## Keep the final authored pose after both motion queues settle

**PROVISIONAL #11/#32, P1 and M128.** The original
[viewport callback](../../reference/source/com/mimikko/live2d/view/a.java#L223-L230)
changes the projection without constructing a different model.
[Live2dModel.update](../../reference/source/def/Live2dModel.java#L152-L191)
loads the saved parameters, applies both native queues, then saves the
result before gaze, breath, roll, hair and optional pose effects.
[The original Cubism buffer](../../reference/source/jp/live2d/b.java#L158-L172)
therefore keeps the last authored values when both queues finish, even
when no idle row replaces them.

On the maintained same-presentation renderer rebuild, retain the bounded
MOC-authored values from the last successful, unmasked frame if both
queues had settled. During later active frames, keep only the individual
settled values that have remained unchanged on every successful, unmasked
swap. A changed value is excluded until both queues settle again, even if
a later active frame returns to the old number. This keeps independently
settled parameters (for example, an unchanged mouth during a body-only
motion) without seeding a running blend with its own already sampled
value. The existing track/fade restoration still owns changed parameters;
this does not claim exact accumulated blending of active curves. Failed,
masked and released draws cannot publish values; an independent
presentation has no inherited buffer. The narrow same-native Home pause
exception below requires a completely settled successful frame. An exact
binding and matching parameter count are required. No model texture, input lease, audio, extra
idle or new asset is carried. This is separate from declared opacity
groups and also applies without a pose sidecar.

The staged [native motion comparison](test_motion_enqueue.py) reproduces
authored body/mouth values of `0.8 / 0.6` snapping to zero on exact parent
`074d903c`. Home and M128 now keep those values with zero repeated MTN
writes, then take a fresh motion normally. The probe rejects a different
failed or masked draw, a fresh owner, and any renewed speech.
The independent-parameter comparison on exact parent `44190336` observed a
previously settled mouth value of `0.6` drop to `0.0` on resize during an
unrelated active body motion. Home and M128 now retain `0.6`, while the
active body continues through the existing sample and fade path. Controls
cover overlapping and alternating curves, active-value exclusion, failed,
masked and retired swaps, fresh presentation and pack, and no renewed
speech. These are staged synthetic motion and viewport controls, not
installed model pixels.
[Real staged model host checks](android-visual/VisualSyntheticFixtureHost.java)
also execute the native parameter-buffer adapter against generated input,
not the original assets. The source-only Android API 35 compile and real
Cubism 2.0.06 JVM fixture passed the unchanged partial-buffer controls:
two authored parameters, a late alias, mismatched count, prior snapshot
immutability, a post-save effect and permanent exclusion of a changed
parameter that later matches its old value. Android rendering, actual
character appearance and paired official 2.7.6 remain **NOT_RUN**.

## Preserve the fully settled Home basis across an ordinary pause

**PROVISIONAL #11/#32, P1 only.** The original
[manager pause and resume](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali)
delegate to the same native view and change the touch flag. They do not
release the model or arm a reload; `Zi` does so only on the actual
replacement path. [The view](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali)
pauses/resumes its render/sensor callbacks, and the
[Servant manager](../../archived/decoded/smali_classes3/def/bkx.smali)
notifies the existing controller. The original does not recreate the
same model just to return from an ordinary cover.

A qualified ordinary Home playback may retain one fully settled native
MOC parameter basis from its last successful unmasked swap when the
same attached view, exact native texture and native viewport generation
are retained across pause. The render-loop retirement orders the
handoff against failure; the old input and speech leases, work and both
motion queues are retired. On the serial GL owner the forwarded sample
must certify both native queues finished, and the original exact visual
binding/parameter count must still match. The new presentation still
loads the model, proves a fresh unmasked frame and uses the ordinary
idle/return selection. No active blend, ended track or lip queue,
media replay, gaze, hair, pose-group clock, input, sensor sample or
permission crosses the pause. A pending order, held/unproved/failed
window or incomplete motion has no warm basis. Detach, changed native
surface/size, different owner or pack, or release discard it. A first
warm swap that fails never publishes it, never starts an automatic
retry, and cannot seed a later explicit return. M128 and independently
owned rehearsal sessions are unchanged. This is a limited local visual
adaptation for the same retained native view, not general restoration
of an old character session.

[Staged native host](test_motion_enqueue.py) reproduces the last settled
body/mouth parameters `0.8 / 0.6` becoming `0.0 / 0.0` after an actual
session pause/resume on exact integrated parent `a1cb23ac`. The repair
retains `0.8 / 0.6` in the newly shown frame, with zero repeated MTN
writes, speech requests and live body/mouth queues. The 17 boundary
cases cover foreground, active body and lip, pending order, held,
failure, retirement, native texture and version changes, changed pack,
another attachment, detach/reattach, native change during revoke,
unproved paint, release, first failed resumed swap and duplicate pause.
The existing native resize, gaze/physics/pose, speech/priority and 851
uninterrupted-versus-restored blend controls remain passing. The
[exact context-return host](../../tests/ci/test_classic_context_return.py)
also passes 120 control assertions, preserving the independent foreground
no-history rule. All values and model inputs are synthetic; full app
build, installed Android rendering/audio and paired official 2.7.6
remain **NOT_RUN**.

## Surface recreation

**PROVISIONAL #11, P2 → C1–C9.** In L3 [Live2dModel.c and eS](../../reference/source/def/Live2dModel.java),
body commands enter a shared queue, while a new mouth command clears
the previous mouth queue. The [queue](../../archived/decoded/smali_classes2/jp/live2d/motion/d.smali#L40)
first shortens every existing deadline, then returns without adding a
motion if the new argument is null. [Entry.dg](../../reference/source/jp/live2d/motion/d.java#L38)
keeps the earlier deadline. This is evidence for the blend, not for how
the original launcher handled every modern resize.

In the opt-in Classic renderer, resizing a texture during an interrupted
action used to restore only the latest body. Home now snapshots the
unexpired fading bodies in admission order and replays their original
interruption times before drawing. This preserves an earlier fade even
if the body that interrupted it has already expired. The order end caps
earlier restoration paths; the runtime can finish a shorter motion earlier.
A whole order consumed by the native renderer can also retain a longer,
already decoded MTN through its own final sample. A lip change still replaces
rather than stacks. No prior speech is
requested for a fading body. Pause, release and explicit rest clear the
snapshot; this does not carry a pose to a new owner or outfit.

Run the focused ClassicRenderLoopTest and ClassicPerformerTest, then
compare with the recovered motion queue in a fresh directory:

```sh
p=experiments/classic-runtime/android-visual
sh "$p/compile.sh" "$ANDROID_JAR" "$OUT"
javac -proc:none -cp "$OUT/classes:$ANDROID_JAR" -d "$OUT/classes" "$p/BodyBlendHost.java"
java -cp "$OUT/classes:$ANDROID_JAR" org.mimikko.launcher.companion.BodyBlendHost
```

The host oracle uses synthetic curves with the staged queue, not original
motion files. For idle → tap → shake, 750 of 851 sample times lost nonzero
weights before the change. All 851 now match the uninterrupted queue
in both layer order and weight. This does not test decoded model pixels,
per-parameter overrides, hair physics continuity or audio onset. On Android
compare a resize partway through a tap interrupted by shake, another after
the shorter fade ends, then a full Home pause and re-entry. Actual EGL,
original media and paired 2.7.6 remain NOT_RUN.

## Recovering an already shown window after EGL context loss

**PROVISIONAL #11 / C1–C9.** The original
[Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
uses GLSurfaceView. Android's
[GLThread](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/opengl/java/android/opengl/GLSurfaceView.java#L1480-L1499)
treats the swap result EGL_CONTEXT_LOST separately from a bad surface.
Previously Classic treated both as a terminal renderer failure.

An exact Home or dedicated Assistant window that has already published its
own unmasked pose now gets at most one context-loss restart per presentation.
It retires the old gesture, sensor and audio leases before drawing again.
The new graphics scene uses that same admitted source, still-owned native
texture and the surviving body/mouth commands at their original elapsed
start; it does not change the durable choice. A new unmasked
swap with a current non-null pose must arrive before the recovering window can
publish readiness, take input or resume interrupted speech. A swap alone does not
suffice for this replacement. The original backend returns a frame or throws;
the null branch is a generic renderer contract, not observed on installed hardware.
This does not reapprove a held wardrobe
or startup trial, retry a missing renderer, or rerun a retired surface.
Other EGL and asset failures keep the existing failure routes.

The [original renderer's creation callback](../../reference/source/com/mimikko/live2d/view/b.java#L26-L44)
only logs; its size callback changes viewport state without requesting
a [model reload](../../reference/source/com/mimikko/live2d/view/a.java#L171-L195).
This is evidence for retaining the CPU pose, not for original GPU recovery.
The same qualified native view's bounded retry now also carries the previous
successful roll and, when declared, the model's in-progress part and linked
opacity handoff. No failed frame, old finger, sensor subscription or shake
score can seed the new window. The existing fresh-frame gate still applies.

The [staged scene replay](test_motion_enqueue.py) reproduces this for Home
and M128 with synthetic model parameters. The last visible roll was
1.8 degrees; the failed subsequent draw reached 2.772 degrees. The retry
keeps 1.8 rather than resetting to zero or transferring the failed value.
At the same time, the declared three-layer handoff matches the uninterrupted
control (0.71153843, 0.48, 0.48), rather than restarting at (1, 0, 0).
This is a controlled host substitute for GPU/runtime observation, not an
installed Android, actual pixel or official 2.7.6 result.

The [host driver](../../tests/ci/test_classic_context_return.py) composes the
actual EGL swap adapter, render loop, TextureView recovery methods and
motion-state restore with a controllable Android EGL peer. The old path
treated EGL_CONTEXT_LOST as terminal. The new path tests replacement
leases, retained track starts, the retry limit, other swap errors,
held trials, null/coalesced replacement poses, lease-gated performer speech/ready
callbacks and retirement races. Actual device context eviction, audio
seek/output, visual continuity and paired official 2.7.6 are **NOT_RUN**.

## Body and lip queue start

**PROVISIONAL #11, P2 → C4–C8.** L3 [Live2dModel.c and eS](../../reference/source/def/Live2dModel.java)
enqueue a body or replace the mouth queue without applying model parameters.
Its `update` method loads the baseline, samples body then mouth, saves that pose,
and only then adds gaze, breathing and physics. The candidate used to prime the entire
queue as soon as a command arrived, so even an older fading body could write into the
model outside a draw. Recreating a texture also sampled each historical track during
rebuild. The [local renderer bridge](android/jp/live2d/motion/ClassicMotionStart.java)
anchors only the new entry at its explicitly supplied elapsed origin (the
first native sample for ordinary whole orders, the existing elapsed
origin for forced and separate legacy commands). Interruption deadlines
still shorten through the existing L3 queue, and loading the model and drawing its first
frame are the only pose-writing steps. No voice scheduling or track selection changes.

`python3 -B experiments/classic-runtime/test_motion_enqueue.py` compiles the actual
body/lip methods with the staged MTN reader and motion queues, using a host model double.
The old renderer wrote on enqueue; the candidate first writes at draw. The probe covers
a delayed first frame, layered body fades and part opacity, mouth timing on the same
clock, recreation, clearing the mouth queue, and a later idle. Separately, 851 restored
body queue samples match the uninterrupted donor in layer order and weights.
Original curves, Android rendered pixels and aurally checked playback, and paired
official 2.7.6 are **NOT_RUN**.

### Keep only the next body before a frame

**PROVISIONAL #11 / C1–C9.** The donor
[Live2dManager](../../reference/source/com/mimikko/live2d/view/a.java)
writes one next-order slot in its update callback. Its graphics frame
consumes that slot once before updating the model. When two eligible
body commands arrive between draws, the superseded body never enters
the donor's motion blend queue.

The maintained body-only compatibility path retains one next body until
its next pose update. It still validates each supplied track, anchors
the next body at its existing explicit order elapsed time and preserves
the original fade of already-running bodies. Qualified L3 whole-order
dispatch instead uses the consumed-sample rule linked above. A superseded, never-drawn
body does not create a blend layer or start that fade early within
this renderer lifetime. Explicit idle/release clears the pending body.
Across a replacement of the same presentation, only a successful
unmasked swap from the current graphics run updates the body history.
The rebuild restores the last confirmed body and live fading tails
into the native queue before staging the latest eligible pending body.
An unsuccessful swap can leave the same body pending for the retry;
it cannot turn it into a previous layer. Frame acceptance, retirement
and restoration preserve their existing graphics gates. Lip, audio,
admission and the existing restoration deadlines are unchanged.

The staged [motion test](test_motion_enqueue.py) found a nonzero 0.7681981
write from a superseded synthetic body both during the old live update
and during the later, independently reproduced surface rebuild. It now
compares the actual Scene and Cubism queues across those paths, including
unchanged earlier fade weights, failed/successful swaps, held acceptance,
retirement and a later pending order. The 851 existing uninterrupted and
recreated fade samples still agree. These are host motion samples, not
installed Android drawing, original media or paired 2.7.6 (**NOT_RUN**).

### Keep displayed MTNs past the controller's shorter order slot

**PROVISIONAL #11 / C1–C9, same role.** L3
[view resize](../../reference/source/com/mimikko/live2d/view/a.java#L223)
keeps its model and independent body/mouth queues, whose
[MTN length and final sample](../../reference/source/jp/live2d/motion/b.java#L399)
are not the controller's [priority and idle deadline](../../reference/source/com/mimikko/servant/service/ServantControllerService.java#L382).
An unavailable follow-up idle therefore need not stop visible motion.
On a replacement of the same rendered presentation, a successfully swapped
whole order now retains each already-decoded curve through its own original
end if longer than the catalogue slot. A real successor still applies the
earlier fade deadline or replaces the mouth channel. Timing, speaker and
priority stay on their existing admission path. No past speech is restarted
once its catalogue deadline passes, and a masked, failed or retired swap
cannot contribute new history.

The [host test](test_motion_enqueue.py) uses the actual TextureView resize and
scene logic with staged Cubism queues and an Android/EGL peer. With a synthetic
100 ms action and longer 800 ms MTNs, after the idle lookup missed, body/lip
at +310 ms were .41/.725 without a resize but .0/.0 on the old resize path.
Both now match .41/.725. Separate cases check a short mouth over a longer body,
finished curves, a genuine interrupted body fade, and independent sound and
input-priority lifetimes. Actual pixels, original media and same-device
official 2.7.6 comparison remain **NOT_RUN**. This is not a restoration of
arbitrary saved model parameters after the authored curves end.

### A bodyless winner keeps the current motion, not an undrawn predecessor

**PROVISIONAL #11 / C1–C9.** The L3
[Live2dManager](../../reference/source/com/mimikko/live2d/view/a.java)
overwrites its next-order slot even when the new order has no motion path.
On the draw, that order still routes its own sound and mouth; its body
branch is conditional on an existing path. If an earlier motion is already
playing, it continues. A superseded motion that was never drawn does not
enter the native blend queue.

An admitted bodyless order clears the pending body slot immediately.
Cubism checks the current order and native run when consuming a staged
command, not when a GL callback stages it or when the frame swaps.
Even an overdue draw running before subsequent callbacks cannot enqueue an
obsolete body or start a fade. A later valid body uses its own existing
GL delivery and authored time. A rejected action leaves the pending slot
alone. If a body was already consumed when the winner arrived, its current
successful swap still fixes its history; a failed or retired swap cannot.
Existing body tails, independent mouth and speech, volume, readiness and
order timing policy are unchanged.

The [actual-source motion probe](test_motion_enqueue.py) follows a synthetic
body, an undrawn successor and an admitted independent voice/mouth order
through the runtime and staged Cubism 2. The old body contributed a 0.9
parameter sample in both the live and replacement scene; the revised path
keeps it at zero and preserves the prior body and winning mouth. A rejected
order, successful and failed in-flight swaps, a newer body, a retired
generation, exact priority deadline, and an overdue GL draw ahead of queued
callbacks are separate controls. The prior 851 restored fade comparisons
remain active.
Installed Android playback and paired official 2.7.6 remain **NOT_RUN**.

## Original MTN text rows

**PROVISIONAL #11, body and lip.** The original Cubism 2
[MTN scanner](../../archived/decoded/smali_classes2/jp/live2d/motion/b.smali#L243-L294)
advances over ASCII indentation before classifying a row, as shown by the
[parameter dispatch](../../archived/decoded/smali_classes2/jp/live2d/motion/b.smali#L684-L707)
and [cursor increment](../../archived/decoded/smali_classes2/jp/live2d/motion/b.smali#L1005-L1013). The
[metadata loop](../../archived/decoded/smali_classes2/jp/live2d/motion/b.smali#L354-L415)
retains the last scalar separated by commas, spaces or tabs before the
line ends. The staged loader now matches these two cases. Indentation
no longer turns the FPS header into a model parameter, alters an
authored parameter ID, or removes the discrete meaning of a
`VISIBLE:` track. Per-parameter fade names stay exact. Non-finite
or otherwise malformed numeric values still fail closed; this does
not add new file kinds or change placement, admission or audio.

The [same host runner](test_motion_enqueue.py) dispatches synthetic
10 fps body and lip files through the production parser and real
staged queues. It checks indented CRLF and numeric-list LF headers,
the half-frame pose, the next authored sample, named fade override,
discrete visibility, excluded layout and invalid numeric input.
Actual role media, Android output and paired official 2.7.6
remain **NOT_RUN**.

## Signed original MTN fade metadata

**PROVISIONAL #11, body and lip.** The [L3 scanner](../../archived/decoded/smali_classes2/jp/live2d/motion/b.smali#L508-L641)
ignores negative clip-wide fades, but stores signed per-parameter fade
lengths. Its [sampler](../../archived/decoded/smali_classes2/jp/live2d/motion/b.smali#L1388-L1499)
uses a negative parameter value as an inherited side. A parameter with
both sides inherited follows the ordinary motion weight. If only one side
is inherited, the original sampler retains its distinct integer fallback.
Zero is an immediate override, not the inherit marker.

The staged reader used to reject these otherwise valid curves before they
could enter either queue. This could close an already displayed renderer
on a new named order. It now keeps the last finite numeric value, applies
the original clip-wide ranges and preserves the signed named values.
Non-finite and malformed numbers still fail, and roles, asset admission,
order timing and speech are unchanged. The [existing host runner](test_motion_enqueue.py)
covers mixed metadata, both inheritance branches, exact body samples and
the independent no-fade lip queue. It uses synthetic readable MTN rows,
not any witnessed official assets, installed Android or paired 2.7.6.

## Frame timing

PROVISIONAL #11. The L3 [renderer](../../reference/source/com/mimikko/live2d/view/b.java)
deducts draw time from a 16 ms wait. The Classic GL worker now queues
only the remainder, including the candidate’s swap in that cost. A slow
frame queues one successor, not a catch-up burst. The first draw and
accepted trial still start immediately. No work is scheduled by a sealed
trial until acceptance.

The [original model](../../reference/source/def/Live2dModel.java) reads
the [base model’s](../../reference/source/com/mimikko/live2d/framework/c.java)
zero-initialized epoch. Sway and breathing follow the [runtime clock](../../reference/source/def/bvl.java),
not time since the last texture load. Only [hair physics](../../reference/source/com/mimikko/live2d/framework/j.java)
starts a fresh local timeline. Sample the awake clock once per pose,
including gaze, while retaining elapsed realtime for the audio and motion
queues. This does not restore a retired strand’s velocity or an old touch
target. [Same-presentation gaze recovery](gaze.md#keep-the-displayed-look-through-a-same-view-native-replacement)
retains only the last displayed smoothed look and its velocity.

Run `python3 -B experiments/classic-runtime/scene_clock_host.py` and
`ClassicRenderLoopTest`. With synthetic input and a parameter double,
the original update and candidate frame slices matched on 2,880 samples
across 12 loads using staged PhysicsHair. At frame costs of 5, 15, 16,
60 and 0 ms, requested delays were 11, 1, 0, 0 and 16 ms. These are
host decisions, not measured frame rates. Compare a visible idle pose,
a resize, a full return and an outfit swap under load on Android.
Device pacing, original media and paired 2.7.6 remain NOT_RUN.

## Returning to Home

PROVISIONAL #11. The [L3 resume service](../../reference/source/com/mimikko/servant/utils/ResumeUtils.java)
and [machine names](../../archived/decoded/smali_classes3/def/beo.smali) distinguish
a birthday or morning greeting after a change of day-of-year or a previous
resume before 06:00, a short absence (over one through three hours) and a
long absence (over five hours). A pause under 150 ms of elapsed time or
master mute skips the return. At 23:00–05:59 the return updates the local
day marker but does not wake the character. The absence calculation uses
wall time and the original float divisions, not the monotonic cooldown.

For other returns [TimeCodeFinder](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/d.java)
filters by profile, flags and local minute. In resource ID order
`0x7f150019`–`0x7f15001b`, [freelancer](../../archived/decoded/res/xml/z.xml),
[student](../../archived/decoded/res/xml/a0.xml) and [office](../../archived/decoded/res/xml/a1.xml)
have separate ordered pools. No minute match falls back to all enabled
rows. One draw below 250 out of 1000 both admits and indexes the notice
after strictly more than 10 seconds. This is separate from the named
suffix lookup and does not add local reminder jobs.

Home arms the event on Activity resume, not a focus, wardrobe or EGL
restart. Unlike the old global service, only a live L3 Home window can
consume it; the wall clock is sampled on that first eligible frame, and
only an interval with a live frame records a pause. Cooldown is scoped
to this Home owner. The existing guide profile supplies career and birthday;
unparseable dates have no birthday match. The notice switches read private
preferences with L3 defaults set through [My assistant](../../docs/research/companion-audio-settings.md#unscheduled-reminders). Playback still requires a
real eligible row, priority and media admission. A miss is not rerolled.

Focused JUnit (`ClassicReturnTest`, `ClassicPerformerTest`,
`ClassicActionTimingTest`, `ClassicSessionTest`) passed 36 cases. A host
cross-check compared all 1,440 minutes × 64 masks × 3 original XML tables,
including order and fallback. Twelve preference/lifecycle controls on doubles
passed, as did the existing 30 cold-attachment assertions. The playback slice
compiled against API 35 with a Home boundary double. No default provider,
original media, real Android return/audio or paired 2.7.6 result is established.
Replay must compare actual unmute, pause/return, day transition and selected
body, lip and voice against the same original profile and variant.

## Remaining real input

The schedule above is readable and matched to the L3 named-action resource.
It is not a usable character bundle. The single missing dependency remains a
qualified, readable original variant export with a matching model settings,
ordered atlases, hit/physics definitions and the per-profile idle, tap and
flick action/body/lip/Ogg files. See [binding checklist](README.md#what-unlocks-one-real-variant).
No protected payload was opened. No new settings or service routes were
registered. The four ported literals match the tracked XML exactly. The 62
focused JVM cases passed with synthetic action rows and signature-only host
stand-ins; Android gesture timing,
original playback and official L1 parity are **NOT_RUN**.
