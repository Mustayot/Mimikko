package com.android.launcher3.allapps.search;

import org.junit.Test;

import java.util.Locale;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

public class DrawerSearchAliasesTest {
    @Test public void compactQueryUsesLiteralAsciiSpacesAndStableCase() {
        Locale original = Locale.getDefault();
        try {
            Locale.setDefault(new Locale("tr", "TR"));
            assertEquals("weixin", DrawerSearchAliases.query(" WEI X IN "));
            assertEquals("wx-2", DrawerSearchAliases.query(" W X-2 "));
        } finally {
            Locale.setDefault(original);
        }
        assertEquals("", DrawerSearchAliases.query("\t wx"));
        assertEquals("", DrawerSearchAliases.query("wx\n"));
        assertEquals("", DrawerSearchAliases.query("微信"));
        assertEquals("", DrawerSearchAliases.query("\u212A"));
        assertEquals("", DrawerSearchAliases.query("   "));
        assertEquals("", DrawerSearchAliases.query(null));
    }

    @Test public void aliasMatchesLiteralTermsAndOnlyOrderedSubsequences() {
        String romanized = "weixin-2";
        assertTrue(DrawerSearchAliases.matches("weixin", romanized));
        assertTrue(DrawerSearchAliases.matches("wx", romanized));
        assertTrue(DrawerSearchAliases.matches("wx-2", romanized));
        assertTrue(DrawerSearchAliases.matches("i-2", romanized));
        assertFalse(DrawerSearchAliases.matches("xw", romanized));
        assertFalse(DrawerSearchAliases.matches("www", romanized));
        assertFalse(DrawerSearchAliases.matches("weixin?", romanized));
        assertFalse(DrawerSearchAliases.matches("", romanized));
        assertFalse(DrawerSearchAliases.matches("w", ""));
    }

    @Test public void onlyHanLabelsUseSupportedRomanizer() {
        AtomicInteger open = new AtomicInteger();
        AtomicInteger converted = new AtomicInteger();
        DrawerSearchAliases aliases = new DrawerSearchAliases(29, () -> {
            open.incrementAndGet();
            return title -> { converted.incrementAndGet(); return "Wei Xin-2"; };
        });
        assertEquals("", aliases.alias("Messenger"));
        assertEquals("", aliases.alias("Maps-2"));
        assertEquals("", aliases.alias("ひらがな"));
        assertEquals("", aliases.alias(""));
        assertEquals(0, open.get());
        assertEquals("weixin-2", aliases.alias("微信-2"));
        assertEquals("weixin-2", aliases.alias("微信-2"));
        assertEquals(1, open.get());
        assertEquals(2, converted.get());
        assertTrue(DrawerSearchAliases.containsHan("A𠮷"));
        assertFalse(DrawerSearchAliases.containsHan("A🙂"));
    }

    @Test public void oldOrMissingPlatformKeepsTitleSearchFallback() {
        for (int sdk : new int[]{27, 28}) {
            DrawerSearchAliases old = new DrawerSearchAliases(sdk, () -> {
                throw new AssertionError("Do not link the newer API on the old SDK");
            });
            assertEquals("", old.alias("微信"));
        }
        AtomicInteger attempts = new AtomicInteger();
        DrawerSearchAliases missing = new DrawerSearchAliases(35, () -> {
            attempts.incrementAndGet();
            throw new IllegalArgumentException("Missing transform");
        });
        assertEquals("", missing.alias("微信"));
        assertEquals("", missing.alias("天气"));
        assertEquals(1, attempts.get());
        DrawerSearchAliases rejected = new DrawerSearchAliases(35,
                () -> title -> { throw new IllegalArgumentException("Rejected text"); });
        assertEquals("", rejected.alias("微信"));
    }
}
