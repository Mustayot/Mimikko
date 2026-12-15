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
Pinch/drag position and accelerometer gesture recovery are not claimed.

The current prepared variant resolves the hit name through its language, level
and salutation, named time band and priority admission. Keep L3's existing
inclusive order deadline and duration + 10 ms idle scheduling, not a guessed
tap debounce. A higher priority flick can preempt a tap. A suppressed tap
can still run body and mouth; a distinct flick name does not use the L3
`tap_`-only voice gate. The same existing monotonic order start reaches
voice, body and lip. At night a tap requests `awake`; idle uses the recovered
20-second sleep interval. A replaced order cannot reenter through a late idle
callback or queued voice.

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
