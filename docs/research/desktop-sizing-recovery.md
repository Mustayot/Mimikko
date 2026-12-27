# Desktop icon and name sizing

Provisional #12/#14 restoration from historical v19 (L3), not official 2.7.6 parity. Real Android and official-runtime comparison are **NOT_RUN**.

## Recovered source

- [M163 axd](../../archived/decoded/smali_classes3/def/axd.smali#L475-L605) reads K45 and K47 at 100 and exposes independent size/name ranges from 75 through 125 percent. [On pause](../../archived/decoded/smali_classes3/def/axd.smali#L626-L681) changes are written together and the launcher reload is requested. The main labels are R0x7f12015d/0x7f12015e (L3 strings `iq`/`ir`).
- [Invariant profile y](../../archived/decoded/smali/com/android/launcher3/y.smali#L254-L410) reads the grid ID, falling back to 2 for a missing or nonpositive value; it looks up known records in [custom profiles g.xml](../../archived/decoded/res/xml/g.xml). [The styleable join](../../archived/decoded/smali/com/android/launcher3/ba%24s.smali#L1342-L1370) maps `pm` to columns and `pq` to rows. ID 2 displays **5×4** (rows × columns). The records carry 54 dp icons and 13 sp text. IDs 5 and 6 (six rows) are hidden in M163 unless [bhk.gq](../../archived/decoded/smali_classes3/def/bhk.smali) sees the longer real display side at least twice the shorter side, independent of rotation.
- [DeviceProfile k](../../archived/decoded/smali/com/android/launcher3/k.smali) applies the two fractions before space fitting; its folder calculation scales child icons and child labels against both. Historical apply follows [LauncherProvider](../../archived/decoded/smali/com/android/launcher3/LauncherProvider.smali#L1445-L1457) to a launcher restart; [Utilities bf$1](../../archived/decoded/smali/com/android/launcher3/bf%241.smali) schedules a Home alarm and kills the old process. The maintained build deliberately does not replicate these internals.

## Layout controls

[verified, L3 static] [DesktopSettingFragment](../../reference/source/def/DesktopSettingFragment.java) supplies the 20 dp [hp](../../archived/decoded/res/drawable/hp.xml) icon ID for the grid row, but calls `eN(false)` before creating its preferences. [PreferenceFragmentCompat](../../reference/source/def/PreferenceFragmentCompat.java#L112-L124) passes this flag to each item after construction, and [PreferenceItem](../../reference/source/def/PreferenceItem.java#L197-L213) hides both the icon and its wrapper. The visible row is a title, description, and trailing current grid choice, with no leading icon or reserved space. Its two [SeekBarPreferenceItem](../../reference/source/def/SeekBarPreferenceItem.java) rows use [kf](../../archived/decoded/res/layout/kf.xml): a 68 dp minimum row, its title above a percentage and the slider to the percentage’s end. The fragment saves only changed values on pause; it has no separate Save row.

[provisional] The [shared Settings shell](launcher-settings-recovery.md#settings-surface-and-shared-container) opens these controls from M150. The private comparison stages the exact digest-bound kf layout with mapped local resources, retaining the native SeekBar. Neither variant stages or displays the hidden hp icon. Percentage ranges, original size scopes and transactional grid safety are unchanged. Theme tint, marquee, and the original process restart are not replicated. Paired Android acceptance remains NOT_RUN.

## Live M163 visit and persistence on return

[Provisional] The ordinary **Desktop settings → Icon layout** page stages
real touch, keyboard and accessibility changes from the two native sliders
without writing on progress. As in the L3 pause branch, leaving the page
writes at most one batch. The existing candidate transaction still writes
only changed axes so a concurrent change to the other axis is not replaced.
Programmatic binding, a covered or retired control, and moving a slider
back to its opening value do not publish data. The grid prompt stays
different and still requires its existing explicit reflow confirmation.

On exact merged `45ff88a`, an injected settings-store failure from the
actual controller escaped its pause/Back callback. The current panel lets the
normal return finish, names the failed save locally, and neither reports
success nor retries it from a later pause. Resuming rereads the current
committed values into the same two native rows, without triggering writes.
A recreated entrance also gets the committed pair. No new preference,
placement, role, drawer, animation or resource input was added.

[Host replay](../../tests/ci/test_desktop_icon_visit.py) uses the real
M163 controller, sizing model and options adapter with a disposable store
fault and Android doubles. It checks failure without publication, Back
after real input, the independent and joint-axis writes, stale and non-user
events, canceled grid prompts, reopened values and the L3 pause branch.
It does not establish OS touch, TalkBack, persistence across a device crash
or paired 2.7.6 behavior. On an authorized disposable API28 candidate use
the existing offline Home fixture then **Use Home offline** if cold
Preparation is showing. Exercise Overview → Desktop settings → Icon layout:
move only one slider, use Back, verify the changed existing Home icons,
check the other percentage and the grid stayed put, then cold reopen and
repeat with the two sliders and the grid Cancel. Installed Android and
official pairing for this journey are **NOT_RUN**.

## Workspace renderer boundary

The controls are under Desktop tools. Saving writes only the edited axes to the [native settings owner](selective-snapshot.md#native-settings-in-a-selective-copy), not to placement or grid rows. Only this Home Activity is recreated on returning if the bound visual pair changed. Each existing workspace or folder-child icon measures against its actual fixed cell; both drawable bounds and label pixels reflect the new factors. The maintained profile already uses 54 dp and 13 sp on the established M38 phone configuration; other existing profiles maintain their own native base. Icon/text fractions use the current base viewport, native text metrics and padding; both are capped by the remaining measured width/height. Closed folder names, explicit icon overrides and Drawer sizing keep their native measurements. [The real dock app icons and All Apps mark](desktop-dock-sizing.md) now follow the existing icon factor; native hidden dock labels remain independent. A moved shortcut restores native measurements if it no longer belongs to the sizing scope.

The two visual sliders do not write screens, placements, widget IDs, grid size, snapshots or roles. The separate [M163 grid action](desktop-grid-recovery.md) uses a checked layout transaction and does not adjust these two visual percentages. Exact folder preview/label spacing across devices is unresolved. In authorized device comparison check 75/100/125 independently on Home and inside an open folder, large scaled text, short and rotated viewports, dock label policy, Back/reopen and cold reopen; compare widget spans and drawer sizes before/after. Do not infer runtime from host substitutes.
