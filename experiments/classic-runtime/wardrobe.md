# Classic companion outfit and color

**PROVISIONAL C1–C9 / M127 / #11.** In L3, [MyServantActivity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
binds separate outfit and outfit-color rows. The [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
opens the appearance list, shows colors for the current outfit and applies
the selected color. The [controller reload trace](../../docs/research/character-system-recovery.md#36-skins-colours-and-how-a-swap-reaches-the-gpu)
resolves the color-specific model settings and reloads the complete model on
the next graphics frame, not just its atlas. This is companion apparel, not
the service page's launcher-skin entry. L3 does not establish official L1
catalog membership/order, labels, defaults, preview artwork or timing.

The maintained companion owns a dormant My Assistant entry seam. It exposes
a native single-choice outfit list and separately labeled outfit colors only
when a fixed, qualified catalog is attached. Selection retains the approved
catalog order and the model settings retain the original atlas slot order.
The application uses the same per-variant pack's hit, physics, language,
level, salutation, body, lip and voice resources. Changing outfit or color
cannot silently switch the current servant or voice profile. A picked label or a skin
with a matching name cannot authorize a different media pack.

A choice loads off UI without altering current readiness. Home returns to the
character page, retains the old view, and pauses its scene while a single
graphics owner tests the replacement. The trial draws but clears to transparent
before swapping; it does not rely on rendering into an alpha-zero View. Only
that replacement's first successful swap in a live window can commit the exact
release/servant/outfit/color record and publish a new readiness generation.
The resulting one-shot GL window does not schedule another frame or accept
motion/media commands until commit. Its lease therefore cannot be invalidated
by a late draw while the UI queue commits the selection. Window loss, resize
and cancellation still retire that exact run rather than approving its
replacement. The full selection deadline starts with Apply, covers worker
load and waiting for Home to settle, and clears only that trial. A failing
load, stale render, rejected write, timeout or abandoned Home discards the
trial. A valid previous selection is kept, or an unavailable saved selection
fails closed rather than choosing a different catalog entry. There is no media
discovery, fixture fallback, automatic catalog registration or Android role
change.

## Explicit original export handoff

The guarded owner can wire one `ClassicExport.catalog` into
`ClassicRuntime.qualifiedCatalog()` after supplying an independently verified
release, source-ordered servant/outfit/color records, shared language/level/salutation,
and a fixed list of already readable files for each variant. Logical keys resolve
only to those file handles. The worker checks SHA-256 first, resolves the model and
ordered textures, and requires an eligible plain idle body track plus a named tap
with body, lip and voice in **the same** playable row of the effective voice pool.
The opt-in GLES adapter checks that the tap name also resolves to a TAP part in the
loaded model. The original case must independently demonstrate a real hit at the
expected coordinates and audible playback; digest checks and a named model part
cannot establish provenance, compatibility or behavior. The local input owner must
retain the exact bytes without mutation for the life of preparation and playback.
The ordinary and private-runtime builds do not register any catalog yet.

## Evidence and next gate

Focused host tests cover exact identity, media path/atlas ordering, grouping,
late cancellation, invalid/replaced first-window permissions, write failures,
whole-request deadlines before and after preparation, and persistence using a
disposable atomic record. The GL queue tests assert that a held frame publishes
once and cannot take another draw or a late command during a write. The lifecycle checkpoint passed 53 focused JVM cases in a signature-only host
harness; companion and standalone smoke sources compiled with API 35. Android
runtime, native assistive navigation, all visual and timing parity, and original content are
**NOT_RUN**. The existing ready-only `HomeCompanion.openClassicWardrobe()` remains available behind
`hasClassicWardrobe()`. The provisional My Assistant integration can instead call
`HomeCompanion.openClassicWardrobeFromSettings(entryView)` from its attached,
same-window outfit entry. That route shows a separate status for companion hidden,
checking, original unavailable, or preparation failed. Only unavailable/failure
offers a local Retry. Retry cannot discover new data, go online, or set readiness
by itself. Cancel closes only that explicit Home request; cancellation, pause,
detach, hiding and newer attempts cannot make an old completion replace the current
attachment. When the exact current prepared catalog is attached it opens the
ordered original choices, not the fixture deck. Closing the dialog chain queues
focus restoration only to the same entry on the same page of the same live
launcher; Apply returns to the character page instead. This is a contract for a
future caller, not a new registered service tile or proof of TalkBack focus. No
P9 source or launcher patch changes are part of this checkpoint.

The current repository still has no readable approved matched original
variant. Do not register a synthetic catalog or put original data in this
experiment. See the [real variant checklist](README.md#what-unlocks-one-real-variant).

The export and retry tranche added 8 focused host controls (79 scoped JVM cases total). Android-facing source compilation of this tranche was interrupted before compile by the cloud executor disconnect; Android runtime, native focus and paired reference remain **NOT_RUN**.
