package com.android.launcher3.allapps.search;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.DigestInputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/** Exact original non-dictionary character readings; not an app-title cache. */
final class OriginalPinyinTable {
    static final String SHA256 = "07507c8bf0da50292a60608fe2a25dfba6372f5221311a24a35a6a1281695255";
    private static final int MAGIC = 0x4d505931;
    private static final int FIRST = 0x4e00;
    private static final int LAST = 0x9fa5;
    private static final int BLOCK = 7000;
    private static final int BLOCKS = 3;
    private static final int HIGH = BLOCK / 8;
    private static final int SYMBOLS = 408;

    private final String[] syllables = new String[SYMBOLS];
    private final byte[][] high = new byte[BLOCKS][HIGH];
    private final byte[][] low = new byte[BLOCKS][BLOCK];

    static OriginalPinyinTable read(InputStream stream) throws IOException {
        MessageDigest checksum;
        try {
            checksum = MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException missing) {
            throw new IOException("Original pinyin digest unavailable", missing);
        }
        DataInputStream input = new DataInputStream(new DigestInputStream(stream, checksum));
        if (input.readInt() != MAGIC) throw new IOException("Original pinyin format");
        OriginalPinyinTable table = new OriginalPinyinTable();
        for (int i = 0; i < SYMBOLS; i++) {
            int count = input.readUnsignedByte();
            if (count > 6 || (i == 0 ? count != 0 : count == 0)) throw new IOException("Original pinyin syllable");
            StringBuilder glyphs = new StringBuilder(count);
            for (int j = 0; j < count; j++) {
                int glyph = input.readUnsignedByte();
                if ((glyph < 'A' || glyph > 'Z') && glyph != '^') throw new IOException("Original pinyin letter");
                glyphs.append((char) glyph);
            }
            String reading = glyphs.toString();
            if (reading.indexOf('^') >= 0 && !"E^".equals(reading)) throw new IOException("Original pinyin marked letter");
            table.syllables[i] = reading;
        }
        for (int block = 0; block < BLOCKS; block++) {
            input.readFully(table.high[block]);
            input.readFully(table.low[block]);
        }
        if (input.read() != -1 || !SHA256.equals(hex(checksum.digest()))) {
            throw new IOException("Original pinyin bytes do not match the qualified table");
        }
        return table;
    }

    String romanize(String value) {
        StringBuilder result = new StringBuilder(value.length());
        for (int i = 0; i < value.length(); i++) {
            char letter = value.charAt(i);
            if (letter == 0x3007) {
                result.append("LING");
                continue;
            }
            if (letter < FIRST || letter > LAST) {
                result.append(letter);
                continue;
            }
            int offset = letter - FIRST;
            int block = offset / BLOCK;
            int cell = offset % BLOCK;
            int code = low[block][cell] & 255;
            if ((high[block][cell / 8] & (1 << (cell % 8))) != 0) code |= 256;
            if (code == 0) result.append(letter);
            else result.append(syllables[code]);
        }
        return result.toString();
    }

    private static String hex(byte[] data) {
        StringBuilder result = new StringBuilder(data.length * 2);
        for (byte value : data) {
            result.append(Character.forDigit((value >> 4) & 15, 16));
            result.append(Character.forDigit(value & 15, 16));
        }
        return result.toString();
    }
}
