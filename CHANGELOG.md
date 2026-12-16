# Changelog

Notable engineering changes to the reconstruction repository are recorded here. Historical vendor versions and patched APK lineage remain in [version lineage](docs/research/version-lineage.md). This log does not imply an application release.

## Unreleased

### Changed

- Keep [Classic breathing and sway](experiments/classic-runtime/action-input.md#frame-timing)
  on the original clock across model reloads and deduct rendering time
  from each frame wait. Host checks only; no device frame rate claim.
- Keep active [character motion blends](experiments/classic-runtime/action-input.md#surface-recreation)
  across an in-place resize in the opt-in Classic runtime. No new content
  or default binding. Android and paired playback remain unverified.
- Restore the [character's exit and return](experiments/classic-runtime/m123-display.md#editing-the-desktop)
  for Overview and spring-loaded drag on prepared L3 Home. The original
  runtime remains opt-in. Device appearance and timing still need comparison.
- Allow another [Home position adjustment](experiments/classic-runtime/m123-display.md#home-position)
  after the remaining finger moves, without restarting tap or flick
  detection. The managed Home observer is a separate integration input;
  device verification is outstanding.
- Keep [gaze and unlocked placement](experiments/classic-runtime/m123-display.md#touch-reactions)
  available when touch reactions are off in a prepared L3 Home. Changing
  the switch cancels the old gesture; it cannot trigger a late reaction.

- Restore [two-finger placement and position lock/reset](experiments/classic-runtime/m123-display.md#home-position)
  for a prepared local Classic Home. [Gaze](experiments/classic-runtime/gaze.md)
  follows one finger and then the pair. A canceled lift restores the saved
  placement. This does not supply a character or enable the stock runtime.

- Show the [current assistant and package](experiments/classic-runtime/wardrobe.md#current-values)
  on return to My Assistant. A locked language or level remains visible.
  Values require a qualified local Home selection; no catalog is bundled.

- Restore [local voice selection](experiments/classic-runtime/wardrobe.md#voice-packages)
  for qualified My Assistant catalogs. Language, voice level and form of
  address keep the current look and survive a return to the character.
  No recordings, catalog or remote service are included.

- Restore [Current assistant](experiments/classic-runtime/wardrobe.md#current-assistant)
  in My Assistant. A qualified local roster remembers each character's last
  outfit and color across changes. No playable original ships in this change.

- Restore [pending wardrobe checks and Save](experiments/classic-runtime/wardrobe.md#outfit-grid-and-save) for a qualified Home catalog. A change uses the first source color; saving the existing outfit preserves its current color. This does not install a catalog or supply cover art.

- Bind [passive Home gesture input](docs/research/classic-playback.md#workspace-input) to a committed original and its unmasked window. The optional launcher connection requires the combined source; no renderer or device result is enabled by this checkpoint.

- Restore [foreground Wi-Fi and mobile reactions](docs/research/classic-playback.md#foreground-transport-reactions) and the M123 network voice setting for the private Classic runtime.
- Suppress [Classic speech during calls](docs/research/classic-playback.md#call-and-clip-boundaries) and discard late starts after a shorter voice clip expires, without dropping body or lip motion.

- Connect [outfit reactions](docs/research/companion-audio-settings.md#outfit-change-reactions) to accepted Classic wardrobe changes and expose outfit, shake and battery preferences in My assistant.

- Recover [unscheduled reminder choices](docs/research/companion-audio-settings.md#unscheduled-reminders) in My assistant and use them on Classic Home return.

- Restore the [make-up calendar and date confirmation](app/README.md#journal-and-collection-runtime-record) over existing local check-ins, provisionally following the v19 client.

- Restore the [device backup list and save destination](docs/research/selective-snapshot.md#device-backup-list) for private copies using the existing local snapshot format.

- Use the [official initial guide name](docs/research/first-run-recovery.md#initial-name) in every locale without changing translated labels, user-entered names or existing profiles.
- Recover the [M46 icon and recovery Home handoff](docs/research/first-run-recovery.md#icon-entry-and-recovery). Target this app first and keep setup reachable if both local attempts fail.

- Add [classic first-run replay](docs/development/classic-replay.md) and compare the candidate Chinese guide default with the pinned official resource.

- Recover the [classic drawer icon chooser](docs/research/launcher-settings-recovery.md#drawer-icon) using locally verified images. Keep the All Apps button, actions and dock ranks intact.

- Recover [local icon packs and icon cache controls](docs/research/icon-pack-recovery.md) in Launcher settings. Keep default art when a supported pack is unavailable, and clear only derived icons on confirmation.

- Recover the [P5 Home Notes drawer](docs/research/notes-drawer-recovery.md). An edge preview never mounts private notes; completing the gesture opens the existing Notebook in a secure window.

- Recover [default Home page selection](docs/research/core-screen-parity.md#p3home-default-workspace-page) in overview. Keep temporary Activity restores separate and bind the selected page first on a cold start.

- Reorder [New shortcut tiles](docs/research/shortcut-pool-recovery.md#direct-drag-in-edit-mode) directly in the editor. Save on release and keep unavailable slots in place.

- Recover [pinch in to open Overview and spread to return](docs/research/core-screen-parity.md#p6-pinch-to-overview) without replacing companion, Notes, paging or accessibility actions.

- Recover the [desktop grid choices](docs/research/desktop-grid-recovery.md) on supported Home profiles. Persist the chosen grid and intact placements together, or leave both unchanged.

- Recover the [workspace scroll effects](docs/research/workspace-scroll-recovery.md), with a separate companion-page toggle and transient render state.

- Find Han app names by [phonetic drawer search](docs/research/drawer-recovery.md#local-phonetic-search) on Android 10 and later, after direct visible title matches.

- Recover the [drawer column chooser and populated section rail](docs/research/drawer-recovery.md) using the current catalog and independent desktop grid.

- Restore [Notebook folders](app/README.md#desktop-tools-runtime-record), same-category moves and duplicate-title handling. Deletion requires confirmation and an empty user-created folder.
- Recover [notebook browsing](app/README.md#desktop-tools-runtime-record), title search, edit-time ordering and persistent editor choice. Preserve old note and checklist content.
- Recover [formatted notes](app/README.md#desktop-tools-runtime-record) with selection and typing styles, paragraph alignment and changed-only pause-save. Treat legacy text as literal, not markup.
- Recover [editable to-do lists](app/README.md#desktop-tools-runtime-record) with per-item completion and pause-save. Keep old plain text literal until edited.
- Recover [clear, ten-minute snooze and cancellation](app/README.md#desktop-tools-runtime-record) as private reminder actions without requesting full-screen access.
- Restore [weekday sweeps and linked calendar pages](app/README.md#desktop-tools-runtime-record) in Duty roster. Browse weeks without changing the selected day.
- Connect the [duty roster](app/README.md#desktop-tools-runtime-record) to a timed task list, four-week calendar and twelve task types. Recover weekday selection and skip once. Keep existing entries single and notification limits visible.
- Recover the [service grid and module editor](docs/research/core-screen-parity.md#service-card-grid) from v19, keeping demo preferences and unavailable content separate.
- Recover [first-use workspace compaction before System apps](docs/research/workspace-parity.md#first-use-transaction). Preserve existing layouts and defer singleton replacement to folder binding. Keep the fallback screen in memory after rollback so the next load can retry.
- Restore [short, replaceable feedback for empty guide names](docs/research/first-run-recovery.md#empty-name-feedback) without changing the field or advancing.
- Separate [first-run file completion and companion loading](docs/research/first-run-recovery.md#preparation-and-home-return). Recheck Home entry, reject stale callbacks and keep the unqualified package unavailable.
- Recover [guide control placement, selection styling and confirmation rows](docs/research/first-run-recovery.md#guide-layout-recovery) from v19. Keep original artwork, terms and Android visual parity open.
- Recover the [first-run guide and offline Home handoff](docs/research/first-run-recovery.md) from v19 branches. Preserve settings recovery, distinguish role selection from confirmation and keep original companion readiness blocked.
- Add provisional [Home flings, menu version and overview controls](app/README.md#vertical-menus-and-overview) from v19 evidence. Preserve drawer and character input paths; original visuals and device comparisons remain open.
- Seed [Home](app/README.md#workspace-and-drawer) from provisional v19 component and dock rules, with a 4×5 standard phone profile and at most nine items per folder page. Existing desktops are not reseeded.
- Pin [official classic restoration evidence](docs/research/classic-reference.md) separately from v19 and fixture results; require paired observations and explicit exceptions.
- Supply an [opt-in offline device fixture](tests/device/README.md) for launch, widget and postcard checks without adding components to Home.
- Add [read-only emulator checkpoints](docs/development/build-and-test.md#integrated-home-qualification) for standalone Home and record the integrated debug build separately from runtime support.
- Track restoration by [user journey](docs/research/recovery-status.md#feature-coverage) and [tested configuration](docs/development/build-and-test.md#product-runtime-evidence), separately from historical build results.
- Reconcile [private tracking](docs/development/third-party-material.md) with third-party notices, and distinguish the [unsigned legacy gate](docs/development/build-guide.md) from historical signed comparisons.
- Align active engineering guidance with the existing source reconstruction route and private-remote tracking decision.
- Separate legacy reproduction, static comparison, experimental compilation and application runtime validation.
- Adopt Conventional Commits and a consistent pull request review format.

### Fixed

- Keep the [first owned widget result](docs/research/widget-result-recovery.md) while Home loads, so a different result cannot strand widget placement after Activity recreation.

### Added

- Recover the [hidden-app password and management route](docs/research/hidden-app-recovery.md), with exact profile selection and local credential replacement.

- [Offline discovery](app/README.md#offline-discovery): two Home backgrounds with search and history, local articles, text postcards, a mini-game and guides. No recovered feed or device result.
- [Local journal and free previews](app/README.md#check-ins-missions-and-collection): check-ins, make-up, play missions, collectible stickers and a choice to cancel or apply. Android checks remain open.
- [Local profile and progression](app/README.md#local-profile-and-progression): per-bird appearance and calls, a free local collection and transactional feather rewards. Device validation remains open.
- [Desktop tools](app/README.md#desktop-tools): eight Home controls, scoped settings and pin snapshots, a local planner with optional notification reminders, and non-destructive photo previews. Device acceptance remains open.

- [Workspace and drawer](app/README.md#workspace-and-drawer): first-use groups, two-pass grid migration, batched edits, exact-profile drawer choices and a quick menu. Device and reference comparisons remain open.
- [Home bird variants](app/README.md#home-variant-checks): local outfit and character changes, a two-note owl call, independent beak timing and audio focus handling. No classic content; device validation remains open.
- [Character page and settings](app/README.md#companion-on-home) in standalone Home, with the offline bird beneath icons, local palette and mute, and [device checks still open](app/README.md#integrated-runtime-record).
- [Offline test bird](app/README.md#offline-test-bird) in debug setup: deterministic touch reactions, generated chirp and reversible color preview. Substitute only; Android runtime remains open.
- [Standalone Home](app/README.md): a source-only Launcher3 debug build with separate setup, local workspace, profile-aware launch, application CI and [resource isolation](docs/decisions/0011-source-resource-boundary.md). Device qualification remains open.
- Canonical [product vision](docs/product/vision.md) for faithful restoration, independent operation, non-commercial features and optional character AI.
- Development routing, coding conventions, validation matrix and decision index.
- [Repository and legacy CI](docs/development/build-and-test.md#ci-and-evidence) with input checks, comparator controls and a fresh unsigned rebuild.

## Sources

- [Product vision](docs/product/vision.md), [recovery status](docs/research/recovery-status.md).
- [Engineering foundation](docs/decisions/0010-engineering-foundation.md).
