# Foreground battery reactions and M123 voice

**PROVISIONAL #11/#33.** [L3 BatteryReceiver](../../reference/source/com/mimikko/servant/receivers/BatteryReceiver.java)
requests `charging` on power connection. On a real plugged-to-unplugged
`BATTERY_CHANGED` transition it selects `charged` at a fraction of **0.80
or higher**, and `lowpower` at **0.20 or lower**. These are action names,
not claims that charging completed or that Android delivered a low-battery
notification. Ordinary percentage updates, charging-source changes and
startup sticky snapshots are not reactions. The implementation rejects
malformed charge readings and does not replay that transition later.

The original [M123 builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
and [preference lookup](../../reference/source/com/mimikko/servant/utils/f.java)
supply the default-on `key_servant_battery_notice` speech preference and
separate normal notice/system-notice gates. The localized battery-voice row is
shown only on the attached qualified L3 companion. Master mute disables
editing without discarding the saved battery choice. Turning off the battery
voice keeps admitted body motion and lips, while an off system-notices gate
rejects the whole event. System-notice preferences are honored as default-on
when not set; their separate screens are not reconstructed here.

A proven visible Home presentation owns the Android receiver. It registers
only protected local battery/connection actions, does not poll or contact a
service, and does not request a permission or declare a manifest receiver.
The initial sticky status is a silent baseline. The foreground stream
deduplicates connect delivery for the same power episode. An authoritative
unplug signal or fresh zero resets that latch even if no plugged sample was
observed; it cannot produce a charged/lowpower order without an observed
plugged-to-zero level transition. Closing, resizing,
leaving the page or replacing the renderer discards that window's receiver and
any in-flight state. A late callback cannot reach the new window. This is an
intentionally foreground-only adaptation of the old always-running service;
events that happen off Home are not replayed or heard on return.

The existing catalog, time suffixes, sleep redirect, priority, independent
body/lip tracks and monotonic start clock apply. A battery event at night requests
sleep-idle rather than faking a wake tap. The battery voice preference is
checked at dispatch and before asynchronous media start, independently of
touch or shake. Nothing is registered for the ordinary build or synthetic
smoke fixture.

This slice needs the same [readable matching variant](README.md#what-unlocks-one-real-variant),
with its actual battery rows/media for comparison. Compare an already-plugged
open, repeated percentages, exact threshold unplug, muted and voice-disabled
actions, and an unplug while another app is open with an approved disposable
2.7.6 pair. Do not simulate physical effects with system broadcasts on a
normal device. Actual sensor/device behavior, TalkBack, original playback and
L1 fidelity remain **NOT_RUN**.
