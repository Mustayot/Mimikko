# Isolated exact-row playback rehearsal

**Development seam, not a readiness or playback receipt.** The
[visual probe](../android-visual/README.md) stays visual-only and the
[synthetic device smoke](../device-smoke/README.md) stays synthetic.
This experiment connects the existing verified-file/model/GLES/session/speaker
owners without opening the normal launcher or modifying its catalog,
selection record, readiness, settings or app manifest.

## Source check and synthetic controls

The call host runs the actual action, session, performer and speaker code
against synchronous Android doubles and a synthetic pack. On the host, 101
checks across 18 lip/body orders passed, including muted and call-time taps,
late focus and seek callbacks, stale focus loss and normal replacement. No
audio is decoded, and this does not qualify Android or any actual asset.

Use a preexisting API 35 compile jar and a disposable directory outside
the checkout. Use new output paths:

```sh
trial=experiments/classic-runtime/playback-trial
sh "$trial/compile.sh" "$sdk" "$new_classes_output"
java -cp "$new_classes_output/classes:$sdk" \
    org.mimikko.launcher.companion.PlaybackTrialHost "$new_synthetic_app_files"
java -cp "$new_classes_output/classes:$sdk" \
    org.mimikko.launcher.companion.PlaybackTrialOwnerHost
python3 -B "$trial/voice-construction-host.py" "$sdk" "$new_classes_output/classes"
python3 -B "$trial/voice-call-host.py" "$sdk" "$new_classes_output/classes"
```

The host uses the real pinned-file reader, persistence reader, typed
variant/category join, selection code, performer, session, guarded geometry
hit and monotonic test timer. The typed rows and opaque media bytes are
synthetic. The `ClassicPack` Android JSON parser, EGL surface and media
player are compiled but not run on host; the surface/speaker receive
commands as doubles. The synthetic fingerprint is only a fixture input,
not a reviewer attestation.

The positive case records exact idle → visible face tap → idle: the
tap's separate body, lip and voice commands get the same start/duration,
and the independent fades and idle-return offset remain intact. Controls
reject an alternate randomly chosen row, an identical order selected in a
time-coded or wake category, a wrong appearance/profile/release, a missing
selection or lip pin, a replaced lip digest and a stale window/work item.
A voice key suppressed by the existing legacy `complete` exception is not
a voiced-with-lip trial even if it names a lip file. No rejected choice
retries, rerolls or downgrades to untimed selection.

The teardown controls fail the staged factory before the voice can return,
inject listener-registration failure into the actual speech owner and check
both surface rollback and worker shutdown. They also exercise passive and
throwing failure observers, stale or reentrant render replacement, cross-thread
use and repeated close against a real session with host doubles. These do not
execute Android's listener or looper implementations.

## Next authorized disposable Android trial

Use only an already-authorized local read-only export of the original
release with independently established selector/category, exact idle and
tap orders, genuine body MTNs, Ogg and the associated lip MTN. Require their
complete [playback handoff](../first-original-action.md), with the exact
provenance and matching installed version recorded separately. A later
release audio line, original-looking geometry, self-generated receipt,
placeholders or incomplete joins must not activate this path.

The optional [trial owner](../android/org/mimikko/launcher/companion/ClassicPlaybackTrial.java)
takes a locally and independently pinned expected input fingerprint
(the same canonical input fields used by the receipt verifier). It does
not mint a receipt. Stage verified ordinary loose inputs in the existing
app-private work area. A disposable test package must supply the one
exact `classic-playback-trial-selection` record and separate, explicit
voice settings; the owner refuses a missing or nonmatching record and
never opens or writes `classic-selection`. Do not ship a default, chooser,
auto-lookup or external path, or expose either record. Preflight off UI.

The optional owner can bind once on the Android UI thread. It builds the
real `ClassicSurface` and `ClassicVoice` from the same immutable
`ClassicPack`, using the same elapsed clock as their normal runtime.
Attach the returned view only to a private test activity and drive
resume, pause, tap, and close on the binding UI thread. Wait for the exact
presented window before starting the direct native gesture. A focused
private TextureView receives a single view-local Android MotionEvent
DOWN/UP pair; no display-wide or Launcher injection. The same
`ClassicSurface` recognizer that serves normal character touch awaits
`GestureDetector.onSingleTapConfirmed` and checks the pose from that
exact window at confirmation. Owning the pointer pair alone is not a
hit. Unrelated input, pointer cancellation, a miss, focus loss or a
retired window cannot count as a trial reaction. The original proof
requirements and expected input fingerprint are unchanged. A current
render failure closes its own session even when the report observer
does not act or throws; an obsolete failure does not close a replacement.
Keep elapsed clock, local time and schedule separate. In the awake,
non-timecoded case the normal selector must choose the exact declared
idle and tap rows. Time suffix, sleep, insufficient priority or a
different random row can deny the sample; the trial never changes order,
eligibility, fade or duration. It cannot qualify an input or issue a
receipt by itself.

Run `python3 -B -m unittest discover -s tests/ci -p test_classic_foreground_input.py -v`
for host checks of the real shared surface sampler, gesture, frame
projection and confirmation, with Android transport/output doubles.
The trial observes the accepted tap separately from idle-body commands,
so an idle repeat during the confirmation wait cannot appear to be a
tap. In normal Classic input, a matching canceled UP discards the
pending gesture rather than requesting voice or motion. Actual Android
GestureDetector timing, original render and audio remain **NOT_RUN**
until an authorized disposable pass with the pinned original assets.

### Private runner: fixed handoff, no automatic staging

The separately named debug instrumentation package has one non-exported
activity and no launcher, HOME filter, permissions, network or microphone.
The activity marks its window secure before showing content. Its manifest
opts out of Android's playback capture by other apps, and on Android 10+
the isolated process also sets the platform audio policy to disallow system
playback capture before binding the player. These are platform safeguards,
not a guarantee against device-specific, privileged or physical recording.
Their runtime behavior and the secure-window pixel probe are NOT_RUN.
Its runner reads its own files directory on its instrumentation thread,
opens the exact trial once and binds the resulting immutable snapshot on
the activity UI thread. One interruption, replacement window, renderer
failure, denied face coordinate, or 75-second observation timeout ends that
run; it does not search for another coordinate, reroll, or force idle.
Run a fresh process separately for a cold-return comparison. Nothing here
changes the product provider, catalog, Home or selection.

Only for an already-established matching original loose pair, the private
files directory must already contain the no-follow selector (exact
`release:servant:skin:color`, no newline), the pinned files under the
existing verified work layout, and a no-follow `classic-playback-spec.tsv`.
Do not add these inputs to source control. The runner does not write any
of them. Its separate private preferences named `classic-private-trial-voice`
must already explicitly contain the booleans `muted=false`, `touch_voice=true`.
This does not override Android audio policy.

The UTF-8 spec (LF lines, optional last LF, maximum 256 KiB) is fixed order.
Separate fields by a tab. No command-line path or selector overrides exist.

| Row | Following fields |
| --- | --- |
| classic-playback-2.7.6-v1 | none; format identifier, not proof of provenance |
| release | approved release ID |
| appearance | servant, skin, color IDs |
| profile | language, level, salutation (last cell may be empty) |
| placement | 16 ordered matrix floats |
| gaze | scale X, scale Y, offset X, offset Y |
| surface | measured viewport width and height, pixels (each 1–4096) |
| face | measured X and Y in that viewport, pixels |
| local-time | reference sample local HH:mm, awake and outside the supplied bands |
| band | start HH:mm, end HH:mm, code; 1–64 ordered reference schedule rows |
| idle, then tap_face | priority, duration ms (1–60000), voice, lip, body, effective fade-in and fade-out ms; use `-` for an absent optional track |
| expected-fingerprint | independently supplied canonical V2 input fingerprint |
| pin | relative input key, byte length, lowercase SHA-256; one row per file |

Source checks: use the compile / host commands above. For a later explicitly
authorized disposable build, `sh "$trial/build.sh" "$new_build_output"` uses
the existing local API 35 SDK/build-tools profile. It packages only selected
class files, no media, smoke fixture or launcher entry point. The runner is
`org.mimikko.classicplaybackprobe/org.mimikko.launcher.companion.PlaybackRunner`.
It takes no input arguments; building does not stage, install or run anything.

**How to read an observation:** the sequence result counts real body
commands, one synchronous coordinate admission and the next ordinary idle
body on one uninterrupted presented window. Elapsed millisecond offsets are
UI observation times, not frame-exact source timings; −1 means unobserved. Pixel change is a separate
two-copy 64×64 TextureView comparison across distinct latched timestamps
during that action; it cannot attribute a change to a specific motion or
prove lip sync. A player observation requires two increasing positions from
the *same* currently playing touch request on the media looper. Neither an
event nor pixel change implies audio played. Advancing player position does
not establish physical audibility. False means not observed, including
short clips that elude sampling. The harness uses temporary in-memory view
samples and reports only observations and status. It does not save or export
frame images, recorded audio, private paths or identifiers. Independent
audible/official-side observation,
whole-variant comparison and cold-process reentry remain outstanding.
