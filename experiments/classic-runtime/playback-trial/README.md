# Isolated exact-row playback rehearsal

**Development seam, not a readiness or playback receipt.** The
[visual probe](../android-visual/README.md) stays visual-only and the
[synthetic device smoke](../device-smoke/README.md) stays synthetic.
This experiment connects the existing verified-file/model/GLES/session/speaker
owners without opening the normal launcher or modifying its catalog,
selection record, readiness, settings or app manifest.

## Source check and synthetic controls

The call host runs the actual action, session, performer and speaker code
against synchronous Android doubles and a synthetic pack. On the host, 99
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
presented window before exercising the coordinate probe. A current render
failure closes its own session even if a report observer does not act or
throws; an obsolete failure does not close a replacement run. It asks that
frame to resolve a face tap, not a synthetic role flag or forced action
name. Drive elapsed clock, local time and the schedule as distinct
inputs: in an awake, non-timecoded run, the normal selector must choose
the exact declared base rows. A time code, sleep redirect, stock
priority rule, or alternate random row can deny the sample as it would
in normal playback. It never changes order, eligibility, fade or duration.
The next instrumentation must collect actual pixel, motion and independently
audible playback evidence with lease invalidation and cold reentry before
any separately reviewed readiness decision. **APK, installed Android
playback and official paired acceptance were NOT_RUN here.**
