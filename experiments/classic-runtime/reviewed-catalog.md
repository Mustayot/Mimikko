# Reviewed original catalog in the native launcher

**PROVISIONAL #11 / #32 / #41, M122 → M124 → P1.** The original
[selection helper](../../reference/source/com/mimikko/servant/utils/g.java#L623-L675)
prepares the chosen assistant, then saves its ID and reloads it. The
maintained native chooser already stages a replacement through its exact
binding and saves it only when the trial presents its first eligible
frame. An approved local catalog can now reach this path without
manually editing application source.

Ordinary builds and catalog-less local debug builds have no source and
read neither the catalog nor its media. For an independently reviewed
**2.7.6** bundle, pass `-PlocalClassicCatalogSha256=<reviewed digest>` to
the [isolated offline Classic runtime profile](README.md). It is
incompatible with the historical geometry preview. Only the digest
enters this debug APK. There is no browser, importer, network, broad
storage grant, or copying from the build tree. The fixed app-private
locations are:

- `classic-original-catalog.properties`: bounded UTF-8 properties, with
  its exact bytes admitted by the explicit build pin.
- `classic-verified-work/classic-2_7_6/<role-id>/<voice-id>/`: already
  readable media with the original relative paths. Both slot IDs are
  validated simple identifiers, not supplied paths.
- `classic-selection`: the existing atomic selection record, never a
  readiness marker.

The catalog uses Java properties syntax, including escaping literal
separators when necessary. Unknown and duplicate fields are errors.
Indexes start at 1 and preserve source order. The initial selections
are the first role and each role's first voice. No IDs, defaults, rows,
or time bands are assigned from file enumeration.

| Key prefix | Fields |
| --- | --- |
| Root | `format=1`, `release=2.7.6`, `runtime=l3-java-gles-v1`, counts `bands` and `roles` |
| `band.N.` | `start`, `end` (24-hour HH:mm), `code`. Declare zero bands only for an explicitly reviewed empty schedule. |
| `role.N.` | `id`, `name`, `voices` (count) |
| `role.N.voice.M.` | `id`, `language`, `languageLabel`, `level`, `levelLabel`, `salutation`, `defaultSkin`, `defaultColor`, `variants` (count) |
| `role.N.voice.M.variant.K.` | `skin`, `color`, `outfit`, `colorLabel`, 16 comma-separated `placement` coefficients, 4 comma-separated `view` coefficients (scale X/Y, offset X/Y), `files` (count), `tapName`, `receipt.id`, `receipt.digest`. Optional `swatchArgb` uses eight hexadecimal digits. |
| Variant `file.J` | Relative key, decimal byte length and lowercase SHA-256 separated by single spaces. |
| Variant `idle.` and `tap.` | `priority`, `duration`, `fadeIn`, `fadeOut`, `body`; optional `lip`, `voice`. The existing receipt rules require independent lip and voice for the witnessed tap. |

A build digest is not a replay receipt. The exact receipt for each
variant still needs independent review of rendered original idle, the
selected tap, body and mouth motion, audible original Ogg, and return
to idle. The [existing export contract](wardrobe.md#explicit-original-export-handoff)
still applies. Only compiled local GLES can consume the binding, and
manifest data cannot supply an alternate class, library or renderer.

`python3 -B tests/ci/test_reviewed_classic_catalog.py` exercises the real
loader, byte verification, native chooser, first-frame transaction and
cold reopen with synthetic media and Android signature peers. It
rejects default/release activation, a missing or changed index, later
release, wrong runtime, malformed timing, a changed playback receipt,
damaged cold-start media, and retired owners. The content reader and
GL surface are host peers, not qualification. Gradle/Android
packaging, installed gestures and mounted pixels, audible playback,
and paired official 2.7.6 remain **NOT_RUN**.

## From the status dialog to Home

My Assistant distinguishes an unconfigured build from a catalog that
was checked and found missing, or could not be verified/displayed.
A checked local catalog is not a mounted role. When the My Assistant
dialog covers Home after a successful check, **Return to Home** closes
only that exact status/parent pair and goes to the Companion page. The
existing held-window check still decides whether to display the
original role. A click must come from the attached positive button
while its own status window has focus. A covered but still-showing
dialog, detached button, different page, changed snapshot, or
geometry-only preview cannot accept this
handoff. There are no file paths, digests, account prompts or error
internals in the status labels, and no retry for unconfigured builds.
No status or continuation writes the saved appearance.

`python3 -B -m unittest discover -s tests/ci -p test_classic_role_home_handoff.py -v`
compiles the production status/action methods with Android signatures.
The separate cold-Home probe checks actual first-frame admission
methods. Installed dialogs, pixels, speech and paired 2.7.6 remain
**NOT_RUN**.
