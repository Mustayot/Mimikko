package org.mimikko.launcher.companion;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.opengl.GLUtils;
import android.os.SystemClock;

import def.btw;
import def.buy;
import def.bvl;
import jp.live2d.Live2D;
import jp.live2d.motion.b;
import jp.live2d.motion.d;
import jp.live2d.physics.PhysicsHair;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.InputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;

/**
 * Local L3 adapter only. The owner supplies an already-qualified export and its
 * validated view/model transforms; no catalog lookup or directory scanning here.
 */
final class ClassicGles implements ClassicSurface.Model {
    private final d body = new d();
    private final d lip = new d();
    private final List<PhysicsHair> hair = new ArrayList<>();
    private final float[] transform;
    private final ClassicGaze gaze;
    private final String witnessedTap;
    private final List<Hit> hits = new ArrayList<>();
    private GL10 gl;
    private btw model;
    private ClassicPack pack;
    private ClassicVisualPack visual;
    private long opened;
    private long atlasPixels;
    private boolean clearProbeAtlases;
    private boolean physicsProbeUsed;

    private ClassicGles(float[] matrix, String witnessedTap, ClassicGaze.View view) {
        transform = matrix.clone();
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
        return new ClassicReadiness.Prepared() {
            @Override public ClassicAppearance appearance() { return pack.variant.appearance; }
            @Override public ClassicVoiceProfile voiceProfile() { return pack.profile; }
            @Override public boolean l3Activities() { return l3Activities; }

            @Override public ClassicHomePlayback.PreparedSurface create(Context context,
                    Consumer<BooleanSupplier> failed) {
                return new ClassicSurface(context, pack, () -> new ClassicGles(matrix, witnessedTap, view), failed);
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
            JSONArray physics = metadata(variant.physics).getJSONArray("physics_hair");
            if (physics.length() > 128) throw new IllegalArgumentException("Unsupported physics count");
            for (int i = 0; i < physics.length(); i++) addHair(physics.getJSONObject(i));
            opened = SystemClock.elapsedRealtime();
            model.aLf();
        } catch (IOException | JSONException invalid) {
            throw new IllegalArgumentException("Incomplete classic variant", invalid);
        }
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
                        GLUtils.texImage2D(texture, 0, blank, 0);
                    } finally {
                        blank.recycle();
                    }
                } else {
                    GLUtils.texImage2D(texture, 0, image, 0);
                }
                if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IOException("Atlas upload failed");
            } finally {
                image.recycle();
            }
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
        queue(body, key, fadeIn, fadeOut, start);
    }

    @Override public void lip(String key, long start) {
        lip.aLZ();
        if (key != null) queue(lip, key, 0, 0, start);
    }

    private void queue(d channel, String key, int fadeIn, int fadeOut, long start) {
        try (InputStream input = pack.open(key)) {
            b motion = b.H(input);
            motion.rh(fadeIn);
            motion.ri(fadeOut);
            bvl.di(start);
            channel.a(motion, false);
            // Prime both queues with the original monotonic start, not decode completion.
            channel.b(model);
        } catch (IOException invalid) {
            throw new IllegalArgumentException("Unavailable motion", invalid);
        } finally {
            bvl.aMr();
        }
    }

    @Override public void look(boolean tracking, float px, float py, int width, int height) {
        if (tracking) gaze.point(px, py, width, height);
        else gaze.center();
    }

    @Override public ClassicFrame draw(int width, int height) {
        long now = SystemClock.elapsedRealtime();
        bvl.di(now);
        try {
            model.aLe();
            body.b(model);
            lip.b(model);
            model.aLf();
            gaze.update(now);
            float lookX = gaze.x(), lookY = gaze.y();
            model.d("PARAM_ANGLE_X", 30 * lookX, 1);
            model.d("PARAM_ANGLE_Y", 30 * lookY, 1);
            model.d("PARAM_ANGLE_Z", -30 * lookX * lookY, 1);
            model.d("PARAM_BODY_ANGLE_X", 10 * lookX, 1);
            model.d("PARAM_EYE_BALL_X", lookX, 1);
            model.d("PARAM_EYE_BALL_Y", lookY, 1);
            double phase = (now - opened) * (2 * Math.PI / 1000);
            model.d("PARAM_ANGLE_X", (float) (15 * Math.sin(phase / 6.5345)), .5f);
            model.d("PARAM_ANGLE_Y", (float) (8 * Math.sin(phase / 3.5345)), .5f);
            model.d("PARAM_ANGLE_Z", (float) (10 * Math.sin(phase / 5.5345)), .5f);
            model.d("PARAM_BODY_ANGLE_X", (float) (4 * Math.sin(phase / 15.5345)), .5f);
            model.c("PARAM_BREATH", (float) (.5 + .5 * Math.sin(phase / 3.2345)), 1);
            for (PhysicsHair strand : hair) strand.a(model, now - opened);
            model.update();
            if (Live2D.getError() != 0) throw new IllegalStateException("Model update failed");
        } finally {
            bvl.aMr();
        }
        return drawUpdatedModel(width, height);
    }

    /** Private visual owner only. A new verified model is required for every phase. */
    void drawPhysicsProbe(int width, int height, boolean simulate) throws IOException {
        if (pack != null || visual == null || model == null || physicsProbeUsed) {
            throw new IOException("Physics probe requires a fresh visual-only model");
        }
        physicsProbeUsed = true;
        Set<String> targets = physicsProbeTargets();
        Map<String, Float> baseline = new HashMap<>();
        model.aLe();
        for (String target : targets) baseline.put(target, finiteParameter(target));
        VisualPhysicsPulse.run((elapsed, headX, headZ, bodyX) -> {
            bvl.di(elapsed);
            try {
                model.aLe();
                model.d("PARAM_ANGLE_X", headX);
                model.d("PARAM_ANGLE_Z", headZ);
                model.d("PARAM_BODY_ANGLE_X", bodyX);
                if (simulate) for (PhysicsHair strand : hair) strand.a(model, elapsed);
                model.update();
                if (Live2D.getError() != 0) throw new IOException("Physics model update failed");
                for (String target : targets) finiteParameter(target);
            } finally {
                bvl.aMr();
            }
        });
        boolean displaced = false;
        for (String target : targets) {
            if (Math.abs(finiteParameter(target) - baseline.get(target)) > .001f) displaced = true;
        }
        if (displaced != simulate) throw new IOException("Unexpected post-pulse physics response");
        drawUpdatedModel(width, height);
    }

    private float finiteParameter(String id) throws IOException {
        float value = model.mG(id);
        if (!Float.isFinite(value)) throw new IOException("Non-finite physics channel");
        return value;
    }

    private Set<String> physicsProbeTargets() throws IOException {
        String key = visual.geometry.physics;
        // A fallback geometry profile is not the sidecar declared by the selected original.
        if (!key.startsWith("skins/") || hair.isEmpty()) throw new IOException("No explicit authored physics");
        Set<String> parameters = new HashSet<>();
        for (Object item : model.aLd().getParamDefSet().getParamDefFloatList()) {
            parameters.add(((buy) item).getParamID().toString());
        }
        if (!parameters.contains("PARAM_ANGLE_X") || !parameters.contains("PARAM_ANGLE_Z")
                || !parameters.contains("PARAM_BODY_ANGLE_X")) {
            throw new IOException("Physics stimulus is not bound to the original model");
        }
        Set<String> targets = new HashSet<>();
        try {
            JSONArray rows = metadata(key).getJSONArray("physics_hair");
            for (int i = 0; i < rows.length(); i++) {
                JSONObject row = rows.getJSONObject(i);
                JSONObject setup = row.getJSONObject("setup");
                if (value(setup, "length") <= 0 || value(setup, "mass") <= 0) {
                    throw new IOException("Invalid authored strand");
                }
                for (String field : new String[] {"src", "targets"}) {
                    JSONArray bindings = row.getJSONArray(field);
                    if (bindings.length() < 1 || bindings.length() > 128) {
                        throw new IOException("Unbounded authored physics binding");
                    }
                    for (int j = 0; j < bindings.length(); j++) {
                        String id = bindings.getJSONObject(j).getString("id");
                        if (!parameters.contains(id)) throw new IOException("Unbound authored physics channel");
                        if ("targets".equals(field)) targets.add(id);
                    }
                }
            }
        } catch (JSONException failure) {
            throw new IOException("Invalid authored physics metadata", failure);
        }
        return targets;
    }

    private ClassicFrame drawUpdatedModel(int width, int height) {
        float[] matrix = transform.clone();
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
