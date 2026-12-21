import def.btw;
import def.bvl;
import jp.live2d.Live2D;
import jp.live2d.motion.b;
import jp.live2d.motion.d;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.lang.reflect.Proxy;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import javax.microedition.khronos.opengles.GL10;

/** Engineering-only model written in memory; no archive, APK, display or native GL required. */
public final class RuntimeSmoke {
    private static void check(boolean valid, String message) {
        if (!valid) throw new AssertionError(message);
    }

    private static byte[] triangle() throws Exception {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        try (DataOutputStream out = new DataOutputStream(bytes)) {
            out.writeBytes("moc");
            out.writeByte(8);
            out.writeByte(0x81); out.writeByte(8); // model
            out.writeByte(0); // no predefined parameters
            out.writeByte(15); out.writeByte(1); // one part
            out.writeByte(0x81); out.writeByte(5);
            out.writeByte(0x40); // unlocked, visible
            out.writeByte(0x81); out.writeByte(6); out.writeByte(1); out.writeBytes("P");
            out.writeByte(15); out.writeByte(0); // no deformers
            out.writeByte(15); out.writeByte(1); out.writeByte(70); // one mesh
            out.writeByte(50); out.writeByte(1); out.writeBytes("T");
            out.writeByte(0); // no parent
            out.writeByte(66); out.writeByte(15); out.writeByte(1); // one animated pivot
            out.writeByte(67); out.writeByte(60); out.writeByte(1); out.writeBytes("X");
            out.writeInt(2);
            out.writeByte(27); out.writeByte(2); out.writeFloat(0); out.writeFloat(1);
            out.writeInt(0);
            out.writeByte(2); out.writeInt(0); out.writeInt(0);
            out.writeByte(2); out.writeFloat(1); out.writeFloat(1);
            out.writeInt(0); out.writeInt(3); out.writeInt(1); // slot, vertices, triangles
            out.writeByte(16); out.writeByte(3);
            out.writeInt(0); out.writeInt(1); out.writeInt(2);
            out.writeByte(15); out.writeByte(2);
            for (float scale : new float[] {64, 32, 1}) {
                out.writeByte(27); out.writeByte(6);
                for (float n : new float[] {0, 0, scale, 0, 0, scale}) out.writeFloat(n);
            }
            out.writeInt(0); // options
            out.writeInt(64); out.writeInt(64);
            out.writeInt(0x88888888);
        }
        return bytes.toByteArray();
    }

    private static void emit(String name, Object[] values) {
        StringBuilder call = new StringBuilder("GL ").append(name);
        for (Object item : values) {
            if (item instanceof FloatBuffer) {
                FloatBuffer data = (FloatBuffer) item;
                for (int i = 0; i < 6; i++) call.append(' ').append(data.get(i));
            } else if (item instanceof ShortBuffer) {
                ShortBuffer indices = (ShortBuffer) item;
                for (int i = 0; i < 3; i++) call.append(' ').append(indices.get(i));
            } else if (item instanceof int[]) {
                call.append(' ').append(((int[]) item)[0]);
            } else {
                call.append(' ').append(item);
            }
        }
        System.out.println(call);
    }

    public static void main(String[] args) throws Exception {
        Live2D.init();
        check("2.0.06".equals(Live2D.aLo()), "version");
        byte[] bytes = triangle();
        try {
            btw.ag(Arrays.copyOf(bytes, bytes.length - 1));
            throw new AssertionError("accepted truncated model");
        } catch (def.bum expected) { /* invalid */ }
        btw model = btw.ag(bytes);
        check(model.getCanvasWidth() == 64 && model.getCanvasHeight() == 64, "canvas");
        List<String> trace = new ArrayList<>();
        GL10 gl = (GL10) Proxy.newProxyInstance(RuntimeSmoke.class.getClassLoader(),
                new Class<?>[] {GL10.class}, (receiver, method, values) -> {
                    trace.add(method.getName());
                    if (Arrays.asList(args).contains("--trace")) emit(method.getName(), values);
                    if (method.getName().equals("glDrawElements")) {
                        check(values[0].equals(GL10.GL_TRIANGLES) && values[1].equals(3), "draw");
                    }
                    return null;
                });
        model.d(gl);
        model.co(0, 71);
        float defaultX = model.mG("X");
        float defaultOpacity = model.mJ("P");
        model.aLf();
        model.d("X", 0.75f);
        model.g("P", 0.25f);
        check(model.mG("X") == 0.75f && model.mJ("P") == 0.25f, "declared initialization");
        model.aLe();
        model.update();
        check(model.mG("X") == defaultX && model.mJ("P") == 0.25f,
                "Cubism must restore saved parameters without resetting part opacity");
        model.g("P", defaultOpacity);
        b body = b.ah(("$fps=20\n$fadein=0\n$fadeout=0\nX=0.1,0.2,0.3\n"
                + "Y=0.9,0.8,0.7\n").getBytes(StandardCharsets.UTF_8));
        check(body.aLV() == 150, "duration");
        b lip = b.ah("$fps=20\nMOUTH=0,1,0\n".getBytes(StandardCharsets.UTF_8));
        lip.rh(0); lip.ri(0);
        d main = new d(), mouth = new d();
        bvl.di(1000);
        main.a(body, false);
        mouth.a(lip, false);
        for (int frame = 0; frame < 3; frame++) {
            bvl.di(1000 + frame * 50);
            check(main.b(model) && mouth.b(model), "active queues");
            check(Math.abs(model.mG("X") - 0.1f * (frame + 1)) < 0.001, "body X");
            check(Math.abs(model.mG("Y") - (0.9f - 0.1f * frame)) < 0.001, "body Y");
            check(model.mG("MOUTH") == (frame == 1 ? 1 : 0), "lip");
            model.update();
            check(Math.abs(model.qT(model.mK("T"))[2] - (64 - 3.2f * (frame + 1))) < .001f,
                    "motion did not deform geometry");
            model.aLi();
        }
        bvl.di(1160);
        main.b(model); mouth.b(model);
        check(main.isFinished() && mouth.isFinished(), "finished");
        model.aLh();
        check(java.util.Collections.frequency(trace, "glDrawElements") == 3, "triangle count");
        check(trace.contains("glBindTexture") && trace.contains("glDeleteTextures"), "texture");
        System.out.println("PASS: synthetic model, two queues, three GL10 proxy draws, release");
    }
}
