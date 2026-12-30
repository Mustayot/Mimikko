# Guest avatar: M213 → M304

**PROVISIONAL #14/#15.** The original photo and crop entry is now connected to a
private **guest** avatar for this installation/profile. This is not a signed-in
account update, original remote storage, nor companion selection.

## Tracked original evidence

- [M213 avatar tap](../../archived/decoded/smali/com/mimikko/user/function/main/a.smali#L355)
  opens photo selection. [Its result handler](../../archived/decoded/smali_classes2/com/mimikko/user/function/main/a$3.smali#L141)
  passes the selected still to the shared crop caller with `200, 200, 1, 1`.
- [The caller](../../archived/decoded/smali_classes3/def/bec.smali#L177) requests
  a square PNG, quality 100, gesture mode 3, and result request 200. The
  [original crop writer](../../archived/decoded/smali_classes3/def/bdr.smali#L304)
  reduces a larger crop but does not upscale a smaller square.
  See [shared crop recovery](square-crop.md) for geometry and tracked controls.
- The signed-in continuation is service-dependent. An explicitly labeled local
  Save replaces that unavailable step here. Remove clears only this private
  guest image; it is not evidence of an original account-avatar removal command.

## Maintained journey and boundaries

Tap the avatar in P9 to enter guest Mine. Tap the avatar there to open its
separate editor. Choose one still in Android's ordinary open-document picker and review it,
or explicitly take one photo using the [private M303 capture route](camera-output.md#m213-avatar-and-m207-feedback-still-capture). A successful
capture enters the square crop directly, following the donor's single-choice result.
Adjust the crop, then explicitly Save or cancel. The source
grant is read-only and is not persisted; the camera path uses a temporary, private app-created JPEG and ignores receipt data.
There is no upload, copy to the source, share, returned image URI, or external storage write. Only the normalized
square PNG (at most 200 × 200; smaller crops retain their size) is kept in the
app-private no-backup directory. Removal is separately confirmed. Back, rejected
and stale results, decode failure and cancellation leave the current image
alone. The operation cannot resume a queued write after pause, focus loss or
lock. Mine and the P9 avatar refresh on return or cold recreation, and removal
restores each prior visual fallback. The guest label, M188 profile, launcher
display name, feedback draft, and My Assistant use their existing paths.

## Verification

The deterministic host probes run the maintained avatar Activity, picker
validation, crop geometry, display binder and private record with Android
doubles and generated stills. They exercise wrong grants, cancellation,
recreation, focused Save/Remove, queued writes, separate private roots, and
return/cold display. Maintained photo review/decode controls run separately.
Physical Android picker/codec behavior, actual P9/Mine rendering, and paired
official L1 timing, appearance and account transitions remain **NOT_RUN**. No
real photographs were used, and no runtime or 1:1 claim follows from the probes.

The still capture host fixture uses synthetic JPEG bytes, a recording camera peer,
and the actual private file owner. It does not execute Android's camera or codec.
The synthetic still-capture journey passed in the [candidate host CI](camera-output.md#m213-avatar-and-m207-feedback-still-capture), including explicit crop/Save, camera return after the same-owner pause, cancellation, stale and locked results, and private output cleanup. Actual Android camera, codec and paired comparison remain NOT_RUN.
