package org.mimikko.launcher.companion;

import def.btw;
import def.bur;
import jp.live2d.ClassicSavedParameters;
import jp.live2d.Live2D;

import javax.imageio.ImageIO;
import javax.microedition.khronos.opengles.GL10;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.lang.reflect.Proxy;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;

/** JVM verification for the generated fixture and real staged Cubism data, not an Android run. */
public final class VisualSyntheticFixtureHost {
    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    public static void main(String[] args) throws Exception {
        Path root = Files.createTempDirectory("visual-fixture-host-");
        try {
            VisualSyntheticFixture.write(root);
            List<String> manifest = Files.readAllLines(root.resolve("classic-visual-manifest.txt"));
            check(manifest.get(0).equals("classic-visual-v1")
                    && manifest.get(1).equals("release=synthetic-part-pose-v1"), "fixture identity");
            Map<String, ClassicVerifiedFiles.Pin> pins = new LinkedHashMap<>();
            for (String row : manifest.subList(6, manifest.size())) {
                String[] pin = row.split(" ");
                pins.put(pin[0], new ClassicVerifiedFiles.Pin(Integer.parseInt(pin[1]), pin[2]));
            }
            check(pins.size() == 7, "seven independent fixture pins");
            ClassicVerifiedFiles files = ClassicVerifiedFiles.read(root, manifest.get(1).substring(8), pins);
            String skin = "skins/sample/";
            atlas(files, skin + "test/textures/blue.png", VisualSyntheticFixture.BLUE);
            atlas(files, skin + "test/textures/orange.png", 0xffff8830);
            try (var pose = files.open(skin + "sample.pose.json")) {
                check(new String(pose.readAllBytes(), StandardCharsets.UTF_8)
                        .equals("{\"parts_visible\":[{\"group\":[{\"id\":\"P\"},{\"id\":\"Q\"}]}]}"),
                        "unexpected source-generated pose");
            }
            Live2D.init();
            try (var bytes = files.open(skin + "sample.moc")) {
                model(btw.F(bytes), manifest.get(4).substring("placement=".length()));
            }
            nativePoseCopy();
            nativeSavedParameterCopy();
            pixelControls();
        } finally {
            try (Stream<Path> paths = Files.walk(root)) {
                for (Path path : (Iterable<Path>) paths.sorted(Comparator.reverseOrder())::iterator) {
                    Files.delete(path);
                }
            }
        }
        System.out.println("PASS: verified source fixture, two real Cubism slots, declared pose and pixel controls");
    }

    private static void atlas(ClassicVerifiedFiles files, String key, int color) throws IOException {
        try (var stream = files.open(key)) {
            BufferedImage image = ImageIO.read(stream);
            check(image != null && image.getWidth() == 8 && image.getHeight() == 4, "rectangular atlas size");
            for (int y = 0; y < 4; y++) for (int x = 0; x < 8; x++) {
                check(image.getRGB(x, y) == color, "authored atlas RGBA");
            }
        }
    }

    private static void model(btw model, String placement) {
        check(model.getCanvasWidth() == 64 && model.getCanvasHeight() == 64, "canvas");
        List<Integer> draws = new ArrayList<>();
        int[] texture = {0};
        GL10 gl = (GL10) Proxy.newProxyInstance(VisualSyntheticFixtureHost.class.getClassLoader(),
                new Class<?>[]{GL10.class}, (self, method, args) -> {
                    if (method.getName().equals("glBindTexture")) texture[0] = (int) args[1];
                    if (method.getName().equals("glDrawElements")) draws.add(texture[0]);
                    return null;
                });
        model.d(gl);
        model.co(0, 40);
        model.co(1, 41);
        model.update();
        model.aLi();
        check(draws.size() == 2 && draws.containsAll(List.of(40, 41)),
                "both synthetic atlas slots must draw without the declared pose: " + draws);
        String[] coefficients = placement.split(",");
        float[] matrix = new float[16];
        for (int i = 0; i < matrix.length; i++) matrix[i] = Float.parseFloat(coefficients[i]);
        inside(model.qT(model.mK("T")), matrix, VisualSyntheticFixture.VISIBLE_X,
                VisualSyntheticFixture.VISIBLE_Y);
        inside(model.qT(model.mK("U")), matrix, VisualSyntheticFixture.HIDDEN_X,
                VisualSyntheticFixture.HIDDEN_Y);
        draws.clear();
        ClassicPose.Definition definition = ClassicPose.Definition.parse(Map.of("parts_visible",
                List.of(Map.of("group", List.of(Map.of("id", "P"), Map.of("id", "Q"))))));
        bindPose(definition, model).apply(1000);
        model.update();
        model.aLi();
        check(draws.equals(List.of(40)) && model.mJ("P") == 1 && model.mJ("Q") == 0,
                "declared pose must hide the second synthetic triangle: " + draws);
        model.aLh();
    }

    private static void nativePoseCopy() throws IOException {
        byte[] moc = VisualSyntheticFixture.model();
        btw live = btw.F(new ByteArrayInputStream(moc));
        btw rebuilt = btw.F(new ByteArrayInputStream(moc));
        var rows = Map.of("parts_visible",
                List.of(Map.of("group", List.of(Map.of("id", "P"), Map.of("id", "Q")))));
        ClassicPose.Definition definition = ClassicPose.Definition.parse(rows);
        ClassicPose pose = bindPose(definition, live);
        live.aLf();
        pose.apply(1000);
        live.aLe();
        live.d("VISIBLE:P", 0f);
        live.d("VISIBLE:Q", 1f);
        live.aLf();
        pose.apply(1100);
        check(Math.abs(live.mJ("Q") - .2f) < .00001f, "real Cubism pose did not crossfade");
        live.aLe();
        ClassicPose.Drawn shown = pose.capture(null);

        ClassicPose replacement = bindPose(definition, rebuilt);
        ClassicPose foreign = bindPose(ClassicPose.Definition.parse(rows), rebuilt);
        check(!foreign.matches(shown), "a separately resolved definition matched previous paint");
        replacement.restore(shown);
        rebuilt.aLf();
        for (long now : new long[]{1100, 1150, 1175, 1400, 1600}) {
            live.aLe();
            pose.apply(now);
            rebuilt.aLe();
            replacement.apply(now);
            check(live.mJ("P") == rebuilt.mJ("P") && live.mJ("Q") == rebuilt.mJ("Q"),
                    "real Cubism part alpha changed at the new viewport");
        }
        check(rebuilt.mJ("P") == 0f && rebuilt.mJ("Q") == 1f, "real Cubism pose did not settle");
        live.aLh();
        rebuilt.aLh();
        System.out.println("PASS: exact real Cubism model replacement preserved saved visibility and part alpha");
    }

    private static void nativeSavedParameterCopy() throws IOException {
        byte[] moc = VisualSyntheticFixture.model();
        btw live = btw.F(new ByteArrayInputStream(moc));
        btw rebuilt = btw.F(new ByteArrayInputStream(moc));
        String authored = "HOST_AUTHORED";
        String independent = "HOST_INDEPENDENT";
        String alias = "HOST_LATE_ALIAS";
        // Both contexts get the same explicit parameter at the synthetic load boundary.
        live.aLj().a(bur.mO(authored), 0f, -1f, 1f);
        rebuilt.aLj().a(bur.mO(authored), 0f, -1f, 1f);
        live.aLj().a(bur.mO(independent), 0f, -1f, 1f);
        rebuilt.aLj().a(bur.mO(independent), 0f, -1f, 1f);
        int count = ClassicSavedParameters.authoredCount(live);
        check(count > 0 && count == ClassicSavedParameters.authoredCount(rebuilt), "authored count");

        live.d(authored, .8f);
        live.d(independent, .6f);
        live.d(alias, .75f);
        live.aLf();
        live.d(authored, -.3f); // A post-save draw-only effect must not be copied.
        ClassicSavedParameters snapshot = ClassicSavedParameters.capture(live, count, null);
        check(snapshot != null, "real Cubism saved buffer was not captured");
        rebuilt.d(alias, .2f);
        rebuilt.aLf();
        snapshot.restore(rebuilt, count + 1);
        rebuilt.aLe();
        check(rebuilt.mG(authored) == 0f, "foreign parameter count applied old values");
        snapshot.restore(rebuilt, count);
        rebuilt.aLe();
        check(rebuilt.mG(authored) == .8f && rebuilt.mG(alias) == .2f,
                "saved authored motion copied post-save effects or a late alias");

        live.d(authored, .15f);
        live.aLf();
        live.d(independent, -.3f); // Post-save effect cannot invalidate a stable authored value.
        check(ClassicSavedParameters.retainUnchanged(live, count + 1, snapshot, null) == null,
                "foreign parameter count qualified an inherited basis");
        check(ClassicSavedParameters.retainUnchanged(live, count, null, null) == null,
                "an active frame created a basis without a settled snapshot");
        ClassicSavedParameters partial = ClassicSavedParameters.retainUnchanged(live, count, snapshot, snapshot);
        check(partial != null && partial != snapshot, "attempted reuse mutated the shown basis");
        rebuilt.d(authored, -.2f);
        rebuilt.d(independent, -.1f);
        rebuilt.aLf();
        partial.restore(rebuilt, count);
        rebuilt.aLe();
        check(rebuilt.mG(authored) == -.2f && rebuilt.mG(independent) == .6f && rebuilt.mG(alias) == .2f,
                "partial basis restored a changed parameter, post-save effect or late alias");
        snapshot.restore(rebuilt, count);
        rebuilt.aLe();
        check(rebuilt.mG(authored) == .8f && rebuilt.mG(independent) == .6f,
                "partial capture mutated the already shown settled basis");
        live.aLe();
        live.d(authored, .8f);
        live.aLf();
        ClassicSavedParameters second = ClassicSavedParameters.retainUnchanged(live, count, partial, null);
        check(second != null, "independent parameter was lost on a later active frame");
        rebuilt.d(authored, -.4f);
        rebuilt.aLf();
        second.restore(rebuilt, count);
        rebuilt.aLe();
        check(rebuilt.mG(authored) == -.4f && rebuilt.mG(independent) == .6f,
                "changed then matching active parameter resurrected its old settled value");
        live.d(authored, .15f);
        live.aLf();
        check(ClassicSavedParameters.capture(live, count, snapshot) == snapshot, "buffer did not reuse storage");
        snapshot.restore(rebuilt, count);
        rebuilt.aLe();
        check(rebuilt.mG(authored) == .15f, "older authored paint survived a newer capture");
        check(ClassicSavedParameters.capture(live, 4097, null) == null, "unsupported capture width");
        live.aLh();
        rebuilt.aLh();
        System.out.println("PASS: real Cubism full and unchanged partial saved authored parameters exclude post-save effects and late aliases");
    }

    private static ClassicPose bindPose(ClassicPose.Definition definition, btw model) {
        return new ClassicPose(definition, new ClassicPose.Model() {
            @Override public int parameterIndex(String id) { return model.mH(id); }
            @Override public int partIndex(String id) { return model.mI(id); }
            @Override public float parameter(int index) { return model.qQ(index); }
            @Override public void parameter(int index, float value) { model.o(index, value); }
            @Override public float opacity(int index) { return model.qR(index); }
            @Override public void opacity(int index, float value) { model.r(index, value); }
        });
    }

    private static void inside(float[] triangle, float[] transform, int x, int y) {
        check(triangle != null && triangle.length == 6, "expected exact synthetic triangle");
        int width = VisualSyntheticFixture.WIDTH, height = VisualSyntheticFixture.HEIGHT;
        float[] screen = new float[6];
        for (int i = 0; i < 6; i += 2) {
            screen[i] = (1 + transform[0] * triangle[i] + transform[12]) * width / 2;
            float yClip = (transform[5] * triangle[i + 1] + transform[13]) * width / height;
            screen[i + 1] = (1 - yClip) * height / 2;
        }
        float first = (x - screen[0]) / (screen[2] - screen[0]);
        float second = (y - screen[1]) / (screen[5] - screen[1]);
        check(first > .15f && second > .15f && first + second < .8f, "sample misses authored interior");
    }

    private static void pixelControls() throws IOException {
        int width = VisualSyntheticFixture.WIDTH, height = VisualSyntheticFixture.HEIGHT;
        VisualSyntheticFixture.requireVisible(width, height,
                (x, y) -> x == VisualSyntheticFixture.VISIBLE_X ? VisualSyntheticFixture.BLUE : 0);
        for (int bad = 0; bad < 3; bad++) {
            int test = bad;
            try {
                VisualSyntheticFixture.requireVisible(width, height, (x, y) -> {
                    if (x == VisualSyntheticFixture.VISIBLE_X) return test == 0 ? 0xffff8830
                            : VisualSyntheticFixture.BLUE;
                    if (test == 1 && x == VisualSyntheticFixture.HIDDEN_X) return 0x01000000;
                    if (test == 2 && x == 20) return 0x01000000;
                    return 0;
                });
                throw new AssertionError("wrong atlas, hidden alpha or background alpha passed");
            } catch (IOException expected) { }
        }
    }
}
