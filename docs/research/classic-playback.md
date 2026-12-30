# Classic Home playback boundary

**PROVISIONAL #11 / #32. Playback owner available; no compatible renderer supplied.** [HomeCompanion](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java) still has its existing development fixture when unbound. The optional loader accepts only a prequalified local snapshot. No production caller supplies one, selects a character, loads a runtime, starts an original service or marks M144 ready. No original-variant, audio, GPU, timing or Android run. [Material and runtime gates](character-qualification.md) remain open.

## Binding one prepared variant

[provisional] [ClassicVariant](../../app/src/main/java/org/mimikko/launcher/companion/ClassicVariant.java) joins the [documented pack fields](../architecture/character-assets.md) §§3–4 for one skin and color. Supply a complete, separately authorized and verified pack index off-thread. Keys are exact pack-relative names. Decode `meta.json`, the selected color's `.model.json`, `action_categories.json` and `actions.json` as maps/lists with integer counts and times, retaining array order. Media values are non-null handles. Use the same immutable index for playback. No file access, decoding, integrity or permission checks are implied by a successful join.

- Bind model, physics and hits to the skin; keep textures in descriptor order under the selected color. Reject a missing required key before replacing the current variant.
- Join category ID to machine name and priority. Keep every action row, including duplicates. Resolve the declared body and voice independently. An absent or empty track field means no track; a named but unavailable track fails preparation. For the documented naming scheme only, look up optional lip by voice stem, never body. An unknown inventory is not a confirmed absence.
- Build `actions(language, level, nickname, random)` per profile. [Host tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicVariantTest.java) route a synthetic frame hit through session dispatch; no model, media decoder or Home owner ran. Reconcile C1.1 and its action bindings with an authorized L1 export before using this provisional layout. No inferred default, universal importer or backend decision.

## From a qualified export to Home

1. Off-thread, pass [ClassicPack](../../app/src/main/java/org/mimikko/launcher/companion/ClassicPack.java) a complete, trusted, read-only mapping of canonical keys to separately authorized local files. The upstream owner must verify provenance, integrity, hit definitions, profile, and model compatibility first. Android JsonReader reads only the four metadata documents above. No archive handling, loose-file discovery, content grant or automatic fallback. Discard the entire new selection on binding, decoding or resource-load failure.
2. A separately qualified renderer must use that same pack to prepare the model, ordered textures, physics and hit geometry, implement [PreparedSurface](../../app/src/main/java/org/mimikko/launcher/companion/ClassicHomePlayback.java), and queue graphics operations on the owning GL worker. Attach on the UI thread. On refusal, release the proposed surface; on success Home owns it. For every resume, publish [one immutable frame](../../app/src/main/java/org/mimikko/launcher/companion/ClassicFrame.java) at a time on that presentation, including ordered model-space regions and the exact [column-major GLES matrix](https://developer.android.com/reference/android/opengl/Matrix) for the displayed view. This adapter assumes a full-view viewport and model plane z=0. Publish null on resize, loss or non-touchable state. Pass view-local coordinates and the originating presentation on recognized taps or flicks. The inverse projection rejects singular, behind-camera and depth-clipped points. Delayed gestures and late frames cannot enter a later resume interval. A null lip key clears the prior mouth queue. No current provider, graphics load, transformation, gesture recognition or live swap is claimed.
3. [ClassicPerformer](../../app/src/main/java/org/mimikko/launcher/companion/ClassicPerformer.java) drives one Home client. The [timing source](../../app/src/main/java/org/mimikko/launcher/companion/ClassicActionTiming.java) and its unit test are unchanged from [#124 at 2f87eda](https://github.com/Mustayot/Mimikko/pull/124/commits/2f87edab6ae070dd77a2bec05c73677b6c87b63b). Supply actual time bands, not inferred defaults. After resume or completion post one idle choice outside session dispatch. A new order or pause invalidates it. At night a wake request resets the 20-second sleep-idle delay. Apply master mute to all orders and the touch preference to tap requests.
4. [ClassicVoice](../../app/src/main/java/org/mimikko/launcher/companion/ClassicVoice.java) prepares a local Ogg descriptor on one media looper. Pass the same elapsed start to motion and mouth, seek past preparation lag and drop expired starts. Stop on audible replacement, mute, focus loss or pause. Release each focus request on completion or interruption. Motion remains independent of speaker availability. These are provisional host choices, not measured device synchronization. See [MediaPlayer](https://developer.android.com/reference/android/media/MediaPlayer), [supported formats](https://developer.android.com/media/platform/supported-formats) and [audio focus](https://developer.android.com/media/optimize/audio-focus).

[Host tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicPerformerTest.java) use synthetic schedules, frame, output and clock: accepted-hit preemption, muted lip/body continuity, night wake, stale callbacks and release. [Projection cases](../../app/src/test/java/org/mimikko/launcher/companion/ClassicFrameTest.java) exercise a rotated non-square view, perspective division, clipped planes and geometry retained after the source matrix changes. Android loader, decoder, focus, visual presentation and official paired timing remain NOT_RUN locally. Check off-thread failure before attachment, slow prepare and seek, denial, stale completion during replacement, Home transitions and surface reconstruction on a qualified target.

## Motion clocks in independent worker tests

The maintained Home and M128 [surfaces](../../app/src/main/java/org/mimikko/launcher/companion/ClassicSurface.java)
share one Graphics worker. The [render loop](../../app/src/main/java/org/mimikko/launcher/companion/ClassicRenderLoop.java)
retires the prior scene on handoff. This is not a concurrent two-window
render path. The [runtime stage](../../experiments/classic-runtime/stage.py)
still isolates the temporary Cubism clock override by thread, so callers
using independent workers cannot replace or clear one another's body/lip
clock. Reset restores that thread's free-running clock; order start,
fade length, voice and physics clocks are unchanged.

The [host regression](../../experiments/classic-runtime/test_motion_enqueue.py)
uses intentionally independent synthetic workers. One worker enqueues and
samples a different order while the other is 250 ms into its body/lip
frame. The predecessor advanced the second worker's body to its final
sample (0.8). After the repair both workers match their independently
rendered controls, including when one clears its override before its peer
samples the mouth. The [source-pinned pose/hair replay](../../experiments/classic-runtime/scene_clock_host.py)
still compares the no-optional-pose path. Neither test exercises an actual
Home/M128 overlap, original character pixels, or audible 2.7.6 timing.

## Model identity and errors across renderer workers

The staged Java Cubism engine preserves one canonical object for each
deformer, drawable, parameter and part ID. The original model context
[uses reference equality](../../reference/source/jp/live2d/b.java).
Lookup and insertion form one operation when independent threads use the
stage. The four intern tables and their resets are synchronized, including
the default root deformer; entire loads and frames are not synchronized.
The last-error/read-and-clear flag belongs to the thread which recorded it.

The [host control](../../tests/ci/test_classic_render_runtime_ownership.py)
forces an interleaving between two synthetic workers immediately after a
miss. Previously the same ID could return two objects in each of the four
tables, and a healthy worker could drain its peer's error. After repair
there is one identity per ID and independent read-and-clear behavior. The
full staged source and visual probe compile against Android API 35. This
is defensive ownership, not proof of a concurrent Home/M128 failure or
fix on a device. Installed runtime and paired original 2.7.6 remain
**NOT_RUN**.

## Declared initial role state on the first draw

**PROVISIONAL #11/#32, Home and M128.** The L3
[model setting parser](../../reference/source/def/ModelSettingJson.java)
reads the ordered `init_param` and `init_parts_visible` lists from the
selected model descriptor. [Live2dModel](../../reference/source/def/Live2dModel.java)
applies them in that order after the
[base model's initial saved parameter snapshot](../../reference/source/com/mimikko/live2d/framework/c.java).
Its first update restores that saved parameter buffer before the body
and mouth queues. [Cubism's buffer copy](../../reference/source/jp/live2d/b.java)
does not restore part opacities.

An already qualified local renderer now honors those two optional fields
from the **same pinned and decoded color descriptor** at model load.
Known-model part opacities stay in the model through the first draw. The
port does not re-save descriptor parameter writes as permanent overrides:
the existing restore/body/lip/save sequence keeps its precedence.
A descriptor with no fields issues no additional model operations.
Malformed declared rows fail closed under the existing load path; lists
are bounded, model IDs stay exact, number values must fit a finite
float, and opacity must be within 0 to 1. The change adds no file keys,
poses, resources, authority, default provider, or first-frame acceptance
criteria. The original raw render loop does not call its allocated blink
helper; this change does not introduce auto-blink.

[Host](../../tests/ci/test_classic_descriptor_initial.py) drives the
production descriptor parser and actual GLES adapter load/draw methods
with a synthetic model peer and draw recorder. It checks source ordering,
opacity through two draw states, unchanged absent fields, and rejection
of malformed optional values. The source-only Android API 35 compile
also builds the adapter and recovered Cubism. The [synthetic triangle
smoke](../../experiments/classic-runtime/RuntimeSmoke.java) exercises the
actual Cubism buffer restore and separate part opacity, with GL calls
recorded rather than displayed. The tracked checkout supplies no loose
`.model.json` example; existing historical geometry notes do not record
whether either optional field was present. No protected payload or new
asset was opened. Original instance pixels, installed Android frame
behavior, actual audio, and paired official 2.7.6 remain **NOT_RUN**.

## Declared Cubism 2 part pose

**PROVISIONAL #11/#32; qualified original loader only.** The L3
[descriptor parser](../../reference/source/def/ModelSettingJson.java)
and [model loader](../../archived/decoded/smali_classes3/def/aud.smali)
read an optional `pose` setting. The [original geometry default adapter](../../archived/decoded/smali_classes3/def/bkw.smali)
does not provide a default pose. This is separate from
`init_parts_visible`, which writes a model's starting opacity only once.

When declared, the [verified visual pack](../../app/src/main/java/org/mimikko/launcher/companion/ClassicVisualPack.java)
accepts a JSON sidecar beside the selected color descriptor or in its
immediate skin directory. The exact key must already be pinned by
that same pack. Malformed, oversized or unresolved declarations fail
preparation; absent declarations do not activate pose or infer a
file. This adds no new asset, renderer admission, permission or media
authority.

The [adapter](../../experiments/classic-runtime/android/org/mimikko/launcher/companion/ClassicGles.java)
applies the declared groups after hair physics and before model update.
The [L3 L2DPose algorithm](../../reference/source/com/mimikko/live2d/framework/k.java)
uses the first valid part with a nonzero `VISIBLE:` parameter, the first
declared row when none is visible, its half-second opacity handoff and
coverage ceiling, then copies each source opacity to its links. The
adapter takes the unoverridden monotonic pose time, independent of
elapsed media time, and binds indices to the current model only.

[Host controls](../../tests/ci/test_classic_descriptor_initial.py) run
the actual visual preparation and GLES load, draw and release methods
with a synthetic pinned manifest and model. They cover absent and
invalid declarations, part ordering, opacity and links, backward time
clamping, phase order, and fresh model ownership. Original part pixels,
installed Android, real motion and paired official 2.7.6 remain
**NOT_RUN**.

### Keep an in-progress pose through a native viewport resize

**PROVISIONAL #11/#32; P1 and M128 with an expressly declared pose.**
The [L3 size callback](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali)
sets up the new projection without replacing its current model.
[L2DPose](../../archived/decoded/smali/com/mimikko/live2d/framework/k.smali)
initializes a group's VISIBLE parameters and part alpha only for a different
model and otherwise continues from its previous monotonic update. The
maintained TextureView recreates the EGL model at a size change. Previously
this also reinitialized the declared pose, snapping a partly visible
part and its linked layers to their default visibility.

The same attached, qualified role now transfers CPU-only part/linked
opacity, the pose clock and the saved values of those declared visibility
parameters from its last successful, unmasked swap. The same pose
definition rebinds indices in the new model before applying the next
body/lip sample; the saved visibility can outlive its completed motion
without turning first-pose writes into a permanent override. Coalesced
size callbacks may continue the same lineage but cannot admit a new
window, read new assets or restore input. Ordinary EGL recreation
without a size handoff, a covered/retired owner, a failed current run,
held trials and changed models do not carry this state. An unsuccessful
or retired frame never becomes the saved paint. Models without an
explicit pose are unchanged.

The [native staged host regression](../../experiments/classic-runtime/test_motion_enqueue.py)
runs the actual size callback, Scene, GLES restore operations, L2DPose port
and staged L3 motion parsers with synthetic curves. The uninterrupted
coat/face/link result at the example resize is 0.711538/0.48/0.48;
the predecessor reset to 1/0/0, while the restored model matches the
uninterrupted result. It also compares repeated callbacks before or
after an intermediate swap but before UI admission, and checks
failures, retired swaps, held frames and completed motions. The
[generated model host check](../../experiments/classic-runtime/android-visual/VisualSyntheticFixtureHost.java)
also compares two instances of the actual staged Cubism model, including
the saved visibility buffer, intermediate alphas and settled parts.
Actual installed Android pixels or official 2.7.6 comparisons are
**NOT_RUN**; this does not establish which official characters declare
a pose or supply any missing part art or motion.

## Touch confirmation during a UI stall

L3 [Live2dView.onSingleTapConfirmed](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
asks the [manager](../../reference/source/com/mimikko/live2d/view/a.java) to hit-test its current
model, not to replay old poses. The qualified Classic renderer keeps one latest completed
swap per window and coalesces UI notifications. Once the live window's first unmasked hit
frame is published, input reads the exact run's latest immutable snapshot even if its UI
notification is still queued. A moved or missing hit area cannot react at its old location.
This does not skip a graphics draw, shorten an action, or re-resolve flicks captured on MOVE.
A held transparent trial still requires its own acceptance and unmasked publication.

[Host render-loop regressions](../../app/src/test/java/org/mimikko/launcher/companion/ClassicRenderLoopTest.java)
interleave delayed confirmation with moving or absent synthetic face geometry, including
confirmation queued ahead of frame delivery, and reject stale gestures and masked trials.
This checks swap-to-input delivery, not what frame a physical compositor presented or whether
an original motion/voice played. Android latency, paired 2.7.6 and real assets: NOT_RUN.

## Body, mouth and voice belong to one consumed order

**PROVISIONAL C1–C9 / #11.** L3 [Live2dManager.a and f](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali#L472)
put each ordinary order in one next slot. The draw invokes the current
order's playSound, then its optional mouth and body tracks. The
[force-update callback](../../archived/decoded/smali_classes3/def/bkx%242.smali#L35)
is separate, not evidence that ordinary touch can play before a frame.

On the admitted L3 Home and M128 renderers, the next body, optional mouth
change and new recording now share one order selected at draw. An
overwritten order neither opens media nor leaves its mouth behind. A
voiceless order that is actually drawn still lets the last drawn mouth
and a permitted same-window recording run to their own ends. Successful
swaps, not undrawn submissions, determine the mouth and body recovered by
a replacement frame. The matching current window receives the audio
request after a successful unmasked swap. All ordinary next-slot orders
(including non-hit idle, return, shake, battery, network and non-forced
app cues) share the first native sample after their body and mouth reads
as the timeline origin for both tracks, recording eligibility and resize.
The [native sampler](../../reference/source/jp/live2d/motion/a.java)
sets both entry timestamps only on its first update. The separate dotted
priority-2 force-update route retains its existing request clock and
immediate voice opportunity. That swap requirement is a local safety adaptation,
not measured official audio onset. Muting stops or suppresses recording
without discarding the authored mouth; re-enabling does not re-arm that
pending recording. The existing same-window app-launch voice opportunity
remains immediate without acquiring a new background lease. As in the
[L3 sound dispatcher](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/g.smali#L603),
a silent forced launch does not replace sound: when it arrives after an
ordinary frame has already swapped, that frame's queued audio receipt may
still speak on its own live window. Once the silent launch draws, the
older recording may continue on that window but may not restart on a
replacement. The mouth retains the original elapsed time. A genuinely
voiced forced launch still takes precedence. Non-L3 and separately scoped
playback-rehearsal owners retain their existing path.

[Staged host route](../../experiments/classic-runtime/test_motion_enqueue.py):
the exact previous session, performer and native Scene started one
overwritten recording and sampled its mouth at 0.275; the current path
starts none and samples 0 in the same scenario. The probe also covers a
voiced frame that really swapped before a silent successor, restored mouth,
failed frames, stale receipt, mute, exact expiry, and app-launch. With
separate native and UI threads, a successful B swap followed by a silent
forced C before UI delivery restores B from zero to one audio request
while its mouth stays 0.25. After C also draws, replacing the EGL window
used to start B a second time; now B still has one audio request and the
same 0.625 mouth sample. The controls cover a delayed silent receipt,
failed silent and replacement swaps, and an eligible voiced successor.
A forced launch before B draws still leaves no B sound or mouth.
Inputs and parameters are synthetic. Actual installed Android rendering,
audible output, latency and paired official 2.7.6 remain **NOT_RUN**.

### Start an outgoing body fade on the consuming frame

**PROVISIONAL C1–C9 / #11.** The original [manager draw dispatch](../../reference/source/com/mimikko/live2d/view/a.java#L191-L215)
starts a selected body in [Live2dModel.c](../../reference/source/def/Live2dModel.java#L278-L285).
The [Cubism body queue](../../reference/source/jp/live2d/motion/d.java#L38-L67)
then shortens the previous clip to the earlier of its natural end or its
fade-out interval measured from that queue entry. An order waiting on
the UI thread has not begun an outgoing fade.

A qualified Home or M128 native draw now records when its next body
actually enters the queue, after its MTN is read and parsed. An old
body that is still running does not snap away just because the next
draw or track load was late. The initial ordinary incoming body, authored
mouth and receipt use the same post-read native sample, while the
forced-app path, existing active curves, controller admission and idle
retain their separate clocks and gates. A failed, hidden or retired
swap does not record a fade. Rebuilding the same admitted native scene
restores each successful prior fade at its own native time, including
when several bodies overlap. It cannot extend the previous clip beyond
its natural end. The legacy single-channel path is unchanged.

The [staged renderer regression](../../experiments/classic-runtime/test_motion_enqueue.py)
drives the real candidate bridge and the original Cubism queue with
synthetic tracks. The earlier fade repair changed the predecessor's
first blend contribution from 0 to 1, while the then-maintained incoming
request-clock sample was 0.56. With the ordinary first-sample correction
below, the predecessor remains 1, the incoming sample is 0, and its next
100 ms sample is 0.2. A 250 ms synthetic track-open delay likewise keeps
the outgoing weight at 1 and the incoming sample at 0; the exact 400 ms
outgoing fade boundary survives native rebuild. Simulated swap failure,
resize, multiple overlapping tails and the existing 851 native
continuity controls run without original media. Installed animation,
audio and paired official 2.7.6 remain **NOT_RUN**.

A synthetic down/up over a drawn face with a 260 ms delayed frame previously
skipped both curves' beginnings and lost a 180 ms recording completely.
The donor next slot and maintained path now both sample body/mouth at
0/0, then .15/.125 after 50 ms, and the recording sink receives one cue.
A delayed MTN read, exact receipt expiry, mute, failed swap, named-action
control and same-owner resize are checked separately. No original recording
was played; installed timing, acoustic sync and official paired fidelity are untested.

### Begin ordinary body, mouth and speech at the consumed sample

**PROVISIONAL C1–C9 / #11, P1/M128.** The donor's
[ordinary callback](../../archived/decoded/smali_classes3/def/bkx%242.smali)
writes the generic next-order slot rather than invoking immediate dispatch.
The [manager draw](../../reference/source/com/mimikko/live2d/view/a.java)
consumes it before model update, and the [motion entry](../../reference/source/jp/live2d/motion/a.java)
initializes its start/fade epoch when first sampled. This applies regardless
of the ordinary action's origin; only the existing dotted priority-2
force-update route is separate.

The native host comparison on exact parent `ed1886cd` covers named
interaction, Home return, shake, charging, Wi-Fi, non-forced dotted app
launch, automatic idle and the real outfit-change request route. Seven
non-idle orders requested at 1100 ms but drawn at 1360 ms sampled
0.36/0.65 rather than the donor's 0/0 and lost the 180 ms speech; the
pending idle also started pre-aged (0.46/0.60). All eight now match the
donor's 0/0 initial sample and 0.15/0.125 at +50 ms, with exactly one
speech request at epoch 1360 after current unmasked swap acknowledgement.
The dress-up completion remains one-shot at the existing sampled
catalogue deadline. The source distinction replaces the previous
named-request-clock control, not a restored motion's elapsed origin.
Forty-eight source-specific slow-read, expiry, mute, failed, retired and
covered receipt controls, all nine native/source test methods, the
existing 851 blend comparison and eight adjacent context, dress-up,
Home-return and direct foreground-input tests passed. The forced
clock and active/settled native history controls remain intact. This
is synthetic motion and a request sink, not installed Android
rendering, original audio, or paired 2.7.6 (**NOT_RUN**).

## An ordinary reaction gets its frame before automatic idle

**PROVISIONAL C1–C9 / #11.** The original
[manager draw](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali#L774)
consumes the pending order before its
[dispatch](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali#L481)
forwards the duration. The
[controller's cM](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L2559)
then sets the priority cutoff after that duration and schedules idle
10 ms later. The [category lookup](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L747)
uses the same cutoff. Enqueuing an order on a control thread is not the
same as consuming it on a frame.

The maintained qualified Home/M128 draw path now starts the ordinary
automatic idle timer from the order's first successful unmasked swap.
Previously a delayed graphics worker could let the enqueue-based timer
replace a tap with idle before the tap's first frame. Once the controller
accepts that exact consumption receipt, priority also follows its swap
clock, with the original inclusive cutoff and higher-priority exception.
Until acknowledgement the local bounded submission cutoff still applies.
The body/lip/audio timestamps, same-window voice policy and independently
voiced app-launch timing are unchanged. A later qualifying order still
wins before draw. A failed swap supplies no
receipt, and a retired visit or an older action cannot schedule for its
successor. A successful receipt delivered after EGL replacement on the
same presentation still proves consumption, but grants no older audio
window. The swap boundary and the elapsed admission cutoff are local
safety adaptations, not measured original service or device timing.

The [staged regression](../../experiments/classic-runtime/test_motion_enqueue.py)
runs the production owner/session, draw and repaired Cubism queues with
synthetic tracks. In the same delayed-frame scenario, the first coat
parameter is now the tap's 0.9 instead of idle's 0.4, with body 0.22
and mouth 0.30. A late tap's shown coat now remains 0.9 instead of
switching to 0.4 on a lower-priority touch before the acknowledged window
ends; that touch draws at the exact cutoff, and higher priority still
interrupts. Two-thread controls verify the exact idle deadline,
delayed UI delivery, valid EGL replacement, failed swap and retry,
newer equal-priority taps, pause and retirement. No original media,
installed behavior or paired official 2.7.6 was run.

## Silent actions during an audible line

**PROVISIONAL #11 / C4–C8.** The [L3 role manager](../../reference/source/com/mimikko/live2d/view/a.java#L198-L212)
routes each order's sound, lip and body separately. Its [sound helper](../../reference/source/com/mimikko/servant/utils/g.java#L718-L731)
returns without a media command when the order is silent. A subsequent
audible order instead reaches the [player reset](../../reference/source/def/SoundPlayer.java#L76-L93).
A silent higher-priority tap, for example with touch voice off, must not
cut off an older still-eligible regular line just because its body starts.

The local foreground player can finish that older line on the same
visible window, bounded by the older order's existing elapsed deadline,
which subsequent silent actions cannot extend. The remaining interval
is sampled after the old line's policy query returns; if that query
runs past its deadline, the line is stopped immediately. A later audible
order replaces it. Master mute, loss of the older line's source policy, focus,
or the current window still end playback; the older line cannot follow a
replacement texture once superseded. The silent action owns its own
body, lip and idle timing, and can never be replayed as speech.

[Performer host controls](../../app/src/test/java/org/mimikko/launcher/companion/ClassicPerformerTest.java)
verify silence on recreation, the original cutoff with two successive
silent actions, immediate replacement by newer speech, old-source policy
revocation, permission reads that return before or after the cutoff,
loss of a window during a policy read, and schedulers that refuse the cutoff. These are timed command
traces; installed Android, audible output, original media and paired 2.7.6
remain **NOT_RUN**.

## Ended speech on a replacement window

**PROVISIONAL #11; same-order surface recreation.** The [L3 sound dispatch](../../reference/source/com/mimikko/servant/utils/g.java#L718) issues the recording for the selected order; Android focus, the media player and a replacement texture are separate lifetimes in the local adapter. For a qualified voice, losing *only* the texture may re-seek the unfinished recording at the original body/lip clock. Receiving a negative focus notification, focus denial, decoder error callback or natural completion ends that speech order even if another texture appears before the action deadline. The next admitted order can use the same recording. Stale callbacks from a superseded player do not retire its replacement. This is a local playback lifecycle correction, not an observed L1 focus policy.

The [host playback regression](../../experiments/classic-runtime/playback-trial/voice-call-host.py) drives the real session, performer and speaker with platform doubles: the old code reopened a focus-interrupted recording, while the changed path keeps it silent, preserves body/lip dispatch, and re-seeks an uninterrupted line after a window-only change. No new provider, media, or persisted state. Device speaker, Android focus, rendered mouth/body and official paired replay remain **NOT_RUN**.

## Speech startup after prepare, seek and focus

**PROVISIONAL #11 / C4–C8.** The [L3 live model](../../reference/source/com/mimikko/live2d/view/a.java#L198-L212)
starts sound and queues the mouth and body from one selected order. The
local player already seeks to that order's elapsed offset, but Android
seek completion and audio focus can arrive much later than the offset
requested. Before starting, compare the actual stopped player position
with the same live order clock used by the body and mouth. Allow one
corrective seek when the difference exceeds a local 80 ms startup budget.
Release any focus before that seek and accept only its own callback and
a fresh focus request. If the correction is still out of range, retire
only the voice; do not restart the body, mouth, order or idle deadline.
The lease, mute/call policy and clip end remain higher-priority checks.
A loss for the pending focus request retires that utterance before a
reentrant window return; a subsequent grant for the lost request is
only returned to Android. A failing corrective seek or position read
also retires that utterance, unlike window loss alone.

The [callback replay](../../experiments/classic-runtime/playback-trial/voice-call-host.py)
runs the actual session, performer and voice classes against controllable
media signatures. Its delayed seek used to start at 38 ms with the live
order already at 228 ms. The fixed path also tests delayed focus,
an out-of-range second result, loss during correction and stale
focus/seek callbacks. The production voice compiled against Android API
35. The budget bounds the pre-start decision only, not device audio
output latency or an official tolerance. Original audio, rendered
mouth sync and paired 2.7.6 timing are **NOT_RUN**.

## Terminal player failures before speech starts

A synchronous failure to construct the player, bind its local source,
prepare it, read its duration or first playback position, seek to its
initial offset, request focus, or start it retires only the affected
utterance. Returning to Home or recreating its surface does not try that
failed line again. An ordinary texture loss can still re-seek a valid
line; an error from a superseded player cannot stop the replacement.
A new order can play the same recording, and the affected order's body
and lip queues keep their original timing.

The [host callback replay](../../experiments/classic-runtime/playback-trial/voice-call-host.py)
injects each synchronous failure. An unmodified player construction failure
reopened the line on a replacement texture. The controls also exercise a
reentrant focus failure after a newer player was installed, and an
uninterrupted line resumed at its nonzero offset. This is candidate
playback lifecycle recovery; installed Android, original speech and
paired 2.7.6 timing are **NOT_RUN**.

### Suppressed or ended audio does not return on a new texture

[Verified, L3 static] [ServantControllerService](../../reference/source/com/mimikko/servant/service/ServantControllerService.java)
sets an order's speech flag only when its policy allows it, including the
ringing/in-call check; [the sound helper](../../reference/source/com/mimikko/servant/utils/g.java#L718-L731)
does not pass a silent order to the player. This establishes that
suppression is not deferred speech, not exact device call/focus timing.

[Provisional] If the existing local sound policy denies an exact live
utterance, that utterance ends whether the decision is made by the
performer as it hands off to a replacement texture or by the media worker
during asynchronous startup. Clearing the policy and recreating the
texture does not retry it. The same applies when the observed clip has
already reached its own end, even if its body order has time left.
A reply for an older window or an older order is not a decision for its
replacement. Window loss alone can still re-seek a valid line.
The body, lip and idle clocks are unchanged; a fresh order can speak the
same recording. No telephony access, new media, or policy mapping changed.

The [callback replay](../../experiments/classic-runtime/playback-trial/voice-call-host.py)
covers ringing/call policy while preparing, seeking and acquiring focus,
short-clip end at prepare/seek/focus, and two replacements during and
after ringing. Stale policy decisions cannot retire the same line on a
new lease or a new same-recording order. These are platform doubles,
not real media. Installed audio/calls and paired official 2.7.6 are **NOT_RUN**.

## Ordinary Home return before initial idle

**PROVISIONAL #11/#40, M143/M188 → P1.** The original
[M56 resume method](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java#L243)
calls its resume services before resuming the companion manager.
[ResumeUtils](../../reference/source/com/mimikko/servant/utils/ResumeUtils.java#L64)
requests the applicable morning, birthday or absence cue in that stage.
This proves source request ordering, not observed audio timing.

Previously the maintained Home could post an idle on the held-window draw,
before the owned texture update considered a return. An equal-priority idle
could then reject the only return request for that visit. On the existing
qualified Home L3 activity path, automatic initial idle now waits until the
first current unmasked texture update has offered the return. If the return
is absent, muted, or rejected by the existing action rules, automatic idle
is permitted at that update; an admitted return keeps the same action
priority and completion deadline. An obscured, stale or masked window cannot
satisfy the gate. Each replacement texture must qualify again, without
replaying a consumed Home return. M128 and the other non-L3-activity playback
owners keep their existing idle behavior. No provider or content changes.

The [Java host probe](../../tests/ci/test_classic_home_return_order.py) runs
the real performer, priority/session and extracted Home texture-update policy:
equal priorities, return then idle, no cue, retired and covered input, replacement
window and independent M128. It does not run Android TextureView, GLES, motion or
audio; installed and paired official 2.7.6 are **NOT_RUN**.

### Measure a Home return from its last actual pause

**PROVISIONAL #11/#40, P1.** The original
[ResumeUtils.pause](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/ResumeUtils.smali#L299-L355)
records the Launcher pause's wall time regardless of whether its role
rendered. A previously recorded absence is not the clock for another
short trip out of the same Home. The maintained app used its last
persisted, rendered visit instead, which could select the long-absence
body and voice after briefly opening an app from another Home page.

The same Launcher instance now uses its latest actual lifecycle pause
when the next qualified, unmasked role frame considers a return. A
visit with no such frame still makes no new pause write. A replacement
or cold Launcher uses only the existing private record. Duplicate pauses
do not move the clock. The original time bands, other return choices,
profile settings, mute and action admission are unchanged.

The [actual Launcher lifecycle host](../../tests/ci/test_classic_return_preferences.py)
reproduces the long-absence cue after a one-minute and a two-hour
departure on the old path. The new path requests no cue for one minute
when optional reminders are off, a short-absence cue for two hours and
a long-absence cue for a genuine long departure. A fresh Activity still
uses the cold record. These are action requests with synthetic times and
no new preference writes, not installed body/lip/audio or paired
official 2.7.6 results.

## Named actions

[verified, L3 static] [ServantControllerService.ak](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L587) builds a name list and admits each category before querying. It tries the time-suffixed machine name before the plain name. During sleep, unless the name contains `sleep`, a name containing `tap_` or equal to `awake` goes exclusively to `awake`; other names go to `sleep_idle`. See [controller Java](../../reference/source/com/mimikko/servant/service/ServantControllerService.java#L296) and [name lookup](../../reference/source/com/mimikko/servant/utils/a.java#L33).

[verified, L3 static] The [row predicates](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L785) always constrain category ID, servant and language. The default salutation (`默认称呼`) additionally requires both nickname and level. A custom salutation first matches nickname **across** levels. If either preferred query is empty, retry at the current level **without** a nickname predicate. Only the first eligible nonempty result supplies the [random draw](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L242).

[provisional] Build [ClassicActions](../../app/src/main/java/org/mimikko/launcher/companion/ClassicActions.java) off-thread for one profile. Supply validated, prejoined rows in source order with category machine name, category priority on each order and independently resolved tracks. Keep duplicates. Rebuild on profile or variant change. The prepared session's `submitAction` takes sleep and time-code inputs and routes the selected row through the same dispatch as direct orders. A miss neither consumes randomness nor cancels pending idle. No actual catalog, database ordering, official time bands, weather events or general source-specific sound policy are established. Compare these and marker spelling against L1 before promotion.

## Recovered dispatch

[verified, L3 static] Direct orders enter after category resolution, random selection and service routing, for a live client and a prepared model. [ClassicSession](../../app/src/main/java/org/mimikko/launcher/companion/ClassicSession.java) accepts resolved order fields, not arbitrary URIs. Each missing binding is null. A qualified owner must validate these keys, supply the voice source's original completion-path discriminator and resolve the independent lip key; never derive body from voice or fetch missing material here.

| L3 decision | Candidate and limit |
| --- | --- |
| [ServantControllerService.ak](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L746) admits a greater priority, elapsed deadline or another live client after an order with needPlaySound false. | Reject an equal priority one millisecond before the deadline on the same client; admit at equality. Silence is based on the submitted sound decision, not actual speaker output. Only resolved in-app orders; no background or forced service delivery. |
| [Service routing](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L401) combines request, mute, sound availability and suppression. [Sound helper](../../reference/source/com/mimikko/servant/utils/g.java#L723) exits before playback when not requested. | Owner supplies the policy result including mute. An absent sound always disables voice. The session alone does not prove speaker output, focus grants or physical interruption. The fixture mute control is not a classic account setting. |
| [Manager](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali#L481) requests sound, checks the model and conditionally starts lip and body, then signals duration. [Order](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_service/ServantOrder.smali#L296) maps each zero body fade separately to 2,000 ms. | Prepared-model branch only. Request audible voice, then if a voice file exists replace lip even when muted, then dispatch an available body. Keep voice, lip and body separate. No proof of actual onset or synchronization. |
| [aud.c / eS](../../archived/decoded/smali_classes3/def/aud.smali#L1219) apply the two body fades, clear the lip queue before checking the sound path, skip a path containing `complete`, and set both lip fades to zero. | A null lip request clears only. No voice means no call to clear lip. The backend must own independent queues; no GL or vendor code is reproduced here. |
| [cM](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L2559) sets the elapsed deadline and posts idle after duration + 10 ms. [afE](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L534) resets current priority before selecting idle. | Use elapsed realtime for admission, a delayed UI callback for idle. A newer order, pause or release invalidates pending callbacks. Idle is a request, not a selected motion or evidence of completed presentation. |

## Ownership and tests

[provisional] Only an in-process owner of a separately qualified, already prepared surface may call `attachClassic` on the UI thread. The optional owner above is not installed by default. A null return leaves lifetime with the caller. Success transfers exclusive presentation to Home. The owner may submit orders on the UI thread, and release once finished. The backend must enqueue work on its owning audio/GL threads, never synchronously re-enter these callbacks and handle surface recreation and resource disposal there.

The settled Home, focus, visibility, workspace, drag and overlay gates apply independently of any bird selection. Pause cancels the timer. A backend exception or scheduling refusal closes the session and hides the surface. Detach or disposal releases it. Teardown does not represent a failed new load as a successful swap. Original reload, model-null behavior, pending orders before readiness, selection persistence, visual composition, force dispatch, asset and audio failure isolation and input hit regions are outside this contract. Compare those and actual pause/resume state separately using the [matched-device procedure](../development/build-and-test.md#isolated-reference-passes).

- [Host lifecycle tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicSessionTest.java): run the app unit tests. Check named action selection, strict priority, exact deadline, silent client replacement, missing tracks, mute, both fades, interruptions, stale idle, failure and release. Synthetic calls only.
- [L3 replay](../../tests/ci/test_java_recovery.py): run `python -B -m unittest discover -s tests/ci -p test_java_recovery.py -v` in a full checkout with JDK 17+. The [temporary probe](../../tests/analysis/ClassicOrderProbe.java.in) compiles the entire original first-party ServantOrder against parcel signatures only, the manager's prepared-model dispatch method and the controller's admission predicate, category selection and random draw, each digest-pinned. Compare 72 dispatch, 108 admission and 1,080 named action cases to the app. The model, service, clock and database are doubles. The selector uses synthetic one-to-one category joins, two seeds and equal starting clocks. Compare voice identity and random state, not Android database behavior or media. The probe checks the manager's decision to call lip, **not** the inside of the lip loader, parceling, physical timing or IPC.
- Repeat on an isolated qualified device only when permitted: verify no backend leaves the prior underlay unchanged, then bind one approved surface, settle, interrupt, open an overlay, swipe off-page, detach and recreate. On each transition inspect visible owners, stale work and audio independently. No protected inputs or devices are required by the automated tests.
