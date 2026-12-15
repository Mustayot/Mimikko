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

## Evidence and next gate

Focused host tests cover exact identity, media path/atlas ordering, grouping,
late cancellation, invalid/replaced first-window permissions, write failures,
whole-request deadlines before and after preparation, and persistence using a
disposable atomic record. The GL queue tests assert that a held frame publishes
once and cannot take another draw or a late command during a write. The lifecycle checkpoint passed 53 focused JVM cases in a signature-only host
harness; companion and standalone smoke sources compiled with API 35. Android
runtime, native assistive navigation, all visual and timing parity, and original content are
**NOT_RUN**. The existing P9 My Assistant container must call
`HomeCompanion.openClassicWardrobe()` only when `hasClassicWardrobe()`
is true; no P9 source or launcher patch changes are part of this checkpoint.

The current repository still has no readable approved matched original
variant. Do not register a synthetic catalog or put original data in this
experiment. See the [real variant checklist](README.md#what-unlocks-one-real-variant).
