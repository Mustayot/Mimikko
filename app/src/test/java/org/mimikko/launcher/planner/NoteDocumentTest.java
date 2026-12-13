package org.mimikko.launcher.planner;

import static org.junit.Assert.*;

import org.junit.Test;

public class NoteDocumentTest {
    @Test public void legacyIsLiteralAndTitleUsesTheWholeFirstNonblankLine() {
        String raw = "\ufeff\u3000\n  <img src=\"https://invalid.example/\"> & 🌻  \nlast";
        NoteDocument d = NoteDocument.plain(raw);
        assertEquals(raw, d.text);
        assertEquals("  <img src=\"https://invalid.example/\"> & 🌻  ", d.title());
        assertEquals("", NoteDocument.plain("\ufeff \t\u3000\n").title());
        assertEquals(4, d.sizeAt(0));
        assertEquals(0xff666666, d.colorAt(0));
        assertEquals(NoteDocument.LEFT, d.alignAt(0));
    }

    @Test public void sizeAndColorAreIndependentAcrossOverlappingSelections() {
        NoteDocument d = NoteDocument.plain("hello");
        NoteDocument e = d.color(0, 3, 2).size(1, 5, 6).color(2, 4, 1).size(0, 2, 5);
        assertEquals(4, d.sizeAt(2));
        assertEquals(0xffd33931, e.colorAt(0));
        assertEquals(0xffd33931, e.colorAt(1));
        assertEquals(0xff313737, e.colorAt(2));
        assertEquals(0xff313737, e.colorAt(3));
        assertEquals(0xff666666, e.colorAt(4));
        assertEquals(5, e.sizeAt(0));
        assertEquals(5, e.sizeAt(1));
        assertEquals(6, e.sizeAt(2));
        assertEquals(6, e.sizeAt(4));
        assertThrows(IllegalArgumentException.class, () -> d.size(0, 1, 7));
        assertThrows(IllegalArgumentException.class, () -> d.color(0, 1, 18));
    }

    @Test public void cyclesParagraphsExcludingAnUntouchedFollowingLine() {
        NoteDocument d = NoteDocument.plain("a\nbc\n\nz");
        NoteDocument center = d.cycle(0, 2);
        assertEquals(NoteDocument.CENTER, center.alignAt(0));
        assertEquals(NoteDocument.LEFT, center.alignAt(2));
        NoteDocument right = center.cycle(1, 4);
        assertEquals(NoteDocument.RIGHT, right.alignAt(0));
        assertEquals(NoteDocument.RIGHT, right.alignAt(3));
        assertEquals(NoteDocument.LEFT, right.alignAt(5));
        assertEquals(NoteDocument.LEFT, right.cycle(3, 3).alignAt(2));
        assertEquals(NoteDocument.CENTER, right.cycle(5, 5).alignAt(5));
    }

    @Test public void replacePreservesUntouchedStylesAndParagraphs() {
        NoteDocument d = NoteDocument.plain("one\ntwo\nthree")
                .color(0, 3, 1).size(8, 13, 5).cycle(4, 4);
        NoteDocument e = d.replace(5, 6, "🦋\nzz", 6, 17);
        assertEquals("one\nt🦋\nzzo\nthree", e.text);
        assertEquals(6, e.sizeAt(5));
        assertEquals(0xfffe76c8, e.colorAt(6));
        assertEquals(4, e.sizeAt(10));
        assertEquals(5, e.sizeAt(12));
        assertEquals(NoteDocument.CENTER, e.alignAt(4));
        assertEquals(NoteDocument.CENTER, e.alignAt(10));
        assertEquals(NoteDocument.LEFT, e.alignAt(12));
        assertEquals(0xff313737, e.colorAt(0));
        assertThrows(IllegalArgumentException.class, () -> e.size(5, 6, 4));
        assertThrows(IllegalArgumentException.class, () -> e.replace(6, 7, "", 4, 0));
        NoteDocument merged = e.replace(3, 4, "", 4, 0);
        assertEquals(NoteDocument.LEFT, merged.alignAt(3));
        assertEquals(NoteDocument.CENTER, merged.alignAt(9));
    }

    @Test public void emptyAndTrailingLinesRetainTypedAlignment() {
        NoteDocument d = NoteDocument.plain("").cycle(0, 0);
        assertEquals(NoteDocument.CENTER, d.alignAt(0));
        d = d.replace(0, 0, "A\n", 5, 4).cycle(2, 2);
        assertEquals(NoteDocument.CENTER, d.alignAt(0));
        assertEquals(NoteDocument.RIGHT, d.alignAt(2));
        NoteDocument e = d.replace(2, 2, "Z", 6, 2);
        assertEquals(NoteDocument.RIGHT, e.alignAt(2));
        assertEquals(0xffd33931, e.colorAt(2));
        assertEquals(6, e.sizeAt(2));
    }

    @Test public void roundTripEverySupportedFormatAndLiteralMarkup() {
        assertEquals(18, NoteDocument.paletteSize());
        for (int color = 0; color < 18; color++) for (int size = 4; size <= 6; size++) {
            NoteDocument d = NoteDocument.plain("<b>literal</b>\n☃").color(0, 3, color).size(0, 4, size);
            for (int align = 0; align < 3; align++) {
                NoteDocument decoded = NoteDocument.decode(d.encode());
                assertTrue(decoded.same(d));
                assertEquals("<b>literal</b>", decoded.title());
                assertEquals(align, decoded.alignAt(0));
                assertEquals(NoteDocument.LEFT, decoded.alignAt(15));
                assertEquals(NoteDocument.swatch(color), decoded.colorAt(1));
                assertEquals(size, decoded.sizeAt(1));
                d = d.cycle(0, 0);
            }
        }
    }

    @Test public void malformedAndUnknownDocumentsFailClosed() {
        String valid = NoteDocument.plain("a").encode();
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.decode(valid.replace("v1", "v2")));
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.decode(valid + "x"));
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.decode("v1\n/w==\nAA==\na"));
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.decode("v1\nAA==\nAw==\na"));
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.decode("v1\nAA==\nAA==\n\n"));
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.decode("v1\nAAE=\nAA==\n🌻"));
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.plain("a\u0000b").encode());
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.plain("a\ud83c").encode());
        assertThrows(IllegalArgumentException.class, () -> NoteDocument.plain("a\udf3b").encode());
        assertThrows(IllegalArgumentException.class,
                () -> NoteDocument.plain(new String(new char[NoteDocument.MAX_CHARS + 1])));
    }

    @Test public void anImeCanRepairAnIntermediateUnpairedSurrogateBeforeSaving() {
        NoteDocument original = NoteDocument.plain("a🌻b").color(1, 3, 2);
        NoteDocument half = original.input("a\ud83cb", 2, 1, 0, 4, 2);
        assertThrows(IllegalArgumentException.class, half::encode);
        NoteDocument whole = half.input("a🌻b", 2, 0, 1, 4, 2);
        assertTrue(original.same(NoteDocument.decode(whole.encode())));
        assertEquals("a🌸b", whole.input("a🌸b", 2, 1, 1, 4, 2).text);
    }
}
