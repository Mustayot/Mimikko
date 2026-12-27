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
a three-column, single-choice outfit grid and separately labeled outfit colors only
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

## Current assistant

**PROVISIONAL, M122 → M124 / #11.** In the pinned official APK, compiled
`r/s/ax.xml` puts the current assistant row (`0x7f0a0308`) before outfit
and color. `r/s/bi.xml` contains the list; `r/s/gv.xml` uses a 97 dp row,
13 sp name and separate status action (`0x7f0a05ab`). The L3
[chooser](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java)
and [presenter](../../reference/source/com/mimikko/servant/function/choose/b.java)
bind status 1 for the current character and 0 for another installed
character. Only the latter switches. The 6 dp gap and Chinese strings
follow the L3 resources (`mz`, `a7v`, `a2_`, `a2b`). A placeholder in an
XML file is not a catalog, portrait, level or affection score.

**My Assistant → Current assistant** uses that order and status action.
Only separately reviewed single-character exports can be combined using
`ClassicExport.roster`. The provider supplies names and source order with
the original default first. The old unnamed single export shows just the
current row. No original provider is configured: the ordinary build
reports unavailability; the private floating proxy has no Home owner and
disables this entry. No transfers, file removal, service calls or grants
were added.

Select loads the target's last committed look (otherwise its own default)
with that character's qualified profile. An outfit or color trial still
cannot cross character or voice boundaries. Back returns to the same
parent; a staged change surrenders only its live parent and uses the
existing Home first-frame transaction. This local Home return is
provisional: L3 refreshes the status list after a service exchange.
Missing or incompatible saved data never triggers an automatic reset.
The same atomic record keeps the active row first, then the last look
of each previously used assistant in source order, separated by LF. Old
single-row records remain valid. A failed frame or rejected write leaves
the previous selection intact.

Run `ClassicWardrobeTest` and `python3 tests/ci/test_my_assistant_entry.py`
for synthetic cold returns, failed loads and writes, stale callbacks and
parent ownership. Host validation is not device evidence. Original
portraits, progress, catalog/defaults, download states, native geometry
(including expanded status touch targets), actual playback, accessibility
and paired 2.7.6 behavior remain unverified.

## Current values

**PROVISIONAL M122, #11.** On entry and when returning from a child window,
My Assistant shows the current name, outfit, color, language, level and form
of address where the attached Home catalog supplies those labels. The
[L3 presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L497-L580)
refreshes the current assistant and its details; the
[activity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L347-L401)
sets row content separately from clickability. With a named salutation,
language and level remain readable even when neither can be changed.

Use only the published binding. A pending choice cannot label a row. A
profile without display metadata does not supply voice labels. An unavailable
owner clears the values on return, without clearing the saved selection.
The two-line labels, local choice availability and focus timing are
provisional. These rows do not infer a portrait, server status, rewards or
ownership. The ordinary and floating entries have no original package.

Check a staged voice, cancel it and return from Settings with the companion
disabled. Re-enable it, commit a change on a live frame, cold-reopen and
switch away and back. The [route probe](../../tests/ci/test_my_assistant_entry.py)
and [binding tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicWardrobeTest.java)
exercise the labels and owner changes with doubles. Real Android focus,
text size, original tracks and paired 2.7.6 observations are not verified.

## Voice packages

**PROVISIONAL M122, #11.** From **Services → My Assistant**, open
**Voice language**, **Voice level** or **Form of address**. Check a package
and confirm with OK. Back discards the check. A change must keep the same
assistant, skin and color. A missing package for that look is not a reason to
reset the outfit. Only rows with alternatives allow a change. The ordinary build,
a local proxy without Home ownership, and unnamed single-profile catalogs
do not offer a switch.

The [L3 activity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L472)
stages a single choice until OK. In the local M122 voice picker the exact
focused list may preview a choice, but only the attached, focused OK
button of that same dialog may start a qualified trial. A covered or
obsolete dialog cannot apply or dismiss that choice. A refused Apply
keeps its draft; Cancel or native Back discards it. A fresh dialog reads
the committed profile, not the last preview.
[The presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L284)
and [its bytecode](../../archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali#L3571)
keep level fixed for a language change, language fixed for numerically
ordered levels, and lock both choices for a non-default salutation.
Changing the salutation does not change the saved level or language.
Language and salutation use source order. The labels 语种, 语音等级 and
称呼 correspond to archived strings a1i, a1j and a1q. This local route
does not reproduce login, vendor rewards, download state or the full
legacy status display. Voice level does not award progression.

### Ordinary Home voice confirmation and first-frame handoff

**PROVISIONAL M122 / #11.** The [original voice selector](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L472)
checks one row until explicit OK. The [dialog controller](../../archived/decoded/smali_classes3/def/bga%241.smali#L142)
dispatches that button and then dismisses with the [parameter default](../../archived/decoded/smali_classes3/def/bgb.smali#L124).
The [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L372)
ignores a processing package, offers a separate download prompt when needed,
or updates the ready selection and refreshes M122. It does not have the
maintained Home renderer's delayed first-frame transaction.

The maintained Services → My Assistant voice picker still dismisses on OK
and starts only the already qualified local choice. It does not borrow
M128's pending selector or recreate a download. An asynchronous success
now waits for the exact originating M122 window to regain focus before
allowing the existing held-frame return to Home. Closing that profile or
timing out retires the pending callback; failure before departure is shown
only to the still-focused originating picker or profile. After departure
the same held candidate can resume on Home focus return, but its timeout
or attachment failure cleans up silently if Home is covered or no longer
eligible. A completed load cannot close a covered profile, navigate on
behalf of a replacement, or write the selection. The same live held-frame
gate is still needed for the actual write. Returning to Home for that gate
is an existing local adaptation, not the donor's confirmed-choice navigation.

The [focused host probe](../../tests/ci/test_classic_role_chooser.py) runs
the actual Home and native picker methods with Android-window and worker
peers. The previous code prematurely closed M122 while it lacked focus.
The probe covers both focus/dismiss callback orders, timeout, canceled
parent, a stale attachment error while a newer request is active and
post-handoff focus loss/return, timeout, attachment failure and successor
ownership. Installed Android focus/touch, actual voice/output, and paired
official 2.7.6 are **NOT_RUN**.

The optional source provides a [VoicePackage](../../app/src/main/java/org/mimikko/launcher/companion/ClassicExport.java)
per independently pinned profile, with an opaque stable ID, display labels
and a single qualified catalog. The first is the original default and must
match the prior profile for a legacy four-field selection. Keep IDs stable;
never reassign an ID to a different profile under the same revision. A
multi-profile assistant stores a fifth field, the package ID, in its existing
selection row. No names or media are persisted there. A stale ID, unavailable
look or mismatched prepared profile is an error, not a fallback. A choice
uses the existing staged Home trial; publication and the atomic write still
require the live first frame. Outfit changes retain the selected profile.

[Wardrobe tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicWardrobeTest.java)
exercise independent axes, cross-assistant cold reads, a missing color,
substitution, stale input and rejected writes with synthetic profiles.
[Route](../../tests/ci/test_my_assistant_entry.py) and
[cold Home](startup-host/cold_start.py) probes cover the owning rows and
announcement priority with doubles. These do not establish audible results.
On an isolated Android image with qualified inputs, check Back and OK on
each axis, verify the named lock, listen to a supported tap and observe lip
timing after each apply. Change outfits, switch roles and cold-return. Verify
the remembered voice, master mute and failed replacement against the prior
working selection. This journey is outside the default replay. Native sound,
focus, available packages, official defaults and 2.7.6 comparison: NOT_RUN.

## Explicit original export handoff

An explicit [reviewed private debug catalog](reviewed-catalog.md) can supply
source-ordered appearance records to `ClassicExport.catalog` only with a
separately reviewed playback receipt for each variant. The receipt is a
pinned build-owner declaration, not a signature or a result generated by the
app. It references the independent replay record for the exact release,
servant/outfit/color, language/level/salutation, 4×4 transform, separate unprojected gaze view, plain idle
and voiced tap rows (including track names and timings), and all file digests
and sizes. Acceptance evidence is a rendered original with the exact hit,
body and lips, audible Ogg and return to idle on isolated Android. Record the
adapter/build identity in that review. A metadata check, a successful draw
without audible playback, or the synthetic smoke app cannot supply the receipt.

Runtime inputs can come only from the app-private
`classic-verified-work/<release>` root through a pinned logical-name index.
The native roster has a separate role/voice subdirectory under that root. There is no scan, picker, writable
external storage path, import service, directory creation or protected archive
support. Each directory and file is checked without following its final link.
Only app-owned ordinary files are in scope; nothing else may write into this
work area during a load. Pins specify size and SHA-256; bounded bytes are
read once and held in memory after verification, so model, atlas, metadata,
body, lip and voice do not reopen source paths. Current provisional limits
are 800 files, 64 MiB total per variant, 12 MiB PNG, 8 MiB model/Ogg, 1 MiB
JSON/motion, JSON depth 24 / 100,000 total values / 8,192 characters per
field, 16 atlas slots, 4096-pixel maximum atlas edge, and 24 Mi pixels
of decoded atlas area. The GL adapter also bounds canvas, hit and physics
counts. These limits are implementation capacity, not original behavior.

The worker separately checks that the verified bytes resolve to the same
appearance and that the exact witnessed idle and tap rows remain in the
effective non-timecoded voice pools. The opt-in GLES adapter checks that the
tap name resolves to a TAP part in the loaded model. This does not prove
coordinate alignment or audible playback. Ordinary and catalog-less private
builds still register no source. No build packages a receipt or media through
this handoff.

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
attachment. The callback rechecks the exact owning dialog and whether it is
still shown before creating a renderer, even if dismissal notification is queued.
Home checks, whether automatic or started by Retry, expire after 10 seconds of
elapsed time. An expired result cannot attach while waiting on the UI queue.
The timeout lets the user retry, cancels only Home's ticket, and does not cancel
another consumer's shared load or change the saved appearance. When the exact current prepared catalog is attached it opens the
ordered original choices, not the fixture deck. Closing the dialog chain queues
focus restoration only to the same entry on the same page of the same live
launcher; Apply returns to the character page instead. This is a contract for a
future caller, not a new registered service tile or proof of TalkBack focus. No
P9 source or launcher patch changes are part of this checkpoint.

The [historical geometry joins](historical-geometry-joins.md) identify exact
readable outfit/color geometry for visual qualification. No appearance has
an approved matched original playback receipt. Do not infer catalogue order
or default from file indices or register a synthetic catalogue. See the
[real variant checklist](README.md#what-unlocks-one-real-variant).

The export and retry tranche added 8 focused host controls (79 scoped JVM cases total). Android-facing source compilation of this tranche was interrupted before compile by the cloud executor disconnect; Android runtime, native focus and paired reference remain **NOT_RUN**.

The bounded snapshot and playback-receipt follow-up passed 34 focused host JVM
cases (synthetic inputs and platform signature stubs). API 35 Android-source,
production media/EGL, native settings focus and paired original replay were
**NOT_RUN** on this tranche. No device was accessed.

The Home deadline follow-up passed 11 focused retry and coalesced-readiness
JVM cases. Official Android source compile and native dialog/presentation remain
**NOT_RUN**; no APK or device was used.


## Direct wardrobe color choice

**PROVISIONAL, #11.** L3 [the color sheet](../../archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali#L1271-L1353)
passes its source-ordered labels, colors and checked index to a single-choice
dialog. [The adapter click](../../archived/decoded/smali_classes3/def/bga.smali#L247-L259)
forwards the clicked index, and [the selection handler](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L463-L469)
bounds-checks it, requests that row, then dismisses the sheet. The
[exact-file check/reload](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/g.smali#L785-L848)
does not suppress the checked row. The provisional Home sheet therefore
marks the matching color and sends an explicit single tap straight to the
wardrobe trial, without an additional Apply button. An explicit same-row
tap uses that same trial; ordinary non-sheet requests still ignore the
current appearance. A retired dialog or stale snapshot cannot stage a
choice. The private sheet also requires exact catalog-object identity
before it can replace another choice's active trial or arm a timeout;
an unowned request cannot use the worker to invalidate that legitimate trial.
No click writes selection or switches the foreground rendered
figure before the existing eligible first frame and atomic selection check.

Only an already reviewed exact export row can supply an ARGB swatch. The
empty-outline fallback makes no claim about missing metadata. The stock
native checked row retains its label and marker. Color values do not
grant model readiness or substitute for pinned media; default ordinary
wardrobe availability, the M266 wardrobe boundary, and M144 are unchanged.

`python3 tests/ci/test_classic_wardrobe_color_sheet.py` passed two methods
with nine host row and ownership assertions. It exercised a color value
from the eight readable patched L3 fallback rows solely as a draw/transport
control, not an L1 catalog or a receipt. Deliberately suppressing a tap on
the checked row failed the host regression as expected. The scoped
`ClassicWardrobeTest`, `ClassicWardrobeStatusTest`, and `ClassicExportTest`
passed 26 JVM tests, including explicit same-row first-frame admission,
rejection of forged or old-generation rows before preemption, malformed
input not touching the active clock, and intentional replacement with a
second legitimate row. The inherited My Assistant/M266
host contract passed six methods and 69 assertions. Sixty companion Java
sources compiled against API 35 with adjacent Launcher and resource
signatures. No Android dialog drawing, TalkBack, qualified original model
selection, actual playable pack, or L1 acceptance was run.

## Outfit grid and Save

**L1 static.** In the [pinned original](../../docs/research/classic-reference.md#reference-pins),
the compiled resource `r/s/gu.xml` (SHA-256
`14b0a98b4747aa4ab9a679c3536f4aec864ba8b69d12f78e9af5d9881087a173`)
contains a square StaticRatioImageView, a non-clickable 13 dp indicator
inset 7 dp from its end and bottom, and a centered single-line label
6 dp below it. Their IDs match the [L3 layout](../../archived/decoded/res/layout/gu.xml).
The packaged resource is evidence of card anatomy, not observed selection
behavior. There is no L1 `assets/previews/` directory; the [v19 pipeline
images](../../docs/architecture/character-assets.md) are not original covers.

**L3 static.** [AppearanceListActivity](../../reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java#L51-L86)
uses three columns, 10 dp spacing, item checks and a separate Save action.
The [appearance presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java#L67-L81)
changes pending selection locally. [Save](../../archived/decoded/smali_classes2/com/mimikko/servant/function/appearance/b.smali#L390-L454)
finishes without replacing the existing outfit; [the change path](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/g.smali#L638-L784)
takes the new outfit's first color. This is not the separate direct color sheet.

**PROVISIONAL #11, P9 → My Assistant → Outfit.** A qualified Home binding
owns the [grid](../../app/src/main/java/org/mimikko/launcher/companion/ClassicOutfitGrid.java).
Keep the true first color for each admitted outfit at the front of its
source-ordered group; do not substitute an arbitrary surviving color from a
partial export. Optional cover resources belong to the reviewed local build
and must agree across colors. No remote fetch or substitute art. The dialog
uses a native radio indicator and, without a supplied image, a compact
label and mark. It is not the original full Activity, skin or download UI.
The ordinary and opt-in sources still ship no qualified provider.

[Host tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicWardrobeTest.java)
cover pending taps, cancellation, stale owners, duplicate labels, interleaved
colors, conflicting covers, unchanged non-first colors, failed frame and cold
reload. Existing My Assistant and color sheet probes still pass. No Android
layout, focus, accessibility, cover rendering, device swap, speech or paired
selection persisted across official and candidate restarts was tested. The
entry replay does not exercise this grid.

## Read-only Color for one installed choice on Home

**PROVISIONAL M122/#11/#33.** The donor
[My Assistant presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L524)
updates the committed color label but enables selection only if the current
outfit has more than one color. The [profile Activity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L370)
sets those independently. A different outfit or a different role's palette
does not make the current outfit selectable.

Ordinary Home or Services → My Assistant now reads Color from only its
current admitted original look. A single installed color is still shown,
but cannot open a palette or start a replacement of the already displayed
model. The Home color receiver also refuses an empty or single-color
list if reached through an old callback. The existing preparation status
before admission, Outfit inspection, separate M128 flow, and explicit
selection from a qualified multi-color list are unchanged. No artwork,
media or catalog entries are added.

The [actual picker and Home receiver host controls](../../tests/ci/test_classic_wardrobe_color.py)
reproduced one replacement request for a lone installed color. They now
check read-only row availability for that outfit, refusal at the receiver,
preservation of existing status and other rows, and exact selected and
alternate choices on a multi-color list. Stale ownership still cannot
submit. Installed layouts, rendering/audio, and paired official 2.7.6 are
**NOT_RUN**.
