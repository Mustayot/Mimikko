# M218: choosing the signal for a schedule alert

The local #14 Planner and Duty Roster already share the M220/M221 editor
and the generation-owned M222 due reminder screen. This work does not
change when Android schedules or delivers a notification.

## Recovered source boundary

- [L3 RingType](../../reference/source/com/mimikko/mimikkoui/schedule_library/enums/RingType.java)
  defines companion, default, custom and vibrate in that order (0–3).
  [ScheduleEditActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleEditActivity.java)
  `axa` opens its sound choices, `c(Dialog)` separates Choose for custom
  audio from OK for the other choices, and `onActivityResult` binds the first
  returned item only to its own audio-picker request. The original uses
  broad storage permission and a path string. Those are not suitable
  mechanisms for the maintained Android target.
- [AudioPickActivity](../../reference/source/com/mimikko/schedule/utils/audiopicker/AudioPickActivity.java)
  starts with a canceled result, supports a single selection for this
  caller, rejects an empty confirmation, and returns the selected record
  after OK. The native system document picker is the maintained substitute
  for enumerating the original music library. It is not the original
  library layout or permission dialog.
- [L3 playback dispatch](../../archived/decoded/smali_classes3/def/bkr.smali)
  distinguishes no sound for vibrate, companion voice, and default/custom
  alarm audio. [AlarmScreenActivity](../../reference/source/com/mimikko/schedule/activity/AlarmScreenActivity.java)
  starts a signal on the due screen and stops it on exit. The independent
  notification channel, lock-screen behavior and companion assets remain
  outside this batch.

## Candidate journey

**PROVISIONAL #14/#33.** Planner and Duty Roster share the sound row in
their M220/M221 form. The four original modes stay in source order.
Companion voice is available only for an original role meeting the
[foreground requirements below](#an-original-roster-voice-on-the-due-screen).
Vibrate only requires a device motor. **No
additional sound** preserves the existing notification behavior. The
ordinary sheet now uses the [L3 bottom container](../../archived/decoded/res/layout/lq.xml)
and [ring control](../../archived/decoded/res/layout/lu.xml) as source evidence:
a 300 dp sheet, five visible cyclic rows, 15 sp and atmospheric fading, and
one confirmation action in the heading row. The action reads **Choose** only
for Custom and **OK** otherwise; a swipe, tap, keyboard arrow or supported
accessibility scroll moves the sheet selection without changing the draft.
Motion is bounded to a finite snap. A second pointer, cancel, window focus
loss or detach cannot settle an old gesture, and the button cannot submit an
unsettled choice. The unavailable companion/motor and no-additional-sound
policies stay explicit in the maintained sheet. Appearance uses accessible
candidate colors and no historical art.

Default alarm sound stages Android's configured alarm tone. **Local
music** opens a single system audio document picker with a local-only
request; its provider owns the actual document surface. Only a
single consistent explicit external content URI with a read and
persistable grant can stage. [L3 request 768](../../archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleEditActivity.smali)
returns to SERVANT on cancel only when the previous custom path is
empty. The candidate restores that draft mode, shown as unavailable when
there is no eligible original role. There is no substitute playback or grant. A known prior custom source
stays selected, even when merely staged. Unknown stored sources,
malformed OK results, wrong request codes, and retired owners are
not treated as a cancel with a known-empty path. Picking or canceling
the document does not commit. An Activity recreation may abandon an in-flight
picker result; it cannot move it to another draft.

Save writes the time, recurrence and chosen mode in a single SQLite
row for the exact generation. The v8 migration leaves old rows
unchanged. A custom document read grant is acquired only on Save,
and failure leaves the editor open. A private Planner-only ownership
journal retires unused grants after replacement/deletion or a stopped
process between acquisition and Save. Two tasks can share a source.
The app stores the selected URI, which may contain a provider filename,
but stores no separate filename, audio copy or write permission.

An explicitly opened and focused M222 screen can use the selected
foreground signal once, with a 30-second cap. The exact alert
generation and current custom read grant are checked before loading;
a stale, no-longer-focused or paused screen cannot begin a sound.
Clear and Delay stop the screen signal. A lost source is unavailable,
never replaced with another audio file. Only bounded work prepares
audio and cancellation is cooperative. Android notification sound,
posting, scheduling, and the existing exact-generation action
transactions are unchanged. This is not background ringing or native
lock-screen wake.

### Fresh manual roster form defaults (M220 → M221)

[Verified, L3 static] [ScheduleNewTaskActivity.j](../../reference/source/com/mimikko/schedule/activity/ScheduleNewTaskActivity.java)
uses the first twelve visible types and passes
[ScheduleUtils.produceSchedule](../../reference/source/com/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils.java)
to the editor with `initSchedule=true`. Its entity starts with SERVANT,
vibration enabled and no custom path. The injected fresh editor reads that
entity, selects the vibration switch in `awQ`, and [layout be](../../archived/decoded/res/layout/be.xml)
starts the signal row with `zl` (助手语音). This is the manual M220 route,
not the separate automatic GOODNIGHT scheduling helper.

[Provisional] A newly opened typed roster form stages the Companion voice
choice only when the currently qualified immutable role supplies an eligible
awake cue for that exact template. Discovery obtains a read-only identity
check without selecting or opening a recording. If unavailable, the row
explicitly displays **No additional sound (default Companion voice
unavailable)**; this is a safe adaptation to missing original content, not
a substitute signal or a promise of future speech. A later qualified role
does not automatically promote this fallback. If the original staged role
is retired, even by another eligible role, the default falls back visibly;
the next Save requires another explicit review, never silently borrows the
replacement. An actual user selection from the current tone sheet remains
the separate existing choice path.

The original vibration default is staged visibly only on a motor-capable
device, and can be switched off. Opening, canceling, covering the form or
retrieving a document cannot write the draft or play a signal. A canceled
custom picker retains this fresh default (or its visibly unavailable
fallback); only an explicit current Save commits the reviewed choice.
Existing saved reminders, edited tasks, untyped Planner forms, permission
grants, reminder/notification scheduling and foreground signal policies
are unchanged.

The [native form probe](../../tests/ci/test_schedule_editor_page.py) compiles
both production editor classes; before this change, all twelve manual
templates displayed UNCHANGED with vibration off despite an eligible role
and motor. The corrected forms display the original staged defaults. The
host covers each explicit Save, Back, missing/foreign role or cue, no motor,
retired role and cover, fresh review, user tone/vibration override, custom
document cancellation, generic and preexisting form boundaries. The
[role source probe](../../tests/ci/test_classic_roster_alarm_voice.py) also
checks all twelve exact cue proofs and their invalidation without reading
media or choosing an action. These are synthetic platform and role inputs;
actual installed vibration, role playback and paired official 2.7.6 remain
**NOT_RUN**.

### An original roster voice on the due screen

**PROVISIONAL #11 / #14 / M218 → M222.**
[L3 ScheduleType](../../reference/source/com/mimikko/mimikkoui/schedule_library/enums/ScheduleType.java)
and the [beo action constants](../../archived/decoded/smali_classes3/def/beo.smali)
supply the cue names for the 12 supported visible roster types. For example, school departure
uses `school_go`, a dated appointment uses `invite`, and the Custom roster
template uses `schedule`; an untyped Planner alarm is not any of those.
[L3 bkr](../../archived/decoded/smali_classes3/def/bkr.smali#L860)
passes the awake visible schedules' action to the alarm stream. The original
[foreground Activity](../../reference/source/com/mimikko/schedule/activity/AlarmScreenActivity.java)
passes its sleep flag to the same dispatcher. At night a visible Companion
occurrence selects Android's `TYPE_ALARM` default on the alarm stream, not a
role clip. The legacy delivery service is not activated by this port.

The M221 wheel can now stage **Companion voice** when the current qualified
original role exposes an effective voiced row for that exact roster type and
profile in a reachable awake time band (or in the base category when it can
win). The original controller tries the time-coded category before the
base. Picker discovery does not roll an action or open media. A timed-only
cue can play in its exact matching band; it plays nothing outside that band,
and a silent matching timed row still does not fall back to base speech.
A timed-only cue does not authorize the separately qualified nighttime
system tone. It stages the existing mode only; Save continues to own all durable
writes. A role retiring while the picker is open cannot authorize a stale tap.
No language, level, nickname, or media is inferred. On an explicitly opened
current M222 notification, an awake/open and focused screen may play one
selected row of that role. Restoring the same delivered screen from Android
saved state does not replay or retry an original cue, even if it did not
play on the first opening. A new tap on the same still-open notification
can play it once. The restored screen retains its delivered identity and
ordinary audio modes, vibration, timeout, Clear and Delay behavior. No
donor task or orientation flags are copied. The native alarm player's bounded
prepare, focus, and retirement path reads its pinned recording without a
directory scan, document grant, provider load, or body/lip request.
Its start still checks the exact generation, role, master mute and call mode.
For a fresh delivered Companion occurrence during 23:00–05:59, the same
currently qualified typed role instead permits one existing Android default
alarm signal. The maintained guard still respects master mute and call mode,
requires the same role and generation through start, and gives no new source
grant. It does not select, decode, or play a role clip during sleep or change
the saved tone. A missing or silent awake row, unset system tone, unqualified
role, normal inspection, restore, or retired owner cannot create a replacement
recording or play a different sound. Explicit default/custom alarm signals,
notification delivery, scheduling, Clear/Snooze, and vibration are unchanged.
That scope does not import the original controller's global priority, alert
service, background playback or official L1 timing.

The [focused route](../../tests/ci/test_planner_alarm_journey.py) reproduced
a current eligible Breakfast alert never requesting its qualified source.
It also drives the exact immutable notification and Activity creation path:
a restored Activity cannot add a role selection or audible start, while a
fresh explicit visit to the same occurrence can. The [owner test](../../tests/ci/test_alarm_tone_sheet.py) covers retired and
exact scoped choices, and the [source test](../../tests/ci/test_classic_roster_alarm_voice.py)
covers the exact cue/profile, one row selection, immutable bytes, local
policy and replacing the binding before playback can start. It reproduces
the missing Breakfast cue when the exact voice profile has only
`breakfast_morning`, and verifies the fixed picker and awake selection,
sleep-only and shadowed bands, mute, and no new nighttime fallback. The
[player regression](../../tests/ci/test_classic_roster_alarm_playback.py)
exercises the actual preparation worker and its start/focus fences, including
a separate bedtime system source, absent configured tone, and mute, generation
or role changes before start. Host inputs are platform peers and dummy
descriptors; no real audio or renderer ran. Installed Android decoder,
alarm delivery/audio and paired official 2.7.6 remain **NOT_RUN**.

### Foreground vibration

The L3 editor's `awQ` and `c(Dialog)` hide the separate switch and force
it on for Vibrate only; other sound modes retain the choice. The original
[utility](../../reference/source/com/mimikko/common/utils/i.java) `cw`
uses a one-second pause followed by two seconds on. With the normal
`VIBRATE` permission, the maintained screen uses ten such cycles instead
of an unbounded repeat. One foreground owner cannot cancel a newer
owner's waveform. Focus loss, pause, Clear or Delay stop both channels.
The motor is independent of audio preparation or playback failure. Missing
hardware disables new opt-ins, and a rejected start leaves actions usable.

Version 9 adds `alert_vibrate` to the same generation-owned row; existing
rows default to off, including custom sounds. Editing only that switch
does not need a new picker grant. On a disposable Android profile, compare
Vibrate only → Default → Local music, switch off and back on, Save, cold
reopen and focus loss. Check both no-motor and motor-capable devices;
the host controls only exercise dispatch, ownership and the waveform,
not OS policy, physical vibration or exact 2.7.6 timing.

## Evidence and next comparison

The ordinary native sheet is verified against synthetic motion, draw, focus,
keyboard and accessibility controls and exact schedule-editor dispatch: cyclic
wrap, tap and drag/fling settle; retired, multi-contact and cancelled gestures;
and one explicit choice without draft changes on open or cancel. A scoped
Java check against public API 35 compiled the actual sheet and picker binding.
Installed wheel gestures, IME/focus, TalkBack and the paired original 2.7.6
comparison remain NOT_RUN. The document picker and audio/content boundary do
not change.

The pinned [official 2.7.6 APK](classic-reference.md#reference-pins)
matches SHA-256 `3f556a60d6298db063e6fab71b661fd58ae9f96e6a94be515ed6771a0ab64f1e`.
Its classes2 DEX contains all four original route/type descriptors.
AAPT2 identifies layouts `a6` (audio picker), `be` (schedule edit),
`a3` (alarm screen) and `lu` (wheel) at the same IDs as L3. The
official `yb`, `yd`, `zr` and `zz` strings match L3. The [L3 wheel
initialization](../../archived/decoded/smali_classes3/def/bkr.smali#L43-L53)
establishes the four Chinese labels. This is static evidence.

The [ownership/result probes](../../tests/analysis/run-alarm-tone-probe.py),
[SQLite controls](../../tests/ci/test_alarm_tone_storage.py), and existing
[M221](../../tests/ci/test_schedule_form.py) and [M222](../../tests/ci/test_planner_alarm_journey.py)
host regressions cover local round trip, cancel, stale/double results,
Save snapshot, shared permissions and exact-generation foreground
ownership. Scoped API 35 and AAPT2 checks are not an installed run.
Android documents, audible playback, vibration, lock-screen and paired
official behavior remain **NOT_RUN**.

On a disposable offline device, choose a short synthetic audio document,
Back once from the picker and once from the form, then choose and Save.
Cold-reopen the task. When a current synthetic reminder becomes due,
open M222 and verify that losing focus, Clear and Delay stop the added
signal. Repeat for a shared/revoked source. Check the Android notice
independently and do not use real personal audio.
