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

## My assistant entry

[Verified, L3 static] The P9 [user-card presenter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L192-L197) selects `/servant/my` directly or via a preparation page. [MyServantActivity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L238-L240) opens `/servant/settings`. The [M123 builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85-L126) controls the master and individual choices separately. The provisional local path is **Service page → My assistant → Assistant settings**. The dialog and Home bind the same private M123 preferences. While attached, Home updates its audio controller when either preference changes; while mounted, the dialog reflects external edits without writing them back. Changing an option applies at once, Back returns to My assistant, and reopening shows the current values. Detaching the service page closes both dialogs; reattachment permits a new session, but not after terminal disposal. Assistant settings also mounts the independent Home display/touch controls below. The settings path does not run a model or account check. The appearance rows below use a separate local route.

The focused [host regression](../../tests/ci/test_my_assistant_entry.py) exercises the P9 route and exact controller against platform signatures: opening causes no writes, each user change reaches the current Home owner once, master mute gates entry to the touch choice without replacing it, returning and reopening retains the choice, external edits refresh both control pairs without extra writes, a delayed callback cannot let stale touch input bypass master mute, detach releases mounted dialogs, and stale controls cannot write or reopen after disposal. The exact shared preference binding was exercised with the route; Home’s attachment and playback callback source wiring was also checked. It does not emulate Android windows, state restoration or sound. In an isolated install, open the service card, change touch then master, Back twice, verify the existing Home settings, and cold-reopen both routes. Compare the original preparation branch, settings list, labels and Android focus separately. This route, native sound and the official 2.7.6 comparison are NOT_RUN. No new character data, hidden M123 controls or original renderer are supplied.

## Outfit change reactions

**PROVISIONAL M123 → Classic Home, #11.** My assistant now includes outfit,
shake and battery choices in the [L3 order](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85-L116).
The master disables these switches without erasing their selections. Shake
and battery share the Home voice gates. The outfit choice starts off
([status initialization](../../reference/source/com/mimikko/servant/utils/f.java#L84-L87)).
The Chinese labels use [archived string IDs](../../archived/decoded/res/values/public.xml)
0x7f120528, 0x7f12052a and 0x7f120525. The explanation of required actions
and the English translations are provisional.

The [appearance presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java#L110-L119)
checks a changed outfit ID, successful apply and the saved choice before
[requesting dressup](../../archived/decoded/smali_classes2/com/mimikko/servant/function/appearance/b.smali#L432-L465).
This is an order gate, not just a volume setting. The candidate sends that
request from the newly accepted L3-enabled Home session after the durable
wardrobe change. Startup, color-only changes and rejected replacements do
not trigger it. Master mute still gates speech. Existing sleep, time, action
priority and catalog checks apply. There is no replacement track or retry.

Host tests exercise [settings](../../tests/ci/test_my_assistant_entry.py),
[Home acceptance](../../experiments/classic-runtime/startup-host/cold_start.py)
and [action selection](../../app/src/test/java/org/mimikko/launcher/companion/ClassicPerformerTest.java)
with doubles or synthetic orders. A newly started voice must not be
restarted by window restoration. A real dressup row, Android output and
paired 2.7.6 behavior remain unverified. Compare fresh defaults, successful
outfit and color transitions, denied changes, mute and window recreation
with matched content; record audio separately from body and lip motion.

## Unscheduled reminders

**PROVISIONAL M123 / #11.** My assistant → Assistant settings →
Unscheduled reminders opens the [L3 link](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L96)
even if the general voice switch is off. This edits the selection; it does
not unmute the character or trigger playback. Back returns to settings.

The [L3 category builder](../../reference/source/com/mimikko/servant/function/setting/ServantNoticeSettingActivity.java#L43)
lists occupation (1), formal (2), cute (8), other people's birthdays (16)
and occasional daily reminders (32). The [saved mask](../../reference/source/com/mimikko/servant/utils/f.java#L98)
defaults to 59. The switch starts on; turning it off disables these rows
without clearing selections. The [original bit operation](../../reference/source/com/mimikko/servant/utils/f.java#L532)
preserves unseen flags. Chinese captions follow IDs 0x7f120530–0x7f120536
in the [resource index](../../archived/decoded/res/values/public.xml) and
[archived strings](../../archived/decoded/res/values/strings.xml#L1486).
The scrolling dialog and English translations are provisional.

The [Home return selector](../../experiments/classic-runtime/action-input.md#returning-to-home)
reads the same choices on the next eligible frame. Disabling the pool does
not suppress morning, the user's own birthday or absence responses. No
timer, media or service was added. The focused route probe checks stored
bits, delayed notifications, stale dialogs and the active noon action pool
on host doubles. Device playback, native dialog behavior and paired 2.7.6
comparison remain NOT_RUN.

## My Assistant outfit and color

**PROVISIONAL, #11.** The L3 [layout bindings](../../archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali#L1734-L1753)
identify separate Outfit and Outfit color rows. The [click subscription](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L181-L192)
dispatches them through distinct handlers ([`axX`](../../archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali#L314)
and [`axY`](../../archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali#L605)).
This supports recovering separate entries, not default ownership, layout, label styling, or original installation.

**Service page → My assistant** exposes those entries beside **Assistant settings**.
With the current unconfigured original source, either opens a local unavailable
notice, with no Retry, appearance list, network request, package-version write,
or substitute choice. If desktop character display is disabled, the entry
instead describes that setting. A future separately qualified current Home
attachment can show its ordered outfits or the selected outfit's colors,
respectively. An eligible configured source can be retried locally if no
original is attached. These rows do not participate in first-run preparation
and do not register a provider.

Dismissal returns to the same My Assistant dialog. Leaving it, opening voice
settings, or detaching drops only the owned apparel dialog and any unadmitted
request. After successful staging, Apply dismisses the exact parent to let
the existing Home first-frame transaction run; stale or invalid staged
bindings cannot dismiss a replacement parent or persist a new choice. File
and appearance validation and persistence still belong to the established
Home attachment and store. No original card shopping or additional M123
settings are implied.

Verification: `python3 tests/ci/test_my_assistant_entry.py` (four methods, 43
host dialog/ownership and M123 assertions); `ClassicWardrobeStatusTest` and
`ClassicWardrobeTest` (20 JVM cases together, including unconfigured source,
invalid-model rejection, cancellation, compare conflict and cold reload of a
synthetic catalog). 67 assistant/companion Java sources compiled against API
35 and RecyclerView with Launcher/adjacent module and resource signature
stand-ins; AAPT2 compiled the one updated layout. No APK or Android run.
Native window focus, TalkBack, real appearance/model selection, L1 behavior
and 2.7.6 paired fidelity remain **NOT_RUN**. See
[original material qualification](character-qualification.md).

## Sources

- [L3 M123 settings fragment](../../archived/decoded/smali_classes2/com/mimikko/servant/function/setting/MyServantSettingActivity%24a.smali), [state defaults](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/f.smali#L1031) and [order routing](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L395).
- [Home binding](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java), [classic reference ledger](classic-reference.md) and [product runtime evidence](../development/build-and-test.md#product-runtime-evidence).

## Character visibility and touch

**PROVISIONAL M123 / #11 / #33.** [The L3 settings builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85) defines separate display, touch, and position-lock switches. [The L3 defaults and accessors](../../reference/source/com/mimikko/servant/utils/f.java#L227) set display and touch on, lock off; [the archived strings](../../archived/decoded/res/values/strings.xml) describe the first two as displaying the character on the desktop and allowing character reactions to touch. [The L3 row categories](../../archived/decoded/smali_classes2/com/mimikko/servant/function/setting/MyServantSettingActivity%24a.smali#L587-L636)
and [mute gate](../../archived/decoded/smali_classes2/com/mimikko/servant/function/setting/MyServantSettingActivity%24a.smali#L750-L760)
place display and touch under Other companion settings and bypass mute for that
category. The maintained **Service page → My assistant → Assistant settings**
groups the two supported voice rows above the separate **Other companion
settings** section. Show and Touch remain usable when the voice master is off
and do not change its voice preferences. The same store still backs the
existing service-page checkboxes, so a hidden or untouchable figure cannot
prevent access to its settings. Both binders belong to one exact dialog
instance; Back, detach and disposal revoke both, and old dismiss callbacks
cannot remove a new binding. This is not visual parity or recovery of every
M123 row. The [position lock and reset](../../experiments/classic-runtime/m123-display.md#home-position)
are provisional for a qualified local Home view. No additional reminder rows are advertised by this route.

The preferences are persisted independently. Hide suspends presentation, idle and playback without removing the selected look; returning to Home and showing the character again retains the touch preference. Disabling touch leaves presentation available but rejects new physical and accessibility reactions and cancels queued gesture recognition. The fixture-only accessibility link back to settings remains non-reactive. The prepared Classic attachment also checks current visibility and touch before accepting a hit; loading and exercising an original character is still separate.

The candidate-only companion journey exercises these switches, pixel visibility, an ignored and an accepted synthetic head tap, and cold reopen on its isolated API 28 image. That is engineering verification when the run completes, not 2.7.6 behavior or layout parity. The vendor renderer, voice and original art remain NOT_RUN.


**Host verification of the My Assistant mount:** five methods in
`python3 tests/ci/test_my_assistant_entry.py` passed, including 56 host
assertions of route ownership and voice/display changes. The probe exercises
the exact M123 and Home preference binders with Android signature doubles:
under master mute, the two controls still update Home independently;
detachment during show, delayed stale dismiss, Back, and reopen do not leave
or retire the wrong owner. The preexisting
[`display-controls-host.sh`](../../experiments/classic-runtime/display-controls-host.sh)
also passed six behavior groups and three fresh-process file-backed persistence
phases. Four production source files compiled against Android API 35 with
symbolic resource IDs. Grouping XML was inspected by the host test; resource
and full APK builds, actual Android modal rendering, TalkBack, focus,
cold Android restart, and L1 comparison are **NOT_RUN**.
