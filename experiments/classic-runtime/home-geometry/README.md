# Private Home historical-geometry preview

This is the same legacy-model/atlas path as the standalone Android diagnostic,
now on Home's companion underlay. The current Home window owns the preview.
Its first stable TextureView latch and textured footprint are checked before
suppressing the ordinary fixture. Leaving the companion page, focusing another
window, hiding the character, opening a modal/drawer, stopping or detaching
Home retires the view. After that first validated frame, eligible single-finger
blank-workspace input inside the historical texture feeds the recovered smooth
gaze transform. It is a passive observer of desktop dispatch, never a gesture
target. Touch off, pager or drag ownership, and cancellation clear the gaze
target; lifting the finger eases it back to center. A restored window starts
neutral. A verified visible window keeps drawing, including when no finger is down: the existing
[L3 renderer](../android/org/mimikko/launcher/companion/ClassicGles.java) applies its
clock-based breath, posture and hair physics. The 33 ms minimum delay per completed draw
bounds the preview cadence; it does not claim the original frame rate. The first
footprint remains a single sealed frame until its normal readback succeeds. This does not
load an authored idle motion or connect lips, speech or an action catalog.

The 400 × 560 check still runs before presentation. On Home the passive layer
then occupies the content window behind Launcher, including the dock. The GL
worker draws at the current EGL size. The page owns retirement and maps its
touches into window coordinates. An embedded fallback retains the diagnostic
caption. Expansion and rotation change the viewport, not the reviewed manifest's
model/view placement. This separates [viewport normalization](../../../reference/source/com/mimikko/live2d/view/Live2dView.java#L195-L205)
from [loading or explicitly resetting a selected view](../../../reference/source/def/ServantManager.java#L215-L238).
During EGL resize the page's finger coordinates are mapped into the actual drawing
buffer. A fresh window reads the staged transform again; it does not acquire an
installed character or read role preferences. These transforms are inputs, not
evidence of the official outfit's default crop.
The private local exit can open this view without writing a playback receipt.

If the attached TextureView loses its native texture, it immediately drops
the displayed-frame and input lease and returns to the 400 × 560 layout.
The replacement qualifies only once it reaches that exact size. Whether
its availability or its size callback arrives first, the replacement needs
its own completed render, update timestamp, and successful readback before
it expands again. Pause/detach prevents reopening; the retired worker only
closes and returns its own texture. An invalid footprint remains a terminal
preview failure. No original role, persisted state or readiness is affected.

Use only the existing isolated local Classic runtime profile:
```
:app:assembleDebug -PlocalClassic=true -PlocalClassicRuntime=true \
  -PlocalClassicGeometrySha256=<reviewed diagnostic manifest SHA-256> \
  --offline --no-build-cache --no-configuration-cache
```

Keep the reviewed narrow historical diagnostic manifest and its seven pinned
geometry files under the ignored private runtime `local-inputs/geometry/`
directory, with the same relative names as in the manifest. Do not add raw
inputs, their identities or generated packages to the repository. The optional
property stages exactly this manifest and its bounded hash-checked files; it
is mutually exclusive with a reviewed original catalog. Unrequested, ordinary,
fixture, release and hosted CI builds do not include the branch's debug preview
sources/assets. The build stage accepts no voice, motions, receipts, network
inputs or app-file search. The app verifies the geometry in memory and does
not persist readback images.

This route never sets ClassicReadiness, changes first-run completion, selects a
role, writes preferences or posts proof. An admitted original catalog with
independent playback evidence remains required for product readiness.

## Scoped build and emulator evidence

The reviewed preview source at `099442f5` was built against main at `98bce240`
with strict Gradle dependency verification. The ordinary build is a packaging
control only: its build output had no preview implementation and its APK had
no historical geometry assets. The separate private Home test build used
ordinary Home resources and added only the seven reviewed geometry files and
their manifest. It used a disposable install identity with no default-Home
intent filter. It was debug-signed and did not reuse an existing app's storage.

On the isolated MuMu Android 15 emulator, the app icon opened first run.
Choosing to enter Home without the assistant reached the actual companion
desktop. The initial fixture was replaced by the visible historical model
and its preview label. Opening the app drawer removed both; returning to
Home restored both. Closing the test app's emulator tab returned
to the existing fallback launcher. Reopening and choosing the same first-run exit restored the
visible model and label. The default Home did not change.

These observations establish historical geometry on the actual Home underlay
for that emulator and test build. No process-cold restart, explicit hide
preference, rotation, physical device, original motion, lips, voice, or
paired official 2.7.6 comparison was verified. They do not satisfy
`#7`, `#11` or `#18`, or validate the packaged ordinary app at runtime.

## Gaze validation scope

The prior emulator evidence above was for the one-frame preview only.
The host controls exercise the actual private admission/retirement methods,
asymmetric input-to-gaze transforms, neutral return, stale observers and
TextureView release ordering. Android gesture and rendering proof for the
interactive revision, and paired official 2.7.6 comparison, remain NOT_RUN.

[Focused host controls](../../../tests/ci/test_historical_home_idle.py) drive the actual latch,
queued redraw and retirement methods with a synthetic surface. They distinguish a verified
stationary preview, changing and released gaze, a failed footprint and an in-flight render
retired before it runs. Android display of breathing/hair on this revision and paired
official comparison are **NOT_RUN**; the earlier installed result is still geometry-only.


Two synthetic placements of one model keep distinct landmarks through the
qualification footprint, expansion, landscape and portrait, including a delayed EGL
resize and fresh surface. The recovered gaze inverse maps a touch on the displayed
landmark back to its model-space point (identity model placement in this control).
This is deterministic host evidence, not an Android image comparison.

The same focused host check also drives actual availability, resize,
update, destroy and detach methods against the real surface lease. It
distinguishes old and new updates, rejects a replacement with an invalid
footprint, and checks release both before and after worker return. Real
Android same-view texture recreation and paired 2.7.6 remain **NOT_RUN**;
the ordinary CI application does not package this private diagnostic.
