package org.mimikko.launcher.companion;

import def.btw;
import jp.live2d.Live2D;

import java.io.DataInputStream;
import java.lang.reflect.Proxy;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import java.util.ArrayList;
import java.util.List;
import javax.microedition.khronos.opengles.GL10;

/** Private pipe only. The model reuses direct buffers, so snapshot each draw immediately. */
public final class ClassicGeometryTrace {
    private FloatBuffer uv;
    private FloatBuffer xy;
    private final List<HitMesh> hitMeshes = new ArrayList<>();

    private static final class HitMesh {
        final String action;
        final float[] positions;
        final short[] indices;

        HitMesh(String action, float[] positions, short[] indices) {
            this.action = action;
            this.positions = positions;
            this.indices = indices;
        }

        boolean matches(FloatBuffer xy, ShortBuffer drawn, int count) {
            if (indices == null || positions == null || indices.length != count) return false;
            for (int i = 0; i < count; i++) {
                if (indices[i] != drawn.get(i)) return false;
                int offset = 2 * Short.toUnsignedInt(indices[i]);
                if (offset + 1 >= positions.length || xy.get(offset) != positions[offset]
                        || xy.get(offset + 1) != positions[offset + 1]) return false;
            }
            return true;
        }
    }

    private static void check(boolean ok) {
        if (!ok) throw new IllegalStateException("Unexpected model or GL10 state");
    }

    private void emit(String name, Object[] args) {
        StringBuilder line = new StringBuilder(name);
        switch (name) {
            case "glTexCoordPointer":
            case "glVertexPointer":
                check(args[0].equals(2) && args[1].equals(GL10.GL_FLOAT) && args[2].equals(0));
                if (name.equals("glVertexPointer")) xy = (FloatBuffer) args[3];
                else uv = (FloatBuffer) args[3];
                return;
            case "glDrawElements":
                int count = (int) args[1];
                check(args[0].equals(GL10.GL_TRIANGLES) && args[2].equals(GL10.GL_UNSIGNED_SHORT)
                        && count > 0 && count <= 196608 && count % 3 == 0);
                ShortBuffer indices = (ShortBuffer) args[3];
                int length = 0;
                line.append(' ').append(count);
                for (int i = 0; i < count; i++) {
                    int index = Short.toUnsignedInt(indices.get(i));
                    line.append(' ').append(index);
                    length = Math.max(length, (index + 1) * 2);
                }
                for (FloatBuffer buffer : new FloatBuffer[] {xy, uv}) {
                    check(buffer != null && buffer.position() == 0);
                    for (int i = 0; i < length; i++) {
                        float n = buffer.get(i);
                        check(Float.isFinite(n));
                        line.append(' ').append(n);
                    }
                }
                for (HitMesh hit : hitMeshes) {
                    if (hit.matches(xy, indices, count)) System.out.println("hitmesh " + hit.action);
                }
                xy = uv = null;
                break;
            case "glDeleteTextures":
                check(args[0].equals(1));
                line.append(' ').append(((int[]) args[1])[(int) args[2]]);
                break;
            default:
                for (Object arg : args) line.append(' ').append(arg);
        }
        System.out.println(line);
    }

    public static void main(String[] args) throws Exception {
        Live2D.init();
        check("2.0.06".equals(Live2D.aLo()));
        DataInputStream in = new DataInputStream(System.in);
        int length = in.readInt();
        check(length > 0 && length <= 16 * 1024 * 1024);
        byte[] bytes = new byte[length];
        in.readFully(bytes);
        btw model = btw.ag(bytes);
        ClassicGeometryTrace trace = new ClassicGeometryTrace();
        GL10 gl = (GL10) Proxy.newProxyInstance(GL10.class.getClassLoader(),
                new Class<?>[] {GL10.class}, (receiver, method, values) -> {
                    trace.emit(method.getName(), values);
                    return null;
                });
        model.d(gl);
        model.gs(true);
        int slots = in.readInt();
        check(slots > 0 && slots <= 16);
        for (int slot = 0; slot < slots; slot++) model.co(slot, slot + 1);
        float w = model.getCanvasWidth(), h = model.getCanvasHeight();
        check(w > 0 && w <= 4096 && h > 0 && h <= 4096);
        boolean pose = args.length == 1 && args[0].equals("pose");
        boolean inspect = args.length == 1 && args[0].equals("hitmeshes");
        boolean physics = args.length == 2 && (args[0].equals("physics-on")
                || args[0].equals("physics-off") || args[0].equals("physics-still"));
        check(args.length == 0 || pose || inspect || physics);
        if (pose) model.d("PARAM_ANGLE_X", 20);
        if (!physics) model.update();
        check(Live2D.getError() == 0);
        List<ClassicHitAreas.Region> regions = new ArrayList<>();
        List<Integer> parts = new ArrayList<>();
        List<Integer> gestures = new ArrayList<>();
        List<String> actions = new ArrayList<>();
        int hits = in.readInt();
        check(hits > 0 && hits <= 128);
        for (int i = 0; i < hits; i++) {
            int part = model.mK(in.readUTF());
            int gesture = in.readInt();
            String name = in.readUTF();
            check(part >= 0);
            parts.add(part);
            gestures.add(gesture);
            actions.add(name);
        }
        if (physics) ClassicPhysicsTimeline.sample(model, in, args[0], Integer.parseInt(args[1]));
        for (int i = 0; i < hits; i++) {
            int part = parts.get(i);
            String name = actions.get(i);
            float[] vertices = model.qT(part);
            ClassicHitAreas.Region region = ClassicHitAreas.Region.fromVertices(
                    gestures.get(i), name, w, h, vertices);
            check(region != null);
            regions.add(region);
            if (inspect) trace.hitMeshes.add(new HitMesh(name, vertices, model.qU(part)));
        }
        check(in.read() == -1);
        ClassicFrame frame = new ClassicFrame(new ClassicHitAreas(regions),
                new float[] {2 / w, 0, 0, 0, 0, -2 / h, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, 640, 900);
        // Test points on this diagnostic projection only, not an official Android placement.
        if (!pose && !physics) {
            check("tap_face".equals(frame.actionAt(ClassicHitAreas.TAP, 300.5f, 200.5f)));
            check(frame.actionAt(ClassicHitAreas.FLICK, 300.5f, 200.5f) == null);
            check(frame.actionAt(ClassicHitAreas.TAP, .5f, .5f) == null);
        }
        int face = 0, misses = 0;
        for (int y = 0; y < 900; y += 4) {
            for (int x = 0; x < 640; x += 4) {
                String action = frame.actionAt(ClassicHitAreas.TAP, x + .5f, y + .5f);
                if ("tap_face".equals(action)) face++;
                if (action == null) misses++;
            }
        }
        check(face > 0 && misses > 0);
        System.out.println("frame " + w + " " + h + " " + regions.size() + " " + hits
                + " " + face + " " + misses);
        model.aLi();
        model.aLh();
        check(Live2D.getError() == 0);
    }
}
