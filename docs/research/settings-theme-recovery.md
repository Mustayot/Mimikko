# M203 and M202: Settings appearance

**PROVISIONAL, #14/#31.** This is the app's Settings theme, not the
companion wardrobe, Home-only eye tint or Android system wallpaper.

## Source

- [SelectedSkinActivity](../../reference/source/com/mimikko/user/function/skin/SelectedSkinActivity.java)
  and [layout bh](../../archived/decoded/res/layout/bh.xml) show separate
  Default and Custom choices. `aca` loads the active mode, `bh/aCc` selects
  Default, and `aCb` enters the custom editor via the historical permission route.
- [CustomSkinActivity](../../reference/source/com/mimikko/user/function/skin/CustomSkinActivity.java)
  and [layout ah](../../archived/decoded/res/layout/ah.xml) expose the background
  preview, change picture, theme colors, opacity and blur. `aBO` applies;
  moving the controls is not an apply. `pj` applies opacity plus 51 and the
  [presenter](../../reference/source/com/mimikko/user/function/skin/b.java)
  quantizes blur progress by 0.1 before the original filter.
  [Array d](../../archived/decoded/res/values/arrays.xml#L36) contains the 17
  colors in order. The source presenter uses the screen aspect for crop, checks
  for a chosen color, and can apply through local or account-backed paths.

## Local journey

**Desktop tools → Settings theme.** The same private settings stack separates
the active Default/Custom description from the Custom draft. With no saved
custom image, entering Custom opens Android's local image picker. A saved
image reopens without a grant. Adjust the source palette, opacity range and
quantized blur in the preview. Apply requires an actual chosen color and image.
Canceling the picker or losing read access does not replace the prior draft.
Back from the editor discards uncommitted changes. The saved mode and appearance
return to the same selector and survive cold reopening. Applying Default has a
separate confirmation and clears only the saved local Settings theme.

Only one confirmed image is read through its temporary `content:` grant. It
uses the same size-checked decoder and JPEG orientation as the existing photo
tool, then stores a bounded downsampled JPEG without source URI or metadata.
Preparation, blur, verification and save run off the UI thread. The saved record
contains only the image and three validated settings. It is verified before
atomic publication; a stale or failed apply leaves the current setting intact.
After rotation an in-flight authorized save may already have committed; reopen
to see the actual record. Unconfirmed drafts or picker results are not replayed
into the replacement screen.

The active theme paints the settings shell backdrop and toolbar accent. The
picker preview/editor and a shell showing a private background opt out of
Android window capture. A
center crop and software box blur are provisional, and shell labels have a
fixed contrast overlay. Default leaves the previous shell paints unchanged.
No global wallpaper, broader gallery/storage permission, remote account write,
new provider, P9 route, wardrobe or snapshot category. Local images are not
included in the existing settings backup.

## Evidence and remaining gaps

[verified, host] The [composed Settings probe](../../tests/ci/test_settings_theme.py)
runs the candidate picker, Apply, owner checks and shell behavior against
synthetic images with Android UI doubles and the actual private theme store. It
checks canceled/denied picks, duplicate callbacks, commit, reset, stale handoff,
scope and no draft transfer on recreation. The reference palette and EN/ZH
resources are checked separately. Five JVM store tests and the existing
Photo/shelf/system-route checks passed. Scoped API 35 Java compilation covered
the actual DesktopTools, theme, Photo and shelf sources with unrelated app
signatures as stand-ins; isolated AAPT2 linked the EN/ZH strings. No APK build.

Injected host-only allocation failures escaped all three previous worker
boundaries. Now import keeps the live editor usable, preview falls back to the
last drawn blur and cannot apply an unseen effect, and the shell keeps its
previous or default paint. Only the current owner gets a recovery message.
The probe also checks retry, stale owner and no committed change on failed
import. It throws dummy errors instead of allocating large images.

Android, actual chooser/media permissions, layout and matched 2.7.6 behavior
are **NOT_RUN**. Compare the original two-card thumbnail art and theme selection,
image crop gesture/preview, alpha and blur appearance, palette selection
accessibility, Back, failure/rotation, active settings scope and cold reopen on
an explicitly authorized disposable target with synthetic pictures. The app-owned
shell is only part of the original skin scope. No account or live service contact.
