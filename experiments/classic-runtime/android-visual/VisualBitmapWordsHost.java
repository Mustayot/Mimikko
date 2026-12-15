package org.mimikko.launcher.companion;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;

/** Native Bitmap byte layout controls; no Android buffer or render surface is constructed. */
public final class VisualBitmapWordsHost {
    private static int checks;
    private interface Operation { void run() throws IOException; }

    private static void yes(boolean ok) {
        if (!ok) throw new AssertionError("Software Bitmap layout control");
        checks++;
    }

    private static void reject(Operation probe) {
        try {
            probe.run();
        } catch (IOException expected) {
            checks++;
            return;
        }
        throw new AssertionError("Invalid native layout or pixels passed");
    }

    public static void main(String[] args) throws IOException {
        int width = 2, height = 2, stride = 12, bytes = 24;
        ByteBuffer a = ByteBuffer.allocate(bytes), b = ByteBuffer.allocate(bytes);
        for (ByteBuffer copy : new ByteBuffer[] {a, b}) {
            // Two active words and one padding word on each row.
            copy.putInt(0x11223344).putInt(0x55667788).putInt(0xdeadbeef)
                    .putInt(0x01020304).putInt(0xaabbccdd).putInt(0x87654321);
        }
        b.putInt(8, 0);
        b.putInt(20, 7);
        b.order(ByteOrder.LITTLE_ENDIAN); // The comparison is byte grouping, not platform color unpacking.
        int[] expected = {0x11223344, 0x55667788, 0x01020304, 0xaabbccdd};
        yes(Arrays.equals(expected, VisualBitmapWords.activeWords(true, width, height, stride, bytes, a)));
        yes(Arrays.equals(expected, VisualBitmapWords.activeWords(true, width, height, stride, bytes, b)));
        yes(a.position() == bytes && b.position() == bytes);

        ByteBuffer empty = ByteBuffer.allocate(bytes);
        empty.putInt(8, 1).putInt(20, 2).position(bytes);
        int[] noPixels = VisualBitmapWords.activeWords(true, width, height, stride, bytes, empty);
        yes(Arrays.equals(new int[width * height], noPixels));
        int[] pulse = expected.clone();
        pulse[3] ^= 1;
        yes(VisualProbePhase.changed(expected, pulse, noPixels) == 1);
        // Nonzero R with zero A in a little-endian packed-8888 sample. The comparator must not
        // unpremultiply it, normalize it to transparent black, or mistake it for padding.
        empty.put(12, (byte) 0x5a);
        yes(empty.get(15) == 0);
        int[] hidden = VisualBitmapWords.activeWords(true, width, height, stride, bytes, empty);
        yes(hidden[2] == 0x5a000000);
        reject(() -> VisualProbePhase.changed(expected, pulse, hidden));

        reject(() -> VisualBitmapWords.copySize(false, width, height, stride, bytes));
        reject(() -> VisualBitmapWords.copySize(true, 0, height, stride, bytes));
        reject(() -> VisualBitmapWords.copySize(true, 1025, height, stride, bytes));
        reject(() -> VisualBitmapWords.copySize(true, width, height, 4, 8));
        reject(() -> VisualBitmapWords.copySize(true, width, height, 9, 18));
        reject(() -> VisualBitmapWords.copySize(true, width, height, stride, bytes - 1));
        reject(() -> VisualBitmapWords.copySize(true, width, 3, stride, bytes));
        reject(() -> VisualBitmapWords.copySize(true, width, 1024, Integer.MAX_VALUE - 3, 0));
        reject(() -> VisualBitmapWords.activeWords(true, width, height, stride, bytes, null));
        reject(() -> VisualBitmapWords.activeWords(true, width, height, stride, bytes,
                ByteBuffer.allocate(bytes).position(bytes - 1)));
        reject(() -> VisualBitmapWords.activeWords(true, width, height, stride, bytes,
                ByteBuffer.allocate(bytes + 4).position(bytes)));
        System.out.println("PASS: " + checks + " stored Bitmap layout checks (JVM only)");
    }
}
