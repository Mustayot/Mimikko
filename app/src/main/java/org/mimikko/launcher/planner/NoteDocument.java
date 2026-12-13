package org.mimikko.launcher.planner;

import java.util.Arrays;
import java.util.Base64;

/** Inert text, one style per UTF-16 unit and one alignment per paragraph. Never interpret markup. */
final class NoteDocument {
    static final int MAX_CHARS = 65536;
    static final int LEFT = 0, CENTER = 1, RIGHT = 2;
    // TextColorLayout → TextColors (0x7f030002). TextSizeLayout emits 4, 5 and 6 only.
    private static final int[] PALETTE = {
            0xff666666, 0xff313737, 0xffd33931, 0xfff63f3b, 0xfff7657c, 0xffff7547,
            0xffff883a, 0xffffc40e, 0xffcbeb26, 0xff68c917, 0xff14c895, 0xff389ee9,
            0xff5179f2, 0xff7a67ff, 0xffaf71ec, 0xffe571ec, 0xfff99db4, 0xfffe76c8
    };

    final String text;
    private final byte[] styles;
    private final byte[] blocks;

    private NoteDocument(String text, byte[] styles, byte[] blocks) {
        this.text = text;
        this.styles = styles;
        this.blocks = blocks;
    }

    static NoteDocument plain(String text) {
        if (text.length() > MAX_CHARS) throw new IllegalArgumentException();
        return new NoteDocument(text, new byte[text.length()], new byte[1 + linesBefore(text, text.length())]);
    }

    static int paletteSize() {
        return PALETTE.length;
    }

    static int swatch(int index) {
        return PALETTE[index];
    }

    // Private candidate format, not historical HTML. Only the typed column goes through this path.
    // Separators precede the unmodified text, which may itself contain any number of newlines.
    String encode() {
        validate();
        Base64.Encoder b64 = Base64.getEncoder();
        return "v1\n" + b64.encodeToString(styles) + "\n" + b64.encodeToString(blocks) + "\n" + text;
    }

    static NoteDocument decode(String value) {
        if (value.length() > 4 * MAX_CHARS || !value.startsWith("v1\n")) throw new IllegalArgumentException();
        int mid = value.indexOf('\n', 3);
        int end = value.indexOf('\n', mid + 1);
        if (mid < 0 || end < 0) throw new IllegalArgumentException();
        Base64.Decoder b64 = Base64.getDecoder();
        NoteDocument doc = new NoteDocument(value.substring(end + 1), b64.decode(value.substring(3, mid)),
                b64.decode(value.substring(mid + 1, end)));
        doc.validate();
        return doc;
    }

    private void validate() {
        if (text.length() > MAX_CHARS || styles.length != text.length()
                || blocks.length != 1 + linesBefore(text, text.length())) throw new IllegalArgumentException();
        for (byte align : blocks) if (align < LEFT || align > RIGHT) throw new IllegalArgumentException();
        for (int i = 0; i < styles.length; i++) {
            char c = text.charAt(i);
            if (styles[i] < 0 || styles[i] >= 3 * PALETTE.length || c == 0
                    || (Character.isHighSurrogate(c) && !splitsPair(text, i + 1))
                    || (Character.isLowSurrogate(c) && (!splitsPair(text, i) || styles[i - 1] != styles[i]))) {
                throw new IllegalArgumentException();
            }
        }
    }

    String title() {
        int start = 0;
        while (start < text.length()) {
            int end = text.indexOf('\n', start);
            if (end < 0) end = text.length();
            for (int i = start; i < end; i++) {
                char c = text.charAt(i);
                if (!Character.isWhitespace(c) && !Character.isSpaceChar(c) && c != '\ufeff') {
                    return text.substring(start, end);
                }
            }
            start = end + 1;
        }
        return "";
    }

    int sizeAt(int index) {
        return 4 + styles[index] / PALETTE.length;
    }

    int colorIndexAt(int index) {
        return styles[index] % PALETTE.length;
    }

    int colorAt(int index) {
        return swatch(colorIndexAt(index));
    }

    int styleEnd(int index) {
        int end = index + 1;
        while (end < styles.length && styles[end] == styles[index]) end++;
        return end;
    }

    int alignAt(int index) {
        return blocks[linesBefore(text, index)];
    }

    int block(int line) {
        return blocks[line];
    }

    NoteDocument size(int start, int end, int size) {
        check(start, end);
        style(size, 0);
        byte[] next = styles.clone();
        for (int i = start; i < end; i++) next[i] = style(size, colorIndexAt(i));
        return new NoteDocument(text, next, blocks);
    }

    NoteDocument color(int start, int end, int index) {
        check(start, end);
        style(4, index);
        byte[] next = styles.clone();
        for (int i = start; i < end; i++) next[i] = style(sizeAt(i), index);
        return new NoteDocument(text, next, blocks);
    }

    NoteDocument cycle(int start, int end) {
        check(start, end);
        int first = linesBefore(text, start);
        int last = linesBefore(text, Math.max(start, end - 1));
        byte[] next = blocks.clone();
        Arrays.fill(next, first, last + 1, (byte) ((next[first] + 1) % 3));
        return new NoteDocument(text, styles, next);
    }

    /** Some IMEs replace one half of a pair at a time. Expand to whole boundaries on both sides. */
    NoteDocument input(CharSequence changed, int start, int before, int count, int size, int color) {
        int from = start;
        int to = start + before;
        int addedEnd = start + count;
        if (splitsPair(text, from) || splitsPair(changed, from)) from--;
        if (splitsPair(text, to) || splitsPair(changed, addedEnd)) {
            to++;
            addedEnd++;
        }
        return replace(from, to, changed.subSequence(from, addedEnd).toString(), size, color);
    }

    NoteDocument replace(int start, int end, String insert, int size, int color) {
        check(start, end);
        if (insert.length() > MAX_CHARS - (text.length() - (end - start))) {
            throw new IllegalArgumentException();
        }
        String content = text.substring(0, start) + insert + text.substring(end);
        byte[] next = splice(styles, start, end, insert.length(), style(size, color));
        int line = linesBefore(text, start);
        int insertedLines = linesBefore(insert, insert.length());
        byte[] paragraphs = splice(blocks, line, linesBefore(text, end), insertedLines, blocks[line]);
        // A deleted newline joins paragraphs under the alignment of the surviving prefix.
        paragraphs[line + insertedLines] = blocks[line];
        return new NoteDocument(content, next, paragraphs);
    }

    boolean same(NoteDocument other) {
        return text.equals(other.text) && Arrays.equals(styles, other.styles) && Arrays.equals(blocks, other.blocks);
    }

    private void check(int start, int end) {
        if (start < 0 || end > text.length() || end < start || splitsPair(text, start) || splitsPair(text, end)) {
            throw new IllegalArgumentException();
        }
    }

    private static boolean splitsPair(CharSequence text, int offset) {
        return offset > 0 && offset < text.length()
                && Character.isSurrogatePair(text.charAt(offset - 1), text.charAt(offset));
    }

    private static byte style(int size, int color) {
        if (size < 4 || size > 6 || color < 0 || color >= PALETTE.length) throw new IllegalArgumentException();
        return (byte) ((size - 4) * PALETTE.length + color);
    }

    private static int linesBefore(String text, int offset) {
        int count = 0;
        for (int i = 0; i < offset; i++) if (text.charAt(i) == '\n') count++;
        return count;
    }

    private static byte[] splice(byte[] old, int start, int end, int count, byte fill) {
        byte[] result = new byte[old.length - (end - start) + count];
        System.arraycopy(old, 0, result, 0, start);
        Arrays.fill(result, start, start + count, fill);
        System.arraycopy(old, end, result, start + count, old.length - end);
        return result;
    }
}
