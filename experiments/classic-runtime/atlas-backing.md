# Where the faint backing pixels come from

**Host result, not a change to the character.** For two historical
Mengmengnai outfits, an upper and a lower point on the apparent rectangular
backing came from the meshes assigned to `tap_head` and `tap_leg`.
They did not arise from a nonzero clear, framebuffer copy, blending overlap
or broken mipmap generation at those sampled points. Preserve the meshes
and textures as supplied.

## Reproduce

Use the [Java geometry setup](java-geometry.md#reproduce-locally). Use
only the authorized C1.2 or C4.1 ordinary private color setting, with
the matching parent and atlases outside the checkout. Run one host
diagnostic per pair:

```sh
python3 -B experiments/classic-runtime/atlas_backing.py \
    "$out/classes" "$sdk" "$private_color_setting" C1.2
```

Use `C4.1` for the second pair. The pair key checks the observed geometry
and pixel result; it does not authenticate or grant use of an export.
No raw frame, mesh data, local identifier, path or private input is
written to the repository. Keep the local diagnostic output private.

## What the experiment distinguishes

The [Java tracer](ClassicGeometryTrace.java) checks exact index order
and indexed positions against the current resolved hit meshes. It does
not infer a hit role from a rectangular silhouette or its draw order.
The [desktop experiment](atlas_backing.py) reads premultiplied RGBA
after each indexed draw at (302, 77) and (300, 725). It maps each point
through the covering triangle to the uploaded atlas's bilinear base-level
footprint. Both draws used slot 1 and the ordinary premultiplied blend
`GL_ONE, GL_ONE_MINUS_SRC_ALPHA`. In both cases the sample was zero
until its contributing draw and no subsequent draw changed it.

| Pair | Point and exact hit mesh | One-based draw | Base texel alpha | Resulting raw RGBA |
| --- | --- | ---: | ---: | --- |
| C1.2 | Upper, `tap_head` | 101 | 2/255 | (1, 1, 1, 2) |
| C1.2 | Lower, `tap_leg` | 15 | 2/255 | (1, 1, 1, 2) |
| C4.1 | Upper, `tap_head` | 115 | 1/255 | (1, 1, 1, 1) |
| C4.1 | Lower, `tap_leg` | 20 | 1/255 | (1, 1, 1, 1) |

Omitting just those two indexed draws, while preserving all state commands,
made both backing samples zero and left the face at 255 and an off-model
corner at zero. It changed alpha at 16,547 pixels for C1.2 and 16,396 for
C4.1, including overlaps; it is a diagnostic, not an approved rendering
policy. A third pass generated desktop mipmaps with trilinear minification:
both backing samples, face and corner retained their base alpha. Deliberately
claiming the C4.1 input as C1.2 failed. Both ordinary geometry runs and the
existing desktop synthetic smoke still passed. Java 21, API 35 compile jar,
Mesa 25.0.7 llvmpipe OpenGL 4.5 compatibility.

## Legacy path and remaining check

[L3 model draw](../../archived/decoded/smali_classes3/def/aud.smali) calls
the ordinary model renderer before a separately gated debug overlay.
[L3 fixed-function blending](../../archived/decoded/smali_classes3/def/bty.smali)
sets the premultiplied blend for ordinary meshes. The
[L3 uploader](../../archived/decoded/smali_classes3/def/aui.smali) decodes
Android bitmaps and supports a variant with generated and explicitly
scaled mip levels. The host mip control is **not** a reproduction of its
Android bitmap decode, mip chain, placement or TextureView compositor.
These observations support preserving 1–2 alpha levels, not normalizing
them away or disabling a mesh based on its hit role.

## Ordinary Android atlas minification

**PROVISIONAL #11/#32, qualified Cubism 2 renderer.** The
[L3 model texture caller](../../archived/decoded/smali_classes3/def/aue.smali#L29-L53)
selects the [bitmap mip upload](../../archived/decoded/smali_classes3/def/aui.smali#L178-L207),
not the alternate linear stream branch. The
[bitmap overload](../../archived/decoded/smali_classes3/def/aui.smali#L33-L169)
enables generated/trilinear sampling and uploads each explicitly
filtered half-size Android bitmap from the previous level. It stops
after uploading the first level whose width or height is one.

The [maintained GL11 uploader](android/org/mimikko/launcher/companion/ClassicGles.java)
now follows that additional explicit sequence, instead of relying
only on generated levels after level zero. It keeps the existing GL10
linear fallback, premultiplication, clamp-to-edge and atlas bounds.
The clear-texture control still goes through the same upload path with
transparent inputs. Generated intermediate Bitmap objects are released
on success or failure, and no new texture source or authority is added.

[Host upload records](../../tests/ci/test_classic_atlas_mips.py) drive
the actual adapter methods with synthetic inputs to cover dimensions,
predecessor order, filtering, GL flags, cleanup and the transparent
probe. They do not measure actual bitmap filter pixels, a GLES driver,
installed Android or parity with the official 2.7.6 artist atlases.

On a disposable paired Android run, capture the same release, exact
outfit and placement. Read standalone candidate EGL/TextureView RGBA and
compare the actual original and candidate app over two solid backgrounds
without modifying either product for the comparison. Sample backing,
opaque artwork, and off-model pixels, and independently tap the head and
leg areas. Check near and reduced scales for differences in mipmaps or
compositing. Official alpha parity and Android remain **NOT_RUN**.
