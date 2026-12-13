# Texture handoff across context recreation

**Host experiment only.** Does the L3 texture upload still produce sampleable layers
if a bridge loses GL11 automatic mipmap generation? [#32](https://github.com/Mustayot/Mimikko/issues/32)
under [#7](https://github.com/Mustayot/Mimikko/issues/7). No character, file input,
Home change, runtime selection or acceptance result.

## Static lead

[verified, L3] At [9e41ac9](https://github.com/Mustayot/Mimikko/commit/9e41ac9954c4ee6ce6675cf69e349a48e663d047),
[platform upload](../../archived/decoded/smali_classes3/def/aue.smali#L29-L55)
passes true to the [stream overload](../../archived/decoded/smali_classes3/def/aui.smali#L178-L206)
and assigns the returned texture to the requested index. The
[bitmap overload](../../archived/decoded/smali_classes3/def/aui.smali#L20-L174)
tries GL11 `GENERATE_MIPMAP`, ends with min filter `LINEAR_MIPMAP_LINEAR` and
uploads halved levels until **either** dimension reaches one. Thus a manual
8×4 chain stops at 2×1, not 1×1. Actual atlas dimensions and L1 behavior UNKNOWN.
The [surface](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L85-L114)
requests RGBA8888 and depth 16. The
[frame setup](../../archived/decoded/smali/com/mimikko/live2d/view/b.smali#L150-L190)
sets `ONE, ONE_MINUS_SRC_ALPHA`; this is not a trace of the model's final draw state.

## Replay

Linux with Python 3, system Mesa, `libEGL.so.1` and `libGLESv2.so.2`. From the root:

```sh
export EGL_PLATFORM=surfaceless LIBGL_ALWAYS_SOFTWARE=1
python3 experiments/texture-handoff/probe.py
GALLIUM_DRIVER=softpipe python3 experiments/texture-handoff/probe.py
```

[verified, host] Debian 13 x86-64, Python 3.12.16, Mesa 25.0.7-2+deb13u1.
Both commands exited 0. ES1 context creation failed on both (`EGL_BAD_ALLOC`,
0x3003); **ES1 drawing NOT_RUN**. The distinct ES2 request returned ES 3.2
(llvmpipe, LLVM 19.1.7) and ES 3.1 (softpipe), respectively. Each ran twice
with newly created unshared contexts and 2×1 offscreen buffers.

- GL11's automatic flag was rejected (0x0500). After consuming that error,
  manual uploads and draws had no GL error. The 4×4 red square returned
  (128,0,0,128); the 8×4 green and 4×8 blue rectangles each returned opaque
  black (0,0,0,255). All inputs are synthetic solid premultiplied colors.
- Explicit `glGenerateMipmap` restored cumulative RGBA (128,0,0,128) →
  (64,128,0,192) → (32,64,128,224). Reversed order and double alpha each
  changed the result. The untouched pixel stayed transparent. Old texture
  names were not live before re-upload in the next context.

## Disposition

[inferred] Keep this as a regression control if a programmable bridge is needed.
Check complete levels and actual pixels after every context replacement, not
only upload return codes. Generated levels need not match Android bitmap
scaling. The test uses an independent shader and artificial stacking order,
not an Android surface, decoder, classic SDK or original character. It does
not establish a defect in any original or a reason to replace the classic path.

[unverified] The [original-pair requirements](../../docs/research/character-qualification.md#access-and-next-inputs)
remain open: first obtain one L1-confirmed variant with authorized bindings
and use scope, paired with a permitted compatible runtime. Compare on an
isolated Android target, including actual filter choice, blend, slot order,
silhouette and recovery. No original or device comparisons ran here.

## Sources

- [Probe](probe.py) and L3 method links above.
- [Character qualification](../../docs/research/character-qualification.md),
  [recovery decision](../../docs/decisions/0012-source-recovery-first.md).
