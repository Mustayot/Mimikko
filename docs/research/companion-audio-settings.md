# Companion voice settings

**PROVISIONAL M123 / #11.** On the existing companion section, the master
**Companion voice reminders** control is on when the saved mute bit is false.
Turning it off silences current figure audio and disables **Touch interaction
voice** without replacing that saved choice. While the master is on, the
interaction control gates speaker requests for new Home figure taps. Motion,
mouth timing and gestures continue. Re-enabling voice does not replay audio.
The control does not change system media volume. The independent setup preview
and the original-runtime boundary do not consume the new interaction choice.

[Verified, L3 static] The [M123 row builder and click handler](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85)
invert master mute, enable relevant subordinate rows when unmuted, and persist
each row independently. [Status defaults](../../reference/source/com/mimikko/servant/utils/f.java#L119)
are mute off and interaction voice on. [Wire keys](../../archived/decoded/smali_classes3/def/bep.smali)
identify the master and interaction preferences. [The controller](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L395)
checks master mute for speaker requests and checks the interaction choice for
a name containing `tap_`; the latter does not remove an available body or lip
track. The M123 slider is shake sensitivity, not volume. No reminder sources,
notices, career scheduler, original labels/layout or unsupported gestures are
being reproduced by this slice.

Existing local mute choices retain their meaning after upgrade: the UI now
shows the positive state, but the same negative bit is read and written.
[Host playback assertions](../../app/src/test/java/org/mimikko/launcher/companion/ReactionControllerTest.java)
verify that touch voice suppresses the speaker request while retaining mouth
and motion behavior, the current sound ends on master mute, and a later
permitted reaction can still speak. A matched check must reopen the settings
and Home, exercise both toggle orders, launch another app and return, inspect
sound onset/stop separately from motion and lips, and repeat with permitted
original content. L1 and Android M123 runtime: NOT_RUN.

## Sources

- [L3 M123 settings fragment](../../archived/decoded/smali_classes2/com/mimikko/servant/function/setting/MyServantSettingActivity%24a.smali), [state defaults](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/f.smali#L1031) and [order routing](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L395).
- [Home binding](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java), [classic reference ledger](classic-reference.md) and [product runtime evidence](../development/build-and-test.md#product-runtime-evidence).

## Character visibility and touch

**PROVISIONAL M123 / #11 / #33.** [The L3 settings builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85) defines separate display, touch, and position-lock switches. [The L3 defaults and accessors](../../reference/source/com/mimikko/servant/utils/f.java#L227) set display and touch on, lock off; [the archived strings](../../archived/decoded/res/values/strings.xml) describe the first two as displaying the character on the desktop and allowing character reactions to touch. The maintained surface places those two behaviors in the existing service page, not behind the figure, so a hidden or untouchable character cannot hide the controls needed to restore it. This is not a reconstruction of the original settings navigation or layout. Lock and position editing require separate evidence and implementation.

The preferences are persisted independently. Hide suspends presentation, idle and playback without removing the selected look; returning to Home and showing the character again retains the touch preference. Disabling touch leaves presentation available but rejects new physical and accessibility reactions and cancels queued gesture recognition. The fixture-only accessibility link back to settings remains non-reactive. The prepared Classic attachment also checks current visibility and touch before accepting a hit; loading and exercising an original character is still separate.

The candidate-only companion journey exercises these switches, pixel visibility, an ignored and an accepted synthetic head tap, and cold reopen on its isolated API 28 image. That is engineering verification when the run completes, not 2.7.6 behavior or layout parity. The vendor renderer, voice and original art remain NOT_RUN.
