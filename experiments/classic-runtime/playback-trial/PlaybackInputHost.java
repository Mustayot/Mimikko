package org.mimikko.launcher.companion;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

/** Parser-only controls over the existing JVM fixture; never opens a media player or awards evidence. */
final class PlaybackInputHost {
    private int checks;
    private void check(boolean value) { if (!value) throw new AssertionError(); checks++; }
    private void deny(Path root, String text) throws IOException {
        Files.write(root.resolve(PlaybackSpec.FILE), text.getBytes(StandardCharsets.UTF_8));
        try { PlaybackSpec.read(root); } catch (IOException expected) { checks++; return; }
        throw new AssertionError("Bad spec admitted");
    }

    void run(Path root, Map<String, ClassicVerifiedFiles.Pin> pins, String fingerprint) throws IOException {
        Path file = root.resolve(PlaybackSpec.FILE);
        StringBuilder data = new StringBuilder("classic-playback-2.7.6-v1\nrelease\tsynthetic\n"
                + "appearance\tfixture\toutfit\tcolor\nprofile\tzh\t1\t\n"
                + "placement\t1\t0\t0\t0\t0\t1\t0\t0\t0\t0\t1\t0\t0\t0\t0\t1\n"
                + "gaze\t1\t1\t0\t0\nsurface\t200\t300\nface\t80\t40\nlocal-time\t15:00\n"
                + "band\t11:00\t13:00\tnoon\nidle\t1\t150\t-\t-\tmotions/idle.mimikko.mtn\t12\t13\n"
                + "tap_face\t3\t80\tsounds/fixture.mimikko.ogg\tlipsync/fixture.mimikko.mtn\t"
                + "motions/response.mimikko.mtn\t12\t13\nexpected-fingerprint\t" + fingerprint + "\n");
        for (Map.Entry<String, ClassicVerifiedFiles.Pin> p : pins.entrySet()) {
            data.append("pin\t").append(p.getKey()).append('\t').append(p.getValue().length)
                    .append('\t').append(p.getValue().digest).append('\n');
        }
        String ok = data.toString();
        Files.write(file, ok.getBytes(StandardCharsets.UTF_8));
        PlaybackSpec spec = PlaybackSpec.read(root);
        check(spec.width == 200 && spec.height == 300 && spec.x == 80 && spec.y == 40);
        deny(root, ok.replace("15:00", "12:07"));
        deny(root, ok.replace("15:00", "00:39"));
        deny(root, ok.replace("band\t11:00\t13:00\tnoon\n", ""));
        deny(root, ok.replace("face\t80", "face\t200"));
        deny(root, ok.replace("face\t80", "face\tNaN"));
        deny(root, ok.replace("tap_face\t", "tap_head\t"));
        deny(root, ok.replace(fingerprint, "absent"));
        deny(root, ok + ok.substring(ok.lastIndexOf("pin\t")));
        deny(root, ok + "\n");
        Files.write(file, new byte[PlaybackSpec.LIMIT + 1]);
        try { PlaybackSpec.read(root); throw new AssertionError(); } catch (IOException expected) { checks++; }
        Path elsewhere = root.resolve("separate-spec");
        Files.move(file, elsewhere);
        Files.write(elsewhere, ok.getBytes(StandardCharsets.UTF_8));
        Files.createSymbolicLink(file, elsewhere.getFileName());
        try { PlaybackSpec.read(root); throw new AssertionError(); } catch (IOException expected) { checks++; }
        PlaybackEvidence e = new PlaybackEvidence();
        int[] pixels = {0, 1};
        e.before(10, pixels);
        pixels[1] = 2;
        e.during(10, pixels);
        e.during(11, new int[] {0, 1});
        check(!e.changed && !e.advanced);
        e.during(11, pixels);
        check(e.changed && !e.advanced);
        Object original = new Object(), replacement = new Object();
        e.position(original, 10);
        e.position(replacement, 25);
        e.position(replacement, 25);
        check(!e.advanced);
        e.position(replacement, 26);
        check(e.advanced);
        System.out.println("PASS: " + checks + " private input / observation controls; no device or media");
    }
}
