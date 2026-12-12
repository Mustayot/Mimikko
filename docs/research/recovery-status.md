# Recovery status

**The standalone Home has build evidence, not a tested device matrix.** [verified] The [application](../../app/README.md) now builds from pinned Launcher3 and new source. At `db4587d` there was no root `app/`. The [experimental manifest](../../experiments/gradle-recovery/app/src/main/AndroidManifest.xml) declares no activity. Its [probe](../../experiments/gradle-recovery/app/src/main/java/com/mimikko/recovery/RecoveryProbe.java) reads fields, not a desktop or a character.

The [product vision](../product/vision.md) defines success. This page tracks the distance to it. The [v19 archive](../../archived/README.md) is a modified build, not a specification of the original service. A fixed level label, a patched outfit list or a missing web page tells us what that build contains, not how the original experience should behave.

## Feature coverage

**Product runtime NOT_RUN throughout.** First use, basic workspace, hosted widgets, local cards, desktop utilities, profile, progression, journal and free collection previews have source implementations. The offline test bird is an independent substitute in both the preview and Home. Unimplemented rows remain research, not restored features. The middle column reports historical findings [reported]. A code path suggests a dependency; it does not prove a screen worked. The right column states what a maintained implementation must demonstrate, not what the archive is known to do.

| User journey | Reference and dependency | Acceptance example |
| --- | --- | --- |
| First run and Home | [Home entry and setup](../architecture/overview.md) §§1, 3, 4.1 | [Independent setup and launch](../../app/README.md#runtime-record): implemented, NOT_RUN. Decline, choose Home offline, launch, return and restore the previous default |
| Workspace and drawer | [Fork customizations](launcher-upstream-identification.md) §§7.4–7.7 | [Independent presets, grid reflow, drawer visibility and quick menu](../../app/README.md#workspace-runtime-record): host checks PASS; Android NOT_RUN. Compare folder edits, dock, search, gestures, icons and system wallpaper on two displays with the [bird active](../../app/README.md#integrated-runtime-record). Unknown profile serials can hide mixed folders; missed uninstalls can leave disabled pins. Original groups, panel design and vendor gallery remain missing |
| Companion on the workspace | [Full-screen widget layer](launcher-upstream-identification.md) §7.3 and [render loop](character-system-recovery.md) §2 | [Home underlay and separate service page](../../app/README.md#integrated-runtime-record): implemented with substitute, Android NOT_RUN. See the character on Home; tap a hit area, swipe the desktop, launch an icon and return without input conflicts, duplicated audio or a frozen pose |
| Motion, speech and appearance | [Touch, voice, lip sync and skins](character-system-recovery.md) §§3–4; [patched selection](network-data-recovery.md) §6 | [Home variants](../../app/README.md#variant-runtime-record): two original birds, two outfits, two palettes, generated calls and lip timing. Host checks PASS; Android restart, timing, failed swaps and reference comparisons NOT_RUN. [Live2D inputs unresolved](../../app/README.md#renderer-decision); original art and speech missing |
| Desktop personalization | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Toggle the independent rose theme, dock, drawer, scrolling, menu and companion. Original skins missing |
| Settings and layout restore | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Preview and restore settings and still-pinned positions across grids. Leave folders and widgets in place; manual widget rebinding. No full migration |
| Notes | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Create, edit, complete, reopen and delete local text from the quick card or tools |
| To-dos | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Check completion and edits survive restart without a reminder |
| Schedule | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Edit a dated entry and check the old reminder cannot fire |
| Alarms | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Check one inexact notification, cancellation, reboot, time changes and denial. Not a replacement system alarm clock |
| Photo selection and capture | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Use a single photo, document or camera thumbnail. Test refusal and lost access. Full capture missing |
| Photo filters | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Reset, save a new preview PNG and verify original bytes. Full-resolution and EXIF fidelity missing |
| Eye comfort | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Toggle Home-only warm tint. No system effect |
| Floating controls | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Switch sides and disable the Home-only button. Recheck touch and accessibility |
| Task tools | [Module inventory](../architecture/overview.md) §3 and [local storage](network-data-recovery.md) §5 | [Independent implementation](../../app/README.md#desktop-tools-runtime-record), Android NOT_RUN. Open Android app settings. No automatic process termination |
| Widgets and service cards | [Plugin and assistant integration](launcher-upstream-identification.md) §§7.6, 8.3; [external weather dependency](network-data-recovery.md) §6 | [Current-profile host and local service page](../../app/README.md#widget-and-card-runtime-record): host checks PASS; Android NOT_RUN. Check consent, configuration, cancellation, move, resize, removal and restart. Reorder cards and select cities offline. Weather is a labeled fixture only; live data, original plugins and account cards missing. No location request |
| Profile and catalog | [Account and content dependencies](network-data-recovery.md) §§5–7 | [Local profile and collection](../../app/README.md#profile-runtime-record): independent equivalent. Host migration and selection checks PASS, Android NOT_RUN. Verify name, avatar, per-bird looks and generated calls after restart. Spoken nicknames missing, classic pack unavailable |
| Character progression | [State consumers](character-system-recovery.md) §3.7 and [assistant rows](network-data-recovery.md) §6 | [Independent rules and receipts](../../app/README.md#profile-runtime-record): host checks PASS, Android NOT_RUN. Compare committed affection, energy, level, nickname and feather on Home and assistant after interruption and retry. No historical formula claimed |
| Check-ins and missions | [Server-driven activities](network-data-recovery.md) §§6–7 | [Independent seven-day journal](../../app/README.md#journal-and-collection-runtime-record): make-up, history and sticker draws from committed dates and plays. Isolated store checks PASS; Android NOT_RUN. Compare date changes, repeated claims and restart. Original rules and prizes unknown |
| Browsing and sharing | [Remote pages](network-data-recovery.md) §7 and [feature modules](../architecture/overview.md) §3 | Account for wallpaper gallery, notices, news, recommendations, daily sharing, entertainment, mini-game entry and help; distinguish replacement content from unavailable originals |
| Store and membership surfaces | [Legacy storefront and account paths](network-data-recovery.md) §§6–7 | [Free collection and included benefits](../../app/README.md#journal-and-collection-runtime-record): independent bird and avatar previews, cancel and apply. Isolated selection checks PASS; Android NOT_RUN. Verify Home after restart. No top-up, membership or payment. Historical catalog missing |

Optional AI is outside the restoration rows. If provided, compare the same Home and companion flows with AI absent, disabled and unavailable. Check any conversation, memory or proactive behavior separately against the [optional character requirements](../product/vision.md#optional-character-intelligence).

## How to update a row

Split a family into individual journeys as evidence arrives. Keep untested siblings visible. Link the implementation and the [runtime record](../development/build-and-test.md#product-runtime-evidence) next to the affected journey. Distinguish:

- **Reference:** original observation, patched behavior, static inference or unknown. Name the version and evidence. For example, a profile display name is not the character's voice nickname.
- **Delivery:** missing, implemented but untested, observed match, independent equivalent, intentional change or blocked. Explain any difference, unavailable material and remaining user impact. A local rule for affection is a replacement unless the original rule is evidenced.
- **Verification:** record PASS, FAIL or NOT_RUN for the specific build, flow and configuration. A replacement can pass its own test without establishing historical parity. Add newly discovered features here rather than treating this list as complete.

## Engineering evidence

These results concern different artifacts. None advances a feature row by itself.

| Evidence [reported] | What the result supports | What remains open |
| --- | --- | --- |
| [Launcher3 comparison](launcher-upstream-identification.md) §§7–10 | An Android 8.1 reuse base with additional compatibility classes and fork changes | File matches do not prove identical method bodies or modern device support |
| [Semantic mapping](semantic-map-coverage.md) §§4–5 and [generated view](../../reference/README.md) | Names and partial member annotations aid inspection | A mapped name is not a tested implementation |
| [Compile sample](../../experiments/gradle-recovery/reports/compile-rate.md) and [method](source-recovery-pipeline.md) §3.4 | With platform and source paths, 252 of 355 sampled files had no diagnostics attributed to them; 80 without the source path | The dependency closure still failed; neither figure estimates product completion |
| [Gradle and hybrid probes](source-recovery-pipeline.md) §§2, 4.1 | Separate debug packaging and cross-DEX reference experiments | No combined launcher, integration of a user journey or device result |
| [Resource reconciliation](../../experiments/gradle-recovery/reports/resource-table-reconciliation.md) | 7,895 public IDs plus eight private entries accounted for in a 7,903-entry comparison | Java symbol generation still encounters keyword names |
| [Legacy checks](../development/build-and-test.md) and [static surface](../../tests/behaviour/README.md) | Payload or interface comparisons for specified inputs only | Neither signing continuity nor runtime behavior |

## First useful comparison

Start with a small **offline Home round trip**. On an isolated test profile, select the reconstructed launcher, place an icon, interact with the character, open the app, return Home and restart. Check layout, interaction and saved appearance again. Use permitted local content and identify any stand-in. This crosses the launcher/character boundary that a standalone viewer misses, without waiting for accounts, online replacements or AI.

This is a suggested integration check, not a reduction in scope or a new architecture decision. Follow [ADR 0008](../decisions/0008-reconstruction-route.md) for the route and [known limitations](../development/known-limitations.md) for unresolved constraints.

## Sources

- [Product outcomes and acceptance](../product/vision.md); repository root at `db4587d` (`git ls-tree --name-only db4587d`); [experimental build](../../experiments/gradle-recovery/app/build.gradle), manifest and probe linked above.
- [Legacy module map](../architecture/overview.md) §§1–4, [launcher study](launcher-upstream-identification.md) §§7–10, [character study](character-system-recovery.md) §§2–4, 6 and [network study](network-data-recovery.md) §§5–7, 10.
- [Source recovery](source-recovery-pipeline.md) §§2–4 and linked experiment reports; [engineering foundation](../decisions/0010-engineering-foundation.md).
