# Classic Home playback boundary

**PROVISIONAL #11 / #32. Playback owner available; no compatible renderer supplied.** [HomeCompanion](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java) still has its existing development fixture when unbound. The optional loader accepts only a prequalified local snapshot. No production caller supplies one, selects a character, loads a runtime, starts an original service or marks M144 ready. No original-variant, audio, GPU, timing or Android run. [Material and runtime gates](character-qualification.md) remain open.

## Binding one prepared variant

[provisional] [ClassicVariant](../../app/src/main/java/org/mimikko/launcher/companion/ClassicVariant.java) joins the [documented pack fields](../architecture/character-assets.md) §§3–4 for one skin and color. Supply a complete, separately authorized and verified pack index off-thread. Keys are exact pack-relative names. Decode `meta.json`, the selected color's `.model.json`, `action_categories.json` and `actions.json` as maps/lists with integer counts and times, retaining array order. Media values are non-null handles. Use the same immutable index for playback. No file access, decoding, integrity or permission checks are implied by a successful join.

- Bind model, physics and hits to the skin; keep textures in descriptor order under the selected color. Reject a missing required key before replacing the current variant.
- Join category ID to machine name and priority. Keep every action row, including duplicates. Resolve the declared body and voice independently. An absent or empty track field means no track; a named but unavailable track fails preparation. For the documented naming scheme only, look up optional lip by voice stem, never body. An unknown inventory is not a confirmed absence.
- Build `actions(language, level, nickname, random)` per profile. [Host tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicVariantTest.java) route a synthetic frame hit through session dispatch; no model, media decoder or Home owner ran. Reconcile C1.1 and its action bindings with an authorized L1 export before using this provisional layout. No inferred default, universal importer or backend decision.

## From a qualified export to Home

1. Off-thread, pass [ClassicPack](../../app/src/main/java/org/mimikko/launcher/companion/ClassicPack.java) a complete, trusted, read-only mapping of canonical keys to separately authorized local files. The upstream owner must verify provenance, integrity, hit definitions, profile, and model compatibility first. Android JsonReader reads only the four metadata documents above. No archive handling, loose-file discovery, content grant or automatic fallback. Discard the entire new selection on binding, decoding or resource-load failure.
2. A separately qualified renderer must use that same pack to prepare the model, ordered textures, physics and hit geometry, implement [PreparedSurface](../../app/src/main/java/org/mimikko/launcher/companion/ClassicHomePlayback.java), and queue graphics operations on its own thread. Attach on the UI thread. On refusal, release the proposed surface; on success Home owns it. For every resume, publish [one immutable frame](../../app/src/main/java/org/mimikko/launcher/companion/ClassicFrame.java) at a time on that presentation, including ordered model-space regions and the exact [column-major GLES matrix](https://developer.android.com/reference/android/opengl/Matrix) for the displayed view. This adapter assumes a full-view viewport and model plane z=0. Publish null on resize, loss or non-touchable state. Pass view-local coordinates and the originating presentation on recognized taps or flicks. The inverse projection rejects singular, behind-camera and depth-clipped points. Delayed gestures and late frames cannot enter a later resume interval. A null lip key clears the prior mouth queue. No current provider, graphics load, transformation, gesture recognition or live swap is claimed.
3. [ClassicPerformer](../../app/src/main/java/org/mimikko/launcher/companion/ClassicPerformer.java) drives one Home client. The [timing source](../../app/src/main/java/org/mimikko/launcher/companion/ClassicActionTiming.java) and its unit test are unchanged from [#124 at 2f87eda](https://github.com/Mustayot/Mimikko/pull/124/commits/2f87edab6ae070dd77a2bec05c73677b6c87b63b). Supply actual time bands, not inferred defaults. After resume or completion post one idle choice outside session dispatch. A new order or pause invalidates it. At night a wake request resets the 20-second sleep-idle delay. Apply master mute to all orders and the touch preference to tap requests.
4. [ClassicVoice](../../app/src/main/java/org/mimikko/launcher/companion/ClassicVoice.java) prepares a local Ogg descriptor on one media looper. Pass the same elapsed start to motion and mouth, seek past preparation lag and drop expired starts. Stop on replacement, mute, focus loss or pause. Release each focus request on completion or interruption. Motion remains independent of speaker availability. These are provisional host choices, not measured device synchronization. See [MediaPlayer](https://developer.android.com/reference/android/media/MediaPlayer), [supported formats](https://developer.android.com/media/platform/supported-formats) and [audio focus](https://developer.android.com/media/optimize/audio-focus).

### Workspace input

[L3 static] [MimikkoWorkspace.dispatchTouchEvent](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L121)
forwards a scroll-aware sample and leaves the native return value to its
superclass. [Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
distinguishes confirmed taps and movement. See the [pose and displacement
rules](../../experiments/classic-runtime/action-input.md#action-input-and-interruption).

[PROVISIONAL] The [Home constructor](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java)
accepts a launcher registration function. The one-argument constructor has
no such registration. Integration passes an adapter to the native blank-cell
observer, not a second gesture recognizer. A managed surface declines direct
touch even between windows. Only a texture update after UI publication of
an unmasked frame can register an exact prepared original. A transparent
wardrobe trial cannot take over; a lost window or replaced selection cannot
deliver a late tap to the next one. Motion and optional voice still require
a matching named action in the selected profile.

The combined source experiment observes **after** native dispatch, not before
as in L3. Only an unclaimed, handled blank Companion cell is eligible; menu,
notes, widget and pager ownership take precedence. Android delivery, moving
pose alignment, long press, accessibility, speech and paired L1 are NOT_RUN.
This branch alone does not install the launcher adapter or a renderer.

Run `python3 -B experiments/classic-runtime/foreground-events/workspace-host.py`
for [registration and revocation controls](../../experiments/classic-runtime/foreground-events/workspace-host.py),
and [ClassicRenderLoopTest](../../app/src/test/java/org/mimikko/launcher/companion/ClassicRenderLoopTest.java)
for sealed, resized and failed windows. These test doubles cannot qualify
an Android gesture. Use the [combined checklist](../../experiments/classic-runtime/shake-input.md#blank-space-workspace-gate-before-enabling-a-real-catalog)
when exercising a real target.

### Foreground transport reactions

[PROVISIONAL L3, #11/M123] The [settings rows](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
place network reminders immediately after battery. The archived strings
a98/a99 and the [preference key cNL](../../archived/decoded/smali_classes3/def/bep.smali)
identify the default-on speech setting. In [NetworkReceiver](../../reference/source/com/mimikko/servant/receivers/NetworkReceiver.java)
the two disconnects have different names: leaving Wi-Fi for no active
network uses wifi_no; losing mobile uses network_no. Switching to Wi-Fi
uses wifi_yes and switching to cellular uses network_yes. A settled change
enters the same category, time-band, sleep and priority rules as the other
orders; muting its voice does not remove lip or body tracks.

Only the [private runtime profile](../../app/classic-runtime.gradle) adds
ACCESS_NETWORK_STATE via a debug manifest overlay. It does not add INTERNET,
read identifiers or SSIDs, probe the network, or monitor outside a qualified
foreground window. The ordinary app can store the switch, not make a
renderer available. This role branch supplies the adapter; exercising the
profile also needs the integrated localClassic build wiring.

Unlike L3 broadcasts, the default-route callback samples a baseline without
announcing it, waits 500 ms for transport handoff and ignores duplicate
states. It does not infer the home-network go_home action or equate a VPN,
mixed or unsupported transport with a disconnect. The first known state
after an unsupported route is a baseline. The private and ordinary APK
manifests, real callback timing, matched media and paired 2.7.6 comparison
remain NOT_RUN. With the [trial classes](../../experiments/classic-runtime/playback-trial/README.md#source-check-and-synthetic-controls)
already compiled, run:

```sh
python3 -B experiments/classic-runtime/foreground-events/network-host.py "$sdk" "$new_classes_output/classes"
```

This exercises the actual callback, preference policy, performer, session
and speaker against host doubles, not Android or sound playback.

### Call and clip boundaries

[Verified, L3 static] [ServantControllerService](../../reference/source/com/mimikko/servant/service/ServantControllerService.java#L368)
uses [g.hf](../../reference/source/com/mimikko/servant/utils/g.java#L615) to
suppress speech when the phone is ringing or off hook. The order itself can
still drive mouth and body. [PROVISIONAL] Classic Home and the isolated
playback trial use the local audio mode, not phone state. A non-normal or
unavailable mode suppresses speech at admission and before a pending start.
This needs no new permission but may also suppress a VoIP session, and may
miss a call that leaves the reported mode normal. Once playing, interruption
uses audio focus, not an ongoing call monitor.

If the decoder reports a positive clip length, both seek completion and focus
acquisition must finish before the earlier of the clip and order deadlines,
measured from the original motion start. Unknown lengths keep the order
deadline. No clip is inferred from a body, lip or later voice pack.

[Host controls](../../experiments/classic-runtime/playback-trial/README.md#source-check-and-synthetic-controls)
exercise call transitions, lease loss during a mode query, focus interruption
and late seek completion. No real call, sound, Android or paired 2.7.6
observation was made. Verify them separately with matched tracks on a device.

[Host tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicPerformerTest.java) use synthetic schedules, frame, output and clock: accepted-hit preemption, muted lip/body continuity, night wake, stale callbacks and release. [Projection cases](../../app/src/test/java/org/mimikko/launcher/companion/ClassicFrameTest.java) exercise a rotated non-square view, perspective division, clipped planes and geometry retained after the source matrix changes. Android loader, decoder, focus, visual presentation and official paired timing remain NOT_RUN locally. Check off-thread failure before attachment, slow prepare and seek, denial, stale completion during replacement, Home transitions and surface reconstruction on a qualified target.

## Named actions

[verified, L3 static] [ServantControllerService.ak](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L587) builds a name list and admits each category before querying. It tries the time-suffixed machine name before the plain name. During sleep, unless the name contains `sleep`, a name containing `tap_` or equal to `awake` goes exclusively to `awake`; other names go to `sleep_idle`. See [controller Java](../../reference/source/com/mimikko/servant/service/ServantControllerService.java#L296) and [name lookup](../../reference/source/com/mimikko/servant/utils/a.java#L33).

[verified, L3 static] The [row predicates](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L785) always constrain category ID, servant and language. The default salutation (`默认称呼`) additionally requires both nickname and level. A custom salutation first matches nickname **across** levels. If either preferred query is empty, retry at the current level **without** a nickname predicate. Only the first eligible nonempty result supplies the [random draw](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L242).

[provisional] Build [ClassicActions](../../app/src/main/java/org/mimikko/launcher/companion/ClassicActions.java) off-thread for one profile. Supply validated, prejoined rows in source order with category machine name, category priority on each order and independently resolved tracks. Keep duplicates. Rebuild on profile or variant change. The prepared session's `submitAction` takes sleep and time-code inputs and routes the selected row through the same dispatch as direct orders. A miss neither consumes randomness nor cancels pending idle. No actual catalog, database ordering, official time bands, weather events or general source-specific sound policy are established. Compare these and marker spelling against L1 before promotion.

## Recovered dispatch

[verified, L3 static] Direct orders enter after category resolution, random selection and service routing, for a live client and a prepared model. [ClassicSession](../../app/src/main/java/org/mimikko/launcher/companion/ClassicSession.java) accepts resolved order fields, not arbitrary URIs. Each missing binding is null. A qualified owner must validate these keys, supply the voice source's original completion-path discriminator and resolve the independent lip key; never derive body from voice or fetch missing material here.

| L3 decision | Candidate and limit |
| --- | --- |
| [ServantControllerService.ak](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L746) admits a greater priority, elapsed deadline or another live client after an order with needPlaySound false. | Reject an equal priority one millisecond before the deadline on the same client; admit at equality. Silence is based on the submitted sound decision, not actual speaker output. Only resolved in-app orders; no background or forced service delivery. |
| [Service routing](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L401) combines request, mute, sound availability and suppression. [Sound helper](../../reference/source/com/mimikko/servant/utils/g.java#L723) exits before playback when not requested. | Owner supplies the policy result including mute. An absent sound always disables voice. The session alone does not prove speaker output, focus grants or physical interruption. The fixture mute control is not a classic account setting. |
| [Manager](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali#L481) requests sound, checks the model and conditionally starts lip and body, then signals duration. [Order](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_service/ServantOrder.smali#L296) maps each zero body fade separately to 2,000 ms. | Prepared-model branch only. Request audible voice, then if a voice file exists replace lip even when muted, then dispatch an available body. Keep voice, lip and body separate. No proof of actual onset or synchronization. |
| [aud.c / eS](../../archived/decoded/smali_classes3/def/aud.smali#L1219) apply the two body fades, clear the lip queue before checking the sound path, skip a path containing `complete`, and set both lip fades to zero. | A null lip request clears only. No voice means no call to clear lip. The backend must own independent queues; no GL or vendor code is reproduced here. |
| [cM](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L2559) sets the elapsed deadline and posts idle after duration + 10 ms. [afE](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L534) resets current priority before selecting idle. | Use elapsed realtime for admission, a delayed UI callback for idle. A newer order, pause or release invalidates pending callbacks. Idle is a request, not a selected motion or evidence of completed presentation. |

## Ownership and tests

[provisional] Only an in-process owner of a separately qualified, already prepared surface may call `attachClassic` on the UI thread. The optional owner above is not installed by default. A null return leaves lifetime with the caller. Success transfers exclusive presentation to Home. The owner may submit orders on the UI thread, and release once finished. The backend must enqueue work on its owning audio/GL threads, never synchronously re-enter these callbacks and handle surface recreation and resource disposal there.

The settled Home, focus, visibility, workspace, drag and overlay gates apply independently of any bird selection. Pause cancels the timer. A backend exception or scheduling refusal closes the session and hides the surface. Detach or disposal releases it. Teardown does not represent a failed new load as a successful swap. Original reload, model-null behavior, pending orders before readiness, selection persistence, visual composition, force dispatch, asset and audio failure isolation and input hit regions are outside this contract. Compare those and actual pause/resume state separately using the [matched-device procedure](../development/build-and-test.md#isolated-reference-passes).

- [Host lifecycle tests](../../app/src/test/java/org/mimikko/launcher/companion/ClassicSessionTest.java): run the app unit tests. Check named action selection, strict priority, exact deadline, silent client replacement, missing tracks, mute, both fades, interruptions, stale idle, failure and release. Synthetic calls only.
- [L3 replay](../../tests/ci/test_java_recovery.py): run `python -B -m unittest discover -s tests/ci -p test_java_recovery.py -v` in a full checkout with JDK 17+. The [temporary probe](../../tests/analysis/ClassicOrderProbe.java.in) compiles the entire original first-party ServantOrder against parcel signatures only, the manager's prepared-model dispatch method and the controller's admission predicate, category selection and random draw, each digest-pinned. Compare 72 dispatch, 108 admission and 1,080 named action cases to the app. The model, service, clock and database are doubles. The selector uses synthetic one-to-one category joins, two seeds and equal starting clocks. Compare voice identity and random state, not Android database behavior or media. The probe checks the manager's decision to call lip, **not** the inside of the lip loader, parceling, physical timing or IPC.
- Repeat on an isolated qualified device only when permitted: verify no backend leaves the prior underlay unchanged, then bind one approved surface, settle, interrupt, open an overlay, swipe off-page, detach and recreate. On each transition inspect visible owners, stale work and audio independently. No protected inputs or devices are required by the automated tests.
