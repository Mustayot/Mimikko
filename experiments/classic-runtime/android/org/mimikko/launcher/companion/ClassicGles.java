package org.mimikko.launcher.companion;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.opengl.GLUtils;
import android.os.SystemClock;

import def.btw;
import def.bvl;
import jp.live2d.ClassicSavedParameters;
import jp.live2d.Live2D;
import jp.live2d.motion.ClassicMotionStart;
import jp.live2d.motion.b;
import jp.live2d.motion.d;
import jp.live2d.physics.ClassicHairState;
import jp.live2d.physics.PhysicsHair;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.InputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.LongSupplier;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;

/**
 * Local L3 adapter only. The owner supplies an already-qualified export and its
 * validated view/model transforms; no catalog lookup or directory scanning here.
 */
final class ClassicGles implements ClassicSurface.Model {
    private final BodyChannel body = new BodyChannel();
    private final d lip = new d();
    private ClassicPose pose;
    private final List<PhysicsHair> hair = new ArrayList<>();
    private final float[] transform;
    private final ClassicGaze gaze;
    private final ClassicGaze.View baseView;
    private ClassicGaze.View currentView;
    private final String witnessedTap;
    private final List<Hit> hits = new ArrayList<>();
    private GL10 gl;
    private btw model;
    private int authoredParameters;
    private ClassicPack pack;
    private ClassicVisualPack visual;
    private long physicsStarted;
    private long atlasPixels;
    private boolean clearProbeAtlases;
    private float roll;

    @Override public void tilt(float degrees) { roll = degrees; }

    private ClassicGles(float[] matrix, String witnessedTap, ClassicGaze.View view) {
        transform = matrix.clone();
        baseView = currentView = view;
        gaze = new ClassicGaze(view);
        this.witnessedTap = witnessedTap;
    }

    /** The pinned owner takes this path after qualifying the exact export and transform. */
    static ClassicExport.Backend exportBackend(List<ClassicActionTiming.Band> bands, boolean l3Activities) {
        List<ClassicActionTiming.Band> timing = Collections.unmodifiableList(new ArrayList<>(bands));
        return (pack, witnessedTap, matrix, view) -> binding(pack, matrix, timing, l3Activities, witnessedTap, view);
    }

    // Only the isolated trial calls this. The pack was already pinned and row-checked.
    static ClassicSurface trialSurface(Context context, ClassicPack pack, float[] placement,
            ClassicGaze.View view, String witnessedTap, Consumer<BooleanSupplier> failed) {
        float[] matrix = checkedTransform(placement);
        return new ClassicSurface(context, pack, () -> new ClassicGles(matrix, witnessedTap, view), failed);
    }

    private static float[] checkedTransform(float[] viewTimesModel) {
        if (viewTimesModel.length != 16) throw new IllegalArgumentException("Missing transform");
        float[] matrix = viewTimesModel.clone();
        for (float value : matrix) {
            if (!Float.isFinite(value)) throw new IllegalArgumentException("Invalid transform");
        }
        return matrix;
    }

    private static ClassicReadiness.Prepared binding(ClassicPack pack, float[] viewTimesModel,
            List<ClassicActionTiming.Band> bands, boolean l3Activities, String witnessedTap, ClassicGaze.View view) {
        float[] matrix = checkedTransform(viewTimesModel);
        List<ClassicActionTiming.Band> timing = Collections.unmodifiableList(new ArrayList<>(bands));
        return new ClassicAlarmVoice.Prepared() {
            private final ClassicAlarmVoice.Source alarm = l3Activities
                    ? new ClassicAlarmVoice.Source(pack, timing) : null;

            @Override public ClassicAlarmVoice.Source alarmVoice() { return alarm; }
            @Override public ClassicAppearance appearance() { return pack.variant.appearance; }
            @Override public ClassicVoiceProfile voiceProfile() { return pack.profile; }
            @Override public boolean l3Activities() { return l3Activities; }

            @Override public ClassicHomePlayback.PreparedSurface create(Context context,
                    Consumer<BooleanSupplier> failed) {
                return new ClassicSurface(context, pack, () -> new ClassicGles(matrix, witnessedTap, view),
                        failed, l3Activities ? view : null);
            }
            @Override public ClassicHomePlayback.PreparedSurface createPage(Context context,
                    Consumer<BooleanSupplier> failed) {
                if (!l3Activities) return null;
                ClassicGaze.View page = ClassicPagePlacement.firstView();
                float[] foreground = ClassicPagePlacement.replaceView(matrix, view, page);
                return new ClassicSurface(context, pack,
                        () -> new ClassicGles(foreground, witnessedTap, page), failed, page,
                        ClassicSurface.Placement.FOREGROUND);
            }

            @Override public List<ClassicActionTiming.Band> schedule() { return timing; }
        };
    }

    @Override public void load(GL10 target, ClassicPack input) {
        pack = input;
        loadVisual(target, input.visual);
    }

    /** Same model/atlas/physics setup, without a playback session or a readiness provider. */
    static ClassicGles openVisualProbe(GL10 target, ClassicVisualPack visual, float[] placement,
            ClassicGaze.View view, boolean clearAtlases) {
        ClassicGles probe = new ClassicGles(checkedTransform(placement), null, view);
        probe.clearProbeAtlases = clearAtlases;
        boolean opened = false;
        try {
            probe.loadVisual(target, visual);
            opened = true;
            return probe;
        } finally {
            if (!opened) probe.release();
        }
    }

    private void loadVisual(GL10 target, ClassicVisualPack input) {
        visual = input;
        gl = target;
        Live2D.init();
        Live2D.getError();
        ClassicGeometry variant = visual.geometry;
        try (InputStream stream = visual.open(variant.model)) {
            model = btw.F(stream);
            authoredParameters = ClassicSavedParameters.authoredCount(model);
            if (!dimension(model.getCanvasWidth()) || !dimension(model.getCanvasHeight())) {
                throw new IllegalArgumentException("Empty canvas");
            }
            model.d(gl);
            model.gs(true);
            for (int i = 0; i < variant.textures.size(); i++) {
                upload(i, variant.textures.get(i));
            }
            JSONArray areas = metadata(variant.hitAreas).getJSONArray("hitareas");
            if (areas.length() > 128) throw new IllegalArgumentException("Unsupported hit count");
            for (int i = 0; i < areas.length(); i++) {
                JSONObject row = areas.getJSONObject(i);
                int part = model.mK(row.getString("areaId"));
                if (part >= 0) hits.add(new Hit(part, row.getInt("action"), row.getString("actionName")));
            }
            if (witnessedTap != null) {
                if (hits.isEmpty()) throw new IllegalArgumentException("No model hits");
                boolean matched = false;
                for (Hit hit : hits) {
                    if (hit.gesture == ClassicHitAreas.TAP && witnessedTap.equals(hit.action)) {
                        matched = true;
                        break;
                    }
                }
                if (!matched) throw new IllegalArgumentException("Original tap does not resolve to the model");
            }
            physicsStarted = bvl.aMt();
            JSONArray physics = metadata(variant.physics).getJSONArray("physics_hair");
            if (physics.length() > 128) throw new IllegalArgumentException("Unsupported physics count");
            for (int i = 0; i < physics.length(); i++) addHair(physics.getJSONObject(i));
            // L3 eM saves the model's parameter buffer before Live2dModel applies
            // the descriptor. The normal aLe/queue/aLf sequence still owns motion
            // parameters; separate part opacities survive that first restore.
            model.aLf();
            for (ClassicGeometry.InitialValue initial : variant.initialParameters) {
                model.d(initial.id, initial.value);
            }
            for (ClassicGeometry.InitialValue initial : variant.initialPartOpacities) {
                model.g(initial.id, initial.value);
            }
            pose = input.pose == null ? null : new ClassicPose(input.pose, poseParts());
        } catch (IOException | JSONException invalid) {
            throw new IllegalArgumentException("Incomplete classic variant", invalid);
        }
    }

    private ClassicPose.Model poseParts() {
        return new ClassicPose.Model() {
            @Override public int parameterIndex(String id) { return model.mH(id); }
            @Override public int partIndex(String id) { return model.mI(id); }
            @Override public float parameter(int index) { return model.qQ(index); }
            @Override public void parameter(int index, float value) { model.o(index, value); }
            @Override public float opacity(int index) { return model.qR(index); }
            @Override public void opacity(int index, float value) { model.r(index, value); }
        };
    }

    private JSONObject metadata(String key) throws IOException, JSONException {
        byte[] bytes = new byte[visual.size(key)];
        if (visual.readAt(key, 0, bytes, 0, bytes.length) != bytes.length) throw new IOException("Incomplete JSON");
        return new JSONObject(new String(bytes, StandardCharsets.UTF_8));
    }

    private static boolean dimension(float value) { return value > 0 && value <= 4096; }

    private void upload(int slot, String key) throws IOException {
        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        try (InputStream input = visual.open(key)) {
            BitmapFactory.decodeStream(input, null, bounds);
        }
        if (!"image/png".equals(bounds.outMimeType) || !dimension(bounds.outWidth)
                || !dimension(bounds.outHeight)) {
            throw new IOException("Unsupported atlas format or dimensions");
        }
        atlasPixels += (long) bounds.outWidth * bounds.outHeight;
        if (atlasPixels > 24L * 1024 * 1024) throw new IOException("Unsupported total atlas size");
        int[] id = new int[1];
        try (InputStream input = visual.open(key)) {
            Bitmap image = BitmapFactory.decodeStream(input);
            if (image == null) throw new IOException("Invalid atlas");
            try {
                if (image.getWidth() != bounds.outWidth || image.getHeight() != bounds.outHeight) {
                    throw new IOException("Atlas dimensions unavailable");
                }
                gl.glGenTextures(1, id, 0);
                if (id[0] == 0) throw new IOException("No GL texture");
                model.co(slot, id[0]);
                int texture = GL10.GL_TEXTURE_2D;
                gl.glBindTexture(texture, id[0]);
                boolean mipmaps = gl instanceof GL11;
                if (mipmaps) ((GL11) gl).glTexParameteri(texture, GL11.GL_GENERATE_MIPMAP, GL10.GL_TRUE);
                gl.glTexParameterf(texture, GL10.GL_TEXTURE_MIN_FILTER,
                        mipmaps ? GL10.GL_LINEAR_MIPMAP_LINEAR : GL10.GL_LINEAR);
                gl.glTexParameterf(texture, GL10.GL_TEXTURE_MAG_FILTER, GL10.GL_LINEAR);
                gl.glTexParameterf(texture, GL10.GL_TEXTURE_WRAP_S, GL10.GL_CLAMP_TO_EDGE);
                gl.glTexParameterf(texture, GL10.GL_TEXTURE_WRAP_T, GL10.GL_CLAMP_TO_EDGE);
                gl.glTexEnvf(GL10.GL_TEXTURE_ENV, GL10.GL_TEXTURE_ENV_MODE, GL10.GL_MODULATE);
                if (clearProbeAtlases) {
                    Bitmap blank = Bitmap.createBitmap(bounds.outWidth, bounds.outHeight,
                            Bitmap.Config.ARGB_8888);
                    try {
                        blank.eraseColor(0);
                        uploadLevels(texture, blank, mipmaps);
                    } finally {
                        blank.recycle();
                    }
                } else {
                    uploadLevels(texture, image, mipmaps);
                }
                if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IOException("Atlas upload failed");
            } finally {
                image.recycle();
            }
        }
    }

    private static void uploadLevels(int texture, Bitmap base, boolean mipmaps) {
        // The ordinary L3 uploader retains automatic mipmaps and also uploads
        // sequential, filtered Bitmap levels, stopping once either axis is one.
        Bitmap current = base;
        try {
            for (int level = 0; ; level++) {
                GLUtils.texImage2D(texture, level, current, 0);
                int width = current.getWidth(), height = current.getHeight();
                if (!mipmaps || width == 1 || height == 1) return;
                Bitmap next = Bitmap.createScaledBitmap(current, width / 2, height / 2, true);
                if (current != base) current.recycle();
                current = next;
            }
        } finally {
            if (current != base) current.recycle();
        }
    }

    private void addHair(JSONObject row) throws JSONException {
        PhysicsHair strand = new PhysicsHair();
        JSONObject setup = row.getJSONObject("setup");
        strand.q(value(setup, "length"), value(setup, "regist"), value(setup, "mass"));
        JSONArray src = row.getJSONArray("src");
        for (int i = 0; i < src.length(); i++) {
            JSONObject item = src.getJSONObject(i);
            PhysicsHair.Src type;
            switch (item.getString("ptype")) {
                case "x": type = PhysicsHair.Src.SRC_TO_X; break;
                case "y": type = PhysicsHair.Src.SRC_TO_Y; break;
                case "angle": type = PhysicsHair.Src.SRC_TO_G_ANGLE; break;
                default: throw new JSONException("Unknown physics source");
            }
            strand.a(type, item.getString("id"), value(item, "scale"), value(item, "weight"));
        }
        JSONArray targets = row.getJSONArray("targets");
        for (int i = 0; i < targets.length(); i++) {
            JSONObject item = targets.getJSONObject(i);
            PhysicsHair.Target type;
            switch (item.getString("ptype")) {
                case "angle": type = PhysicsHair.Target.TARGET_FROM_ANGLE; break;
                case "angle_v": type = PhysicsHair.Target.TARGET_FROM_ANGLE_V; break;
                default: throw new JSONException("Unknown physics target");
            }
            strand.a(type, item.getString("id"), value(item, "scale"), value(item, "weight"));
        }
        hair.add(strand);
    }

    private static float value(JSONObject row, String field) throws JSONException {
        float result = (float) row.getDouble(field);
        if (!Float.isFinite(result)) throw new JSONException("Invalid physics value");
        return result;
    }

    @Override public void idle() {
        body.aLZ();
        lip.aLZ();
    }

    @Override public void body(String key, int fadeIn, int fadeOut, long start) {
        body.stage(loadMotion(key, fadeIn, fadeOut), start, () -> true);
    }

    @Override public void stageBody(String key, int in, int out, long start, BooleanSupplier consume) {
        body.stage(loadMotion(key, in, out), start, consume);
    }

    @Override public void restoreBody(String key, int in, int out, long start) {
        orderedBody(key, in, out, start);
    }

    @Override public int orderedBody(String key, int in, int out, long start) {
        return queue(body, key, in, out, start);
    }

    @Override public int orderedBody(String key, int in, int out, long start, long fadePreviousAt) {
        return queue(body, key, in, out, start, fadePreviousAt);
    }

    @Override public ClassicSurface.Model.BodyEnqueue consumeBody(String key, int in, int out, long start,
            LongSupplier clock) {
        b motion = loadMotion(key, in, out);
        long fadePreviousAt = clock.getAsLong();
        ClassicMotionStart.enqueue(body, motion, start, fadePreviousAt);
        return new ClassicSurface.Model.BodyEnqueue(motion.aLU(), fadePreviousAt);
    }

    @Override public ClassicSurface.Model.DrawSample consumeOrder(ClassicSession.Order order, String mouth,
            LongSupplier clock) {
        // L3 consumes the selected order on draw. File reads before first sample do not age its curves.
        b mouthMotion = mouth == null ? null : loadMotion(mouth, 0, 0);
        b bodyMotion = order.body == null ? null : loadMotion(order.body, order.fadeIn, order.fadeOut);
        long at = clock.getAsLong();
        if (order.voice != null) lip.aLZ();
        if (mouthMotion != null) ClassicMotionStart.enqueue(lip, mouthMotion, at, at);
        if (bodyMotion != null) ClassicMotionStart.enqueue(body, bodyMotion, at, at);
        return new ClassicSurface.Model.DrawSample(at, bodyMotion == null ? 0 : bodyMotion.aLU(),
                mouthMotion == null ? 0 : mouthMotion.aLU());
    }

    @Override public void fadingBody(String key, int in, int out, long start, long interrupted) {
        fadingBody(key, in, out, start, start, interrupted);
    }

    @Override public void fadingBody(String key, int in, int out, long start, long fadePreviousAt, long interrupted) {
        // An already-running restoration tail belongs to the native blend queue,
        // not to the one next body command for this frame.
        queue(body, key, in, out, start, fadePreviousAt);
        fadeAt(body, interrupted);
    }

    // L3 d.a first shortens existing deadlines, even with no successor to enqueue.
    // Preserve the exact interruption time without decoding an expired intermediate body.
    static void fadeAt(d channel, long interrupted) {
        bvl.di(interrupted);
        try {
            channel.a(null, false);
        } finally {
            bvl.aMr();
        }
    }

    @Override public void lip(String key, long start) { orderedLip(key, start); }

    @Override public int orderedLip(String key, long start) {
        lip.aLZ();
        return key == null ? 0 : queue(lip, key, 0, 0, start);
    }

    private int queue(d channel, String key, int fadeIn, int fadeOut, long start) {
        return queue(channel, key, fadeIn, fadeOut, start, start);
    }

    private int queue(d channel, String key, int fadeIn, int fadeOut, long start, long fadePreviousAt) {
        b motion = loadMotion(key, fadeIn, fadeOut);
        ClassicMotionStart.enqueue(channel, motion, start, fadePreviousAt);
        return motion.aLU();
    }

    private b loadMotion(String key, int fadeIn, int fadeOut) {
        try (InputStream input = pack.open(key)) {
            b motion = b.H(input);
            motion.rh(fadeIn);
            motion.ri(fadeOut);
            return motion;
        } catch (IOException invalid) {
            throw new IllegalArgumentException("Unavailable motion", invalid);
        }
    }

    // Live2dManager's single next-order slot is consumed on the next draw.
    // Do not arm a fade for a body command which another body superseded.
    private static final class BodyChannel extends d {
        private b pending;
        private long start;
        private BooleanSupplier consume;

        void stage(b motion, long elapsed, BooleanSupplier take) {
            pending = motion;
            start = elapsed;
            consume = take;
        }

        @Override public boolean b(jp.live2d.ALive2DModel model) {
            b incoming = pending;
            BooleanSupplier take = consume;
            pending = null;
            consume = null;
            // Linearize consumption here, not at handler dispatch or after swap.
            if (incoming != null && take.getAsBoolean()) {
                // The caller owns the frame override. Enqueue anchors the entry at
                // the order epoch; restore the current draw's elapsed clock before
                // the body, lip and any older fading bodies sample their curves.
                long frame = bvl.aMp();
                try {
                    ClassicMotionStart.enqueue(this, incoming, start);
                } finally {
                    bvl.di(frame);
                }
            }
            return super.b(model);
        }

        @Override public void aLZ() {
            pending = null;
            consume = null;
            super.aLZ();
        }
    }

    @Override public void position(ClassicGaze.View current) {
        currentView = current;
        gaze.position(current);
    }

    @Override public void look(boolean tracking, float px, float py, int width, int height) {
        if (tracking) gaze.point(px, py, width, height);
        else gaze.center();
    }

    @Override public void rememberGaze(ClassicGaze.Drawn shown) { gaze.remember(shown); }
    @Override public void restoreGaze(ClassicGaze.Drawn shown) { gaze.restore(shown); }

    private static final class HairFrame implements ClassicSurface.Model.HairState {
        private final ClassicHairState[] strands;
        private long epoch;

        HairFrame(int count) {
            strands = new ClassicHairState[count];
            for (int i = 0; i < count; i++) strands[i] = new ClassicHairState();
        }
    }

    @Override public ClassicSurface.Model.HairState sampleHair(ClassicSurface.Model.HairState reusable) {
        if (hair.isEmpty()) return null;
        HairFrame frame = reusable instanceof HairFrame ? (HairFrame) reusable : null;
        if (frame == null || frame.strands.length != hair.size()) frame = new HairFrame(hair.size());
        frame.epoch = physicsStarted;
        for (int i = 0; i < hair.size(); i++) frame.strands[i].capture(hair.get(i));
        return frame;
    }

    @Override public void restoreHair(ClassicSurface.Model.HairState shown) {
        if (!(shown instanceof HairFrame)) return;
        HairFrame frame = (HairFrame) shown;
        if (frame.strands.length != hair.size()) return;
        physicsStarted = frame.epoch;
        for (int i = 0; i < hair.size(); i++) frame.strands[i].restore(hair.get(i));
    }

    private static final class SettledFrame implements ClassicSurface.Model.SettledMotion {
        final Object source;
        ClassicSavedParameters values;
        boolean complete;

        SettledFrame(Object source) { this.source = source; }

        @Override public boolean fullySettled() { return complete; }
    }

    @Override public ClassicSurface.Model.SettledMotion sampleSettledMotion(
            ClassicSurface.Model.SettledMotion shown, ClassicSurface.Model.SettledMotion reusable) {
        if (authoredParameters == 0) return null;
        SettledFrame previous = shown instanceof SettledFrame ? (SettledFrame) shown : null;
        SettledFrame frame = reusable instanceof SettledFrame ? (SettledFrame) reusable : null;
        Object identity = visual.paintIdentity;
        if (frame == null || frame == previous || frame.source != identity) frame = new SettledFrame(identity);
        frame.complete = body.aLY().isEmpty() && lip.aLY().isEmpty();
        if (frame.complete) {
            frame.values = ClassicSavedParameters.capture(model, authoredParameters, frame.values);
        } else {
            // Do not seed a running curve with its own already sampled blend.
            // Only values unchanged since the last fully settled shown buffer
            // can coexist with the existing native track/fade restoration.
            frame.values = ClassicSavedParameters.retainUnchanged(model, authoredParameters,
                    previous != null && previous.source == identity ? previous.values : null, frame.values);
        }
        return frame.values == null ? null : frame;
    }

    @Override public void restoreSettledMotion(ClassicSurface.Model.SettledMotion shown) {
        if (!(shown instanceof SettledFrame)) return;
        SettledFrame frame = (SettledFrame) shown;
        if (frame.source == visual.paintIdentity) frame.values.restore(model, authoredParameters);
    }

    @Override public ClassicPose.Drawn samplePose(ClassicPose.Drawn scratch) {
        if (pose == null) return null;
        // The model and hit vertices have been drawn; the caller will commit or
        // discard these values with the swap. Read the actual base that the next
        // Cubism draw would load, not pose-init writes or post-save effects.
        // aLe never resets the part opacity.
        model.aLe();
        return pose.capture(scratch);
    }

    @Override public void restorePose(ClassicPose.Drawn shown) {
        if (pose == null || !pose.matches(shown)) return;
        model.aLe();
        pose.restore(shown);
        model.aLf();
    }

    @Override public ClassicFrame draw(int width, int height) {
        return drawAt(width, height, SystemClock.elapsedRealtime());
    }

    @Override public ClassicFrame drawAt(int width, int height, long sample) {
        // L3 Live2dModel never sets the inherited pose epoch. Keep its free-running
        // clock separate from both per-load hair physics and the elapsed media override.
        long poseMillis = bvl.aMt();
        bvl.di(sample);
        try {
            model.aLe();
            body.b(model);
            lip.b(model);
            model.aLf();
            gaze.update(poseMillis);
            float lookX = gaze.x(), lookY = gaze.y();
            model.d("PARAM_ANGLE_X", 30 * lookX, 1);
            model.d("PARAM_ANGLE_Y", 30 * lookY, 1);
            model.d("PARAM_ANGLE_Z", lookX * lookY * -30, 1);
            model.d("PARAM_BODY_ANGLE_X", 10 * lookX, 1);
            model.d("PARAM_EYE_BALL_X", lookX, 1);
            model.d("PARAM_EYE_BALL_Y", lookY, 1);
            double phase = poseMillis / 1000.0 * 2 * Math.PI;
            model.d("PARAM_ANGLE_X", (float) (15 * Math.sin(phase / 6.5345)), .5f);
            model.d("PARAM_ANGLE_Y", (float) (8 * Math.sin(phase / 3.5345)), .5f);
            model.d("PARAM_ANGLE_Z", (float) (10 * Math.sin(phase / 5.5345)), .5f);
            model.d("PARAM_BODY_ANGLE_X", (float) (4 * Math.sin(phase / 15.5345)), .5f);
            model.c("PARAM_BREATH", (float) (.5 + .5 * Math.sin(phase / 3.2345)), 1);
            // L3 adds gravity to the existing motion, gaze and idle pose before hair physics.
            if (roll != 0f) model.d("PARAM_ANGLE_Z", roll, .5f);
            for (PhysicsHair strand : hair) strand.a(model, poseMillis - physicsStarted);
            if (pose != null) pose.apply(bvl.aMs());
            model.update();
            if (Live2D.getError() != 0) throw new IllegalStateException("Model update failed");
        } finally {
            bvl.aMr();
        }
        float[] matrix = transform.clone();
        ClassicPosition.apply(matrix, baseView, currentView);
        for (int j = 0; j < 16; j += 4) {
            matrix[j + 1] *= (float) width / height;
            matrix[j + 2] *= 2;
        }
        gl.glViewport(0, 0, width, height);
        gl.glClearColor(0, 0, 0, 0);
        gl.glClear(GL10.GL_COLOR_BUFFER_BIT);
        gl.glMatrixMode(GL10.GL_PROJECTION);
        gl.glLoadIdentity();
        gl.glMatrixMode(GL10.GL_MODELVIEW);
        gl.glLoadMatrixf(matrix, 0);
        gl.glDisable(GL10.GL_DEPTH_TEST);
        gl.glEnable(GL10.GL_BLEND);
        gl.glBlendFunc(GL10.GL_ONE, GL10.GL_ONE_MINUS_SRC_ALPHA);
        model.aLi();
        if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IllegalStateException("Model draw failed");
        List<ClassicHitAreas.Region> regions = new ArrayList<>();
        for (Hit hit : hits) {
            regions.add(ClassicHitAreas.Region.fromVertices(hit.gesture, hit.action,
                    model.getCanvasWidth(), model.getCanvasHeight(), model.qT(hit.part)));
        }
        return new ClassicFrame(new ClassicHitAreas(regions), matrix, width, height);
    }

    @Override public void release() {
        idle();
        if (model != null) model.aLh();
        pose = null;
        model = null;
        gl = null;
    }

    private static final class Hit {
        final int part, gesture;
        final String action;
        Hit(int part, int gesture, String action) {
            this.part = part;
            this.gesture = gesture;
            this.action = action;
        }
    }
}
