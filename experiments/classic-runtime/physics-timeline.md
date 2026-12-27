# Authored physics on two historical outfits

**Host only.** The recovered Java 2.0.06 runtime applies the original
physics sidecar and visibly deforms the real C1.2 and C4.1 meshes after
a controlled head/body input is already released. This is authored
physics driven by a diagnostic pulse, not an authored MTN motion,
idle loop, tap reaction, recording, lip track or Android result.

## Run the isolated comparison

Use the [Java geometry setup](java-geometry.md#reproduce-locally) and
the exact same owner-authorized, already-readable color setting outside
the checkout. Keep its own parent physics sidecar in its declared
relative location. Do not substitute a default sidecar, synthesize the
strand parameters or copy private material into Git.

```sh
python3 -B experiments/classic-runtime/physics_timeline.py \
    "$out/classes" "$sdk" "$private_color_setting"
```

[The host reader](physics_timeline.py) checks that the declared
physics name resolves to the same parent skin. It sends numeric settings
and named channels to the [Java timeline](ClassicPhysicsTimeline.java);
the staged 2.0.06 `PhysicsHair` performs the simulation. The test checks
each input and output against the MOC's actual parameter-definition
table, so a missing channel cannot silently become a newly allocated
dummy parameter. Like [the existing adapter](android/org/mimikko/launcher/companion/ClassicGles.java),
it preserves strand order and the `x` / `y` / `angle` source and
`angle` / `angle_v` target mapping. It does not change that adapter.

The comparison advances monotonic 16 ms ticks, setting the head/body
channels only from ticks 10 through 29. At sampled ticks 31 and 240,
those channels are neutral everywhere. A matched no-physics run
receives the same pulse; a no-stimulus control runs real physics without
the pulse. Diagnostic values are not original observations or an angular
user-gesture model. Pose, physics and hit data remain isolated from
production readiness.

## Results

On Java 21, the API 35 compile jar, and Mesa 25.0.7 llvmpipe desktop
compatibility GL, both paired exports resolved six strands and seven
authored targets. All seven targets changed with the pulse; neither
control showed motion, and their pixels at tick 31 were identical. The
maximum absolute target response was 1.0 before tick 50 and 0.023435
after tick 210. The motion relaxed without assuming exact convergence.

| Pair | Changed RGBA pixels at tick 31 vs neutral | At tick 240 vs neutral |
| --- | ---: | ---: |
| C1.2 | 68,974 | 18,248 |
| C4.1 | 76,065 | 19,941 |

All eight clear-texture controls were fully zero. The actual alpha
layers and all ordered atlas slots were preserved. This verifies a
recoverable part of the character's movement, not the original
time/gesture supply or GPU frame pacing.

An Android pass next needs a properly provisioned disposable instance.
The [existing isolated visual test](android-visual/README.md) exercises
the real texture/compositor path, and the [authored action gate](first-original-action.md)
still needs the exact authorized idle and voiced tap rows and their loose
tracks. No hosted upload, readiness or manifest change follows from
this host result.

## Continue the same role's hair through a resize

**PROVISIONAL P1/M128 / #11.** The original
[renderer](../../reference/source/com/mimikko/live2d/view/b.java) updates
the viewport and projection when its size changes. The
[manager](../../reference/source/com/mimikko/live2d/view/a.java) updates
the view without replacing the Live2D model; its normal frame still
[updates the same physics](../../reference/source/def/Live2dModel.java).
The maintained TextureView instead reconstructs the model for a new EGL
scene. Its strand integrators and per-model physics clock previously
started over, even though the same role's body and gaze could continue.

The already-qualified renderer now carries only the last successfully
swapped, unmasked strand state and its original physics epoch through
a replacement of that exact presentation. The existing context-loss
retry can use the same state; this is a local adaptation, not a claim
about the donor's EGL failure handling. Pausing, replacing the role or
starting a new presentation does not carry it. Failed, masked and
retired swaps cannot advance the saved state. The replacement still
loads the exact admitted descriptor afresh. No model object, atlas,
sensor signal, sound, action, or permission crosses this boundary.

The [staged host](test_motion_enqueue.py) runs the actual scene methods,
Cubism 2 solver and render loop with an invented scalar input and a GL
double. With identical timestamps, the uninterrupted strand's first
resize sample was −0.36675575 and the old replacement was 0; the new
replacement matches both its angle and velocity, including following
frames and failed, masked and retired swap controls. The
[native context probe](../../tests/ci/test_classic_context_return.py)
also drives the actual context-replacement and new-presentation methods
against EGL signatures. Staged Android API 35 source compile passed;
installed pixels, original-role deformation on a device and paired
official 2.7.6 are **NOT_RUN**.
