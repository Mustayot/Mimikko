# M123 companion display and touch

**PROVISIONAL L3 / #11 / M123.** The [original settings builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
puts Show and Touch in category 2, **Other settings**, after the voice
section. Its mute check only disables category 1 rows. The source string
IDs resolve through [public.xml](../../archived/decoded/res/values/public.xml)
to the archived [Chinese strings](../../archived/decoded/res/values/strings.xml):
voice section `0x7f120551/a_6` 助手语音提醒, other settings
`0x7f12054e/a_3` 助手其他设置, Show `0x7f120549/a9y` 是否展示角色,
and Touch `0x7f120553/a_8` 触碰开关. The three existing candidates match
the Chinese source. The new `classic_companion_voice_section` label matches
the archived Chinese voice heading; its English wording is a translation,
not a recovered official English label. The candidate already
has both display switches in Home's companion controls. The same private
preference keys now drive both those controls and an optional M123 dialog
owner, without requiring Home to own the currently focused window.

Turning Show off cancels Home's preparation and any uncommitted wardrobe
trial, retires visible playback and hides the underlay. It does not erase
the last valid appearance or change touch/voice preferences. Turning it on
uses normal Home eligibility, settled presentation and readiness; it cannot
enable missing original content. Touch off clears the admitted gesture/gaze
and blocks new taps or flicks without changing master or touch-voice settings.
Leaving a dialog or rebinding Home does not read from stale view state or
replay a previously canceled gesture. Changes from a detached dialog are
ignored. No new service, permission, event authority or replacement content.

## P9 and wardrobe integration boundary

The current [P9 My Assistant route](../../app/src/main/java/org/mimikko/launcher/assistant/MyAssistantRoute.java)
mounts only its existing voice rows. When C owns the downstream M123 mount,
use the localized `classic_companion_voice_section` heading before the
existing voice controls, then add the separate **Other settings** group with the existing
`companion_show_character` and `companion_touch_character` labels. Bind
`new CompanionDisplayControls(CompanionVoiceControls.preferences(context),
showView, touchView, currentDialogOwner)`. Attach only after that dialog
shows; detach before dismissal, detach of Service, or route disposal.
Keep the previous voice binder and existing Back transition. Do not make
Show or Touch subordinate to mute and do not put this group in the
launcher-skin or fixture entry. The launcher-owned route is not modified here.

Wardrobe is a distinct My Assistant apparel entry, not **Other settings** or
P9's launcher-skin tile. Keep it dormant until an explicit P9 owner handoff
and a [qualified readable pair](README.md#what-unlocks-one-real-variant) with
the independent digest/profile/placement/gaze/idle/tap/Ogg proof V2. Never
pass a nested M123 dialog button to `HomeCompanion.openClassicWardrobeFromSettings`:
it has a different Window token. Dismiss the settings/menu through their
own lifecycle, recheck that the owning Service page is attached, resumed
and focused, and pass its same-window entry. Cancel must not reopen an
old dialog or force a different Home/Service page. Real renderer qualification,
operator input, Workspace observation and paired playback remain gated.
The separate original Lock and Reset position controls need a verified
movable view/position round trip; no nonfunctional controls are added.

## Evidence

`sh experiments/classic-runtime/display-controls-host.sh` ran six focused
host cases against the actual binder and signature stubs: default-on without
writes, changes applied from an exact current M123 owner under mute, duplicate
callback rejection, retired-dialog rejection, detached/Home-reopen behavior,
and independent touch re-enable. Official API 35 compilation, Android
presentation/focus, the downstream P9 route, and official L1 replay are
**NOT_RUN** for this change. No original model, device, provider, APK or CI
was used.

The reproducible host probe also launches three separate JVMs: toggle both
choices while muted, leave the dialog and check the Home owner; cold-read
both choices in a new process and enable only Touch; then cold-read again
and check Show remains off and mute remains unchanged. The persisted file
is a disposable host test adapter, **not** Android SharedPreferences or a
native device restart. P9 layout and actual Back/reopen remain the downstream
C donor's Android acceptance scenarios.
