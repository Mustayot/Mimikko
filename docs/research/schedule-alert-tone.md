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

## Checkpoint: private mode and picker ownership

[AlarmTone](../../app/src/main/java/org/mimikko/launcher/planner/AlarmTone.java)
retains the four source identities without guessing a signal for records
that did not choose one. A missing or invalid custom source is unavailable,
never permission to choose a different sound. Single data/clip results must
agree, use a bounded external content URI, and cannot select an own-app or
another Android user's authority. An editor must own the one consumable
selection request before a choice can stage. Closing or replacing the owner
retires its request. Nothing in this checkpoint requests a permission,
writes a reminder, mounts a new UI, or plays audio.

`python3 -B tests/analysis/run-alarm-tone-probe.py` exercises the pure
production mode and result contracts on a JVM. Android, actual audio and
paired official 2.7.6 remain **NOT_RUN**.
