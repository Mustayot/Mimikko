package org.mimikko.launcher.companion;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Fixed app-private, read-only inputs. No scan, CLI overrides, generated pins or defaults. */
final class PlaybackSpec {
    static final String FILE = "classic-playback-spec.tsv";
    static final int LIMIT = 256 * 1024;
    final ClassicPlaybackTrial.Expected expected;
    final ClassicActionTiming timing;
    final LocalTime localTime;
    final int width, height;
    final float x, y;

    static PlaybackSpec read(Path files) throws IOException {
        Path path = files.resolve(FILE);
        if (!Files.isRegularFile(path, LinkOption.NOFOLLOW_LINKS)) throw invalid();
        try (InputStream in = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buffer = new byte[4096];
            for (int n; (n = in.read(buffer)) != -1;) {
                if (n > LIMIT - out.size()) throw invalid();
                out.write(buffer, 0, n);
            }
            String text = StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(out.toByteArray())).toString();
            return new PlaybackSpec(text);
        } catch (RuntimeException malformed) {
            throw invalid();
        }
    }

    private PlaybackSpec(String text) throws IOException {
        Rows rows = new Rows(text);
        rows.next("classic-playback-2.7.6-v1", 0);
        String release = rows.next("release", 1)[1];
        String[] a = rows.next("appearance", 3);
        ClassicAppearance look = new ClassicAppearance(a[1], a[2], a[3]);
        String[] p = rows.next("profile", 3);
        ClassicVoiceProfile profile = new ClassicVoiceProfile(p[1], number(p[2], 0, Integer.MAX_VALUE), p[3]);
        float[] placement = floats(rows.next("placement", 16));
        float[] view = floats(rows.next("gaze", 4));
        String[] bounds = rows.next("surface", 2);
        width = number(bounds[1], 1, 4096);
        height = number(bounds[2], 1, 4096);
        float[] point = floats(rows.next("face", 2));
        x = point[0];
        y = point[1];
        if (x < 0 || x >= width || y < 0 || y >= height) throw invalid();

        localTime = time(rows.next("local-time", 1)[1]);
        List<ClassicActionTiming.Band> bands = new ArrayList<>();
        while (rows.at("band") && bands.size() < 64) {
            String[] band = rows.next("band", 3);
            bands.add(new ClassicActionTiming.Band(time(band[1]), time(band[2]), ClassicAppearance.checkedId(band[3])));
        }
        timing = new ClassicActionTiming(bands);
        if (bands.isEmpty() || ClassicActionTiming.sleeping(localTime) || !timing.timeCode(localTime).isEmpty()) throw invalid();
        ClassicSession.Order idle = order(rows.next("idle", 7));
        ClassicSession.Order tap = order(rows.next("tap_face", 7));
        String digest = rows.next("expected-fingerprint", 1)[1];
        Map<String, ClassicVerifiedFiles.Pin> pins = new LinkedHashMap<>();
        while (rows.at("pin") && pins.size() < 800) {
            String[] row = rows.next("pin", 3);
            if (pins.put(row[1], new ClassicVerifiedFiles.Pin(number(row[2], 1, Integer.MAX_VALUE), row[3])) != null) throw invalid();
        }
        if (!rows.done()) throw invalid();
        expected = new ClassicPlaybackTrial.Expected(release, look, profile, pins, placement,
                new ClassicGaze.View(view[0], view[1], view[2], view[3]), idle, "tap_face", tap, digest);
    }

    private static ClassicSession.Order order(String[] v) throws IOException {
        // Effective normalized fades, not source zeros (Order rewrites zero).
        return new ClassicSession.Order(Integer.parseInt(v[1]), number(v[2], 1, 60_000),
                optional(v[3]), optional(v[4]), v[5], number(v[6], 1, Integer.MAX_VALUE),
                number(v[7], 1, Integer.MAX_VALUE));
    }

    private static String optional(String token) { return "-".equals(token) ? null : token; }
    private static LocalTime time(String value) throws IOException {
        if (!value.matches("[0-9]{2}:[0-9]{2}")) throw invalid();
        return LocalTime.parse(value);
    }
    private static int number(String text, int min, int max) throws IOException {
        int value = Integer.parseInt(text);
        if (value < min || value > max) throw invalid();
        return value;
    }
    private static float[] floats(String[] row) throws IOException {
        float[] values = new float[row.length - 1];
        for (int j = 0; j < values.length; j++) {
            values[j] = Float.parseFloat(row[j + 1]);
            if (!Float.isFinite(values[j])) throw invalid();
        }
        return values;
    }
    private static IOException invalid() { return new IOException("Private playback spec unavailable"); }

    private static final class Rows {
        final String[] lines;
        int i;
        Rows(String text) {
            if (text.endsWith("\n")) text = text.substring(0, text.length() - 1);
            lines = text.split("\n", -1);
        }
        boolean done() { return i == lines.length; }
        boolean at(String name) { return !done() && lines[i].startsWith(name + "\t"); }
        String[] next(String name, int count) throws IOException {
            if (done() || lines[i].length() > 2048) throw invalid();
            String[] row = lines[i++].split("\t", -1);
            if (row.length != count + 1 || !row[0].equals(name)) throw invalid();
            for (String cell : row) {
                for (int j = 0; j < cell.length(); j++) if (Character.isISOControl(cell.charAt(j))) throw invalid();
            }
            return row;
        }
    }
}
