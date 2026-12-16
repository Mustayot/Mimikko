# Historical Mengmengnai outfit geometry joins

This reconciles the nine maintainer-authorized, already-readable historical
outfit folders with the [tracked L3 variant register](../../docs/research/character-qualification.md#variant-register)
and its [skin identities](../../docs/architecture/character-assets.md#34-the-nine-costumes).
The register keys below were joined by **both** exact skin and color IDs,
not by the model's display name, swatch, preview or incidental directory
order. This is a geometry finding for the historical export, not an official
L1 (2.7.6) catalogue, default selection, eligibility result or playback receipt.

## Readable model settings and atlas order

All nine model settings parsed as plaintext. Each declared its own parent
MOC, physics and hit-area file; those files were listed under the matching
skin. The ordered atlas references resolved one-to-one inside the matching
color's `textures/` folder. No extra or unmatched names appeared in those
nine texture folders; the three adjacent PNG names outside the C2.1
`textures/` folder were not substituted. Other historical formula colors are not assumed to be present: only C1.2
is in this export.

| Register key | Named atlas slots in descriptor order | Color index field |
| --- | ---: | ---: |
| C1.2 | 3 | 1 |
| C2.1 | 3 | 0 |
| C3.1 | 3 | 10 |
| C4.1 | 4 | 10 |
| C5.1 | 3 | 0 |
| C6.1 | 4 | 0 |
| C7.1 | 3 | 10 |
| C8.1 | 3 | 0 |
| C9.1 | 3 | 10 |

This scope accounts for 29 named atlas slots across nine selected colors.
In particular, **spring (C4.1) and bride (C6.1) have four slots**, so the
older three-atlas example is not a safe catalogue-wide rule. It does not
change the old protected-archive inventory: that archive was not opened.
The [geometry join](../../app/src/main/java/org/mimikko/launcher/companion/ClassicGeometry.java)
and [GLES upload loop](android/org/mimikko/launcher/companion/ClassicGles.java)
already accept and preserve variable slot counts. Do not drop slot four or
reorder slots by alphabet, dimensions, or size.

All nine historical skin index fields read zero. Color index values repeat
across outfits. Do not promote this metadata to ordering or a default:
the [My Servant L3 presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
uses a separate catalog, and the candidate's
[wardrobe handoff](wardrobe.md) accepts only approved ordering, default,
and per-variant receipts. Nothing in this audit changes product selection,
persistence, profiles or registration.

## Second and third readable geometry sets

C2.1 (sleep) and C4.1 (spring) were checked past filenames. Their complete
MOC byte streams had the legacy `moc` header, not the newer `.moc3`
family. The physics and hit JSON parsed; both hit descriptors name
`tap_face` with action type 1. All seven referenced indexed PNGs passed
chunk CRC, zlib checksum, row reconstruction and palette-index reads.
C2.1 has three 1024×1024 atlases; C4.1 has two 1024×1024, then two 512×512.
Truncated PNG and CRC-mismatch copies were both rejected by the in-memory
integrity check; the original bytes were not changed.

The palettes of those seven atlas files have a minimum alpha value of 1,
whereas the three inspected C1.2 formula palettes include alpha 0. This
does not establish a displayed artifact: mesh coverage, GPU sampling and
composition are separate. Preserve the files as supplied and check alpha
against the official reference, rather than silently normalizing the
export. A legacy header and fully decoded atlas are not a successful
Cubism model update or a real frame. The subsequent
[Java core run](java-geometry.md) updated and drew all nine pairs on a
desktop host, including C2.1 and C4.1. Android remains **NOT_RUN**.
The [earlier C1.2 result](desktop-qualification/README.md) used JavaScript.

## Qualification still open

None of these nine settings names a motion. Neither the sleep outfit name
nor the shared `tap_face` hit proves a selected action row, sleep-state
transition, authored body/lip timing or a matching recording. The
[playback handoff](first-original-action.md) still needs the exact eligible
idle and voiced tap rows with their readable MTN/Ogg/lip bindings and an
approved disposable Android run. For Android visual-only checks, C2.1 is a
directly joined choice; C4.1 separately tests the four-atlas path. Do not change the default based on either.

No private asset, digest, access link or operator capture is committed.
