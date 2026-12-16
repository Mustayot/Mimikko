package org.mimikko.launcher.companion;

import java.io.DataOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.security.DigestOutputStream;
import java.security.MessageDigest;
import java.util.Map;
import java.util.TreeMap;

/** A separately pinned reviewer receipt, not a check the loader can award itself. */
final class ClassicPlaybackProof {
    final ClassicSession.Order idle;
    final String tapName;
    final ClassicSession.Order tap;
    final String reviewedRecordId;
    private final String fingerprint;

    ClassicPlaybackProof(String reviewedRecordId, String fingerprint, ClassicSession.Order idle,
            String tapName, ClassicSession.Order tap) {
        this.reviewedRecordId = ClassicAppearance.checkedId(reviewedRecordId);
        if (!ClassicVerifiedFiles.validDigest(fingerprint) || idle == null || idle.body == null || idle.duration <= 0
                || !ClassicAppearance.checkedId(tapName).startsWith("tap_") || tap == null
                || tap.body == null || tap.lip == null || tap.voice == null || tap.duration <= 0) {
            throw new IllegalArgumentException("Incomplete playback proof");
        }
        this.fingerprint = fingerprint;
        this.idle = idle;
        this.tapName = tapName;
        this.tap = tap;
    }

    void verify(String release, ClassicAppearance look, ClassicVoiceProfile profile,
            Map<String, ClassicVerifiedFiles.Pin> pins, float[] placement, ClassicGaze.View view) throws IOException {
        if (!pinned(pins, idle) || !pinned(pins, tap)
                || !fingerprint.equals(fingerprint(release, look, profile, pins, placement, view,
                        idle, tapName, tap))) {
            throw new IOException("Independent playback proof does not match the approved input");
        }
    }

    // Canonical length-prefixed V2 digest for offline qualification/review. Do not mint a
    // receipt in the provider from this function's output; pin the independently tested digest.
    static String fingerprint(String release, ClassicAppearance look, ClassicVoiceProfile profile,
            Map<String, ClassicVerifiedFiles.Pin> pins, float[] placement, ClassicGaze.View view, ClassicSession.Order idle,
            String tapName, ClassicSession.Order tap) throws IOException {
        MessageDigest sha = ClassicVerifiedFiles.sha256();
        OutputStream discard = new OutputStream() {
            @Override public void write(int value) {}
            @Override public void write(byte[] bytes, int offset, int length) {}
        };
        try (DataOutputStream out = new DataOutputStream(new DigestOutputStream(discard, sha))) {
            out.writeUTF("Mimikko Classic playback proof v2");
            out.writeUTF(release);
            out.writeUTF(look.key());
            out.writeUTF(profile.language);
            out.writeInt(profile.level);
            out.writeUTF(profile.salutation);
            writeOrder(out, idle);
            out.writeUTF(tapName);
            writeOrder(out, tap);
            out.writeInt(placement.length);
            for (float value : placement) out.writeInt(Float.floatToIntBits(value));
            out.writeInt(Float.floatToIntBits(view.scaleX));
            out.writeInt(Float.floatToIntBits(view.scaleY));
            out.writeInt(Float.floatToIntBits(view.offsetX));
            out.writeInt(Float.floatToIntBits(view.offsetY));
            out.writeInt(pins.size());
            for (Map.Entry<String, ClassicVerifiedFiles.Pin> entry : new TreeMap<>(pins).entrySet()) {
                out.writeUTF(entry.getKey());
                out.writeInt(entry.getValue().length);
                out.writeUTF(entry.getValue().digest);
            }
        }
        return ClassicVerifiedFiles.hex(sha.digest());
    }
    private static boolean pinned(Map<String, ClassicVerifiedFiles.Pin> pins, ClassicSession.Order order) {
        return pins.containsKey(order.body)
                && (order.voice == null || pins.containsKey(order.voice))
                && (order.lip == null || pins.containsKey(order.lip));
    }

    private static void writeOrder(DataOutputStream out, ClassicSession.Order order) throws IOException {
        out.writeUTF(order.body);
        writeOptional(out, order.lip);
        writeOptional(out, order.voice);
        out.writeInt(order.duration);
        out.writeInt(order.priority);
        out.writeInt(order.fadeIn);
        out.writeInt(order.fadeOut);
    }

    private static void writeOptional(DataOutputStream out, String value) throws IOException {
        out.writeBoolean(value != null);
        if (value != null) out.writeUTF(value);
    }

    static boolean sameOrder(ClassicSession.Order witnessed, ClassicSession.Order selected) {
        return selected.duration == witnessed.duration && selected.priority == witnessed.priority
                && selected.fadeIn == witnessed.fadeIn && selected.fadeOut == witnessed.fadeOut
                && java.util.Objects.equals(witnessed.body, selected.body)
                && java.util.Objects.equals(witnessed.lip, selected.lip)
                && java.util.Objects.equals(witnessed.voice, selected.voice);
    }
}
