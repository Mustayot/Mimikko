# Held classic wardrobe frame coverage

A held wardrobe candidate renders into its own EGL buffer before the existing
transparent staging mask and swap. The recovered classic GLES implementation
[sets the scene viewport and clears with zero alpha before drawing](../android/org/mimikko/launcher/companion/ClassicGles.java#L325-L327).
Before this check, a producer with nonzero RGB but zero alpha could be masked,
swapped, and admitted as the candidate's first frame. A focused Mesa control
reproduced that with the previous masking operation.

The maintained held candidate now checks the actual EGL extent against the
measured scene and looks for nonzero alpha in one `GL_RGBA/GL_UNSIGNED_BYTE`
readback pass before masking. The bound is 4096² pixels, with at most 64 KiB of
direct storage per tile. A single byte-alpha value of 1 counts; RGB under zero
alpha does not. The pack alignment is restored. Missing/insufficient alpha
capacity, an invalid extent, or a GL error fails the candidate rather than
replacing the committed look. The EGL selection requests a **minimum** alpha
size; a wider target is supported when the actual byte read succeeds. A value
too small to survive that conversion is not evidence of coverage. Normal
visible/steady frames do not read back pixels.

## Host reproduction

On Linux with Mesa EGL/GL and JDK 21 (FFM preview), use an Android API 35
signature jar to compile the production helper:

```sh
sh experiments/classic-runtime/held-frame-host/check.sh /path/to/android-35/android.jar
```

The Mesa compatibility-profile GL pbuffer test checks zero-alpha/nonzero-RGB
rejection, alpha 1 at the last corner across tile boundaries, the transparent
mask after a valid check, restoration of pack alignment, rejection of a real
GL read error, and extent/alpha-query negative controls. When supported it
also uses a native 16-bit floating-pixel pbuffer
([EGL_EXT_pixel_format_float](https://registry.khronos.org/EGL/extensions/EXT/EGL_EXT_pixel_format_float.txt))
with measurable byte alpha 1. The separate `ClassicWardrobeTest` controls
use GL10 doubles and the real render loop and wardrobe receipt: a rejected
held frame cannot replace the old persisted look, while an eligible held
frame commits through the existing lease, without recurring readbacks.

This proves the producer buffer has alpha before the intentional mask. It
does not prove the TextureView acquired a good frame or identify which model
produced the pixels. These checks are host-only: no Android EGL/TextureView,
original-file replay, or paired official 2.7.6 parity is exercised.
