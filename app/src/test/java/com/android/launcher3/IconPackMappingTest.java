package com.android.launcher3;

import org.junit.Test;
import org.xml.sax.Attributes;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.XMLReader;
import org.xml.sax.ext.DefaultHandler2;
import org.xml.sax.helpers.AttributesImpl;
import org.xmlpull.v1.XmlPullParser;

import java.io.IOException;
import java.io.StringReader;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.ToIntFunction;

import javax.xml.parsers.SAXParserFactory;

import static org.junit.Assert.*;

public class IconPackMappingTest {
    private static final String KEY = "local.example/local.example.Main";
    private static final String COMPONENT = "ComponentInfo{local.example/.Main}";
    private static final String ITEM = "<item component='" + COMPONENT + "' drawable='shape'/>";
    private static final String CALENDAR =
            "<calendar component='" + COMPONENT + "' prefix='day_'/>";
    private final Map<String, Integer> images = new HashMap<>();

    @Test public void resolvedExactDuplicateReplacesAndInvalidDuplicateDoesNot() throws Exception {
        images.put("shape", 14);
        images.put("circle", 15);
        IconPackMapping mapping = parse(wrap(ITEM
                + "<item component='ComponentInfo{local.example/local.example.Main}' drawable='circle'/>"
                + "<item component='" + COMPONENT + "' drawable='missing'/>"));
        assertEquals(15, mapping.staticIcon(KEY));
        assertEquals(0, mapping.staticIcon("local.example/local.example.Alias"));
        assertEquals(0, mapping.staticIcon("other.example/local.example.Main"));
    }

    @Test public void thirtyOneCalendarDaysRequiredBeforeReplacingStaticIcon() throws Exception {
        images.put("shape", 14);
        for (int day = 1; day <= 31; day++) images.put("day_" + day, 100 + day);
        IconPackMapping complete = parse(wrap(ITEM + CALENDAR));
        for (int day = 1; day <= 31; day++) assertEquals(100 + day, complete.calendarIcon(KEY, day));
        assertEquals(0, complete.calendarIcon(KEY, 32));
        assertTrue(complete.hasCalendars());
        assertEquals(java.util.Collections.singleton(KEY), complete.calendarComponents());
        complete.calendarComponents().clear();
        assertTrue(complete.calendarComponents().contains(KEY));
        images.remove("day_29");
        IconPackMapping incomplete = parse(wrap(ITEM + CALENDAR));
        assertEquals(14, incomplete.staticIcon(KEY));
        assertFalse(incomplete.hasCalendars());
        assertTrue(incomplete.calendarComponents().isEmpty());
        assertEquals(0, incomplete.calendarIcon(KEY, 1));
    }

    @Test public void knownPhoneFamilyFillsOnlyMissingExactSiblingsInDonorOrder() throws Exception {
        String oldDialer = "com.android.dialer/com.android.dialer.DialtactsActivity";
        String newDialer = "com.android.dialer/com.android.dialer.app.DialtactsActivity";
        String contactsDialer = "com.android.contacts/com.android.contacts.activities.DialerActivity";
        images.put("legacy_phone", 14);
        images.put("current_phone", 15);
        IconPackMapping mapping = parse(wrap(item(newDialer, "current_phone")
                + item(oldDialer, "legacy_phone")));
        assertEquals(14, mapping.staticIcon(contactsDialer));
        assertEquals(14, mapping.staticIcon(oldDialer));
        assertEquals(15, mapping.staticIcon(newDialer));
        assertEquals(0, mapping.staticIcon("com.android.contacts/com.android.contacts.activities.PeopleActivity"));
        assertEquals(0, mapping.staticIcon("com.android.dialer/com.android.dialer.OtherActivity"));
        assertEquals(0, mapping.staticIcon("other.example/com.android.dialer.DialtactsActivity"));
    }

    @Test public void onlyCompleteCalendarFamiliesCarryAcrossExactCalendarAliases() throws Exception {
        String stock = "com.android.calendar/com.android.calendar.AllInOneActivity";
        String onePlus = "com.oneplus.calendar/com.android.calendar.AllInOneActivity";
        String home = "com.android.calendar/com.android.calendar.homepage.AllInOneActivity";
        for (int day = 1; day <= 31; day++) {
            images.put("stock_" + day, 100 + day);
            images.put("custom_" + day, 200 + day);
        }
        String calendar = calendar(onePlus, "custom_") + calendar(stock, "stock_");
        IconPackMapping mapping = parse(wrap(calendar));
        assertEquals(new java.util.HashSet<>(java.util.Arrays.asList(stock, onePlus, home)),
                mapping.calendarComponents());
        assertEquals(131, mapping.calendarIcon(home, 31));
        assertEquals(231, mapping.calendarIcon(onePlus, 31));
        assertEquals(101, mapping.calendarIcon(stock, 1));
        assertEquals(0, mapping.calendarIcon(home, 32));
        assertEquals(0, mapping.calendarIcon("com.android.calendar/com.android.calendar.Other", 1));

        images.remove("stock_29");
        IconPackMapping onlyComplete = parse(wrap(calendar));
        assertEquals(229, onlyComplete.calendarIcon(stock, 29));
        assertEquals(0, onlyComplete.calendarIcon("com.android.dialer/com.android.dialer.DialtactsActivity", 29));
        images.remove("custom_31");
        assertFalse(parse(wrap(calendar)).hasCalendars());
    }

    @Test public void calendarWithoutACompleteDateSetUsesFirstStaticAcrossFamily() throws Exception {
        String stock = "com.android.calendar/com.android.calendar.AllInOneActivity";
        String onePlus = "com.oneplus.calendar/com.android.calendar.AllInOneActivity";
        String home = "com.android.calendar/com.android.calendar.homepage.AllInOneActivity";
        images.put("classic", 14);
        images.put("oem", 15);
        images.put("partial_1", 201);
        IconPackMapping mapping = parse(wrap(item(onePlus, "oem") + item(stock, "classic")
                + calendar(stock, "partial_")));
        assertFalse(mapping.hasCalendars());
        assertEquals(14, mapping.staticIcon(stock));
        assertEquals(14, mapping.staticIcon(onePlus));
        assertEquals(14, mapping.staticIcon(home));
    }

    @Test public void completeCalendarAliasDoesNotFillStaticFallbackArt() throws Exception {
        String stock = "com.android.calendar/com.android.calendar.AllInOneActivity";
        String onePlus = "com.oneplus.calendar/com.android.calendar.AllInOneActivity";
        String home = "com.android.calendar/com.android.calendar.homepage.AllInOneActivity";
        images.put("classic", 14);
        images.put("oem", 15);
        for (int day = 1; day <= 31; day++) images.put("daily_" + day, 100 + day);
        IconPackMapping mapping = parse(wrap(item(onePlus, "oem") + item(stock, "classic")
                + calendar(stock, "daily_")));
        assertEquals(131, mapping.calendarIcon(stock, 31));
        assertEquals(131, mapping.calendarIcon(onePlus, 31));
        assertEquals(131, mapping.calendarIcon(home, 31));
        assertEquals(14, mapping.staticIcon(stock));
        assertEquals(15, mapping.staticIcon(onePlus));
        assertEquals(0, mapping.staticIcon(home));
    }

    private static String item(String component, String drawable) {
        return "<item component='ComponentInfo{" + component + "}' drawable='" + drawable + "'/>";
    }

    private static String calendar(String component, String prefix) {
        return "<calendar component='ComponentInfo{" + component + "}' prefix='" + prefix + "'/>";
    }

    @Test public void optionalLayersUseFirstAttributeAndRejectNonFiniteScale() throws Exception {
        images.put("background", 1);
        images.put("second", 2);
        images.put("mask", 3);
        images.put("overlay", 4);
        IconPackMapping mapped = parse(wrap("<scale first='0.67' second='1.5'/>"
                + "<scale first='Infinity'/><iconback a='background' b='second'/>"
                + "<iconmask a='mask'/><iconupon a='overlay'/>"));
        assertEquals(.67f, mapped.scale, 0f);
        assertEquals(1, mapped.background);
        assertEquals(3, mapped.mask);
        assertEquals(4, mapped.overlay);
        assertTrue(mapped.hasLayers());
    }

    @Test public void qualifiedPathsAndMissingClosureNeverResolveResources() throws Exception {
        String untrusted = "<item component='" + COMPONENT + "' drawable='other:drawable/shape'/>"
                + "<item component='" + COMPONENT + "' drawable='folder/shape'/>"
                + "<item component='ComponentInfo{local.example/.Main' drawable='shape'/>"
                + "<calendar component='" + COMPONENT + "' prefix='../day_'/>"
                + "<iconback a='content://icons/book'/>";
        IconPackMapping filtered = read(wrap(untrusted),
                name -> { throw new AssertionError("Attempted to resolve an external resource"); });
        assertFalse(filtered.hasLayers());
        assertFalse(filtered.hasIcons());
        assertFalse(filtered.hasCalendars());
    }

    @Test public void malformedOrDocumentDeclarationCannotReturnAPartialPack() throws Exception {
        assertRejected("<!DOCTYPE resources><resources/>", "Unsupported appfilter");
        assertRejected("<resources>" + String.join("",
                java.util.Collections.nCopies(20, "<nested>")) + "</resources>",
                "Unsupported appfilter");
        assertRejected("<resources>" + ITEM, "Malformed test XML");
    }

    private void assertRejected(String input, String reason) throws Exception {
        try {
            parse(input);
            fail("Malformed appfilter was accepted");
        } catch (IOException expected) {
            assertEquals(reason, expected.getMessage());
        }
    }

    @Test public void lookupBudgetRejectsRatherThanReturningAPrefix() throws Exception {
        StringBuilder body = new StringBuilder();
        for (int i = 0; i < 40000; i++) {
            body.append("<item component='").append(COMPONENT).append("' drawable='d")
                    .append(i).append("'/>");
        }
        try {
            read(wrap(body.toString()), name -> 1);
            fail("Lookup budget not enforced");
        } catch (IOException expected) {
            assertTrue(expected.getMessage().contains("references"));
        }
    }

    private static String wrap(String body) {
        return "<resources>" + body + "</resources>";
    }

    private IconPackMapping parse(String input) throws Exception {
        return read(input, key -> images.getOrDefault(key, 0));
    }

    private static IconPackMapping read(String input, ToIntFunction<String> ids) throws Exception {
        // Use the Android-available SAX API on the unit-test compile classpath. The host
        // supplies the XML reader; the real mapping still pulls tokens and enforces its limits.
        SAXParserFactory factory = SAXParserFactory.newInstance();
        factory.setNamespaceAware(true);
        XMLReader reader = factory.newSAXParser().getXMLReader();
        reader.setFeature("http://xml.org/sax/features/external-general-entities", false);
        reader.setFeature("http://xml.org/sax/features/external-parameter-entities", false);
        reader.setEntityResolver((publicId, systemId) -> {
            throw new SAXException("External entities are not part of this fixture");
        });
        SaxTokens events = new SaxTokens();
        reader.setContentHandler(events);
        reader.setErrorHandler(events);
        reader.setProperty("http://xml.org/sax/properties/lexical-handler", events);
        try {
            reader.parse(new InputSource(new StringReader(input)));
            events.complete = true;
        } catch (SAXException stopped) {
            // Replay the prefix. If the real mapping consumes it, its next read must fail.
        }

        int[] cursor = {-1};
        XmlPullParser parser = (XmlPullParser) Proxy.newProxyInstance(
                XmlPullParser.class.getClassLoader(), new Class<?>[]{XmlPullParser.class},
                (source, method, args) -> {
                    if ("nextToken".equals(method.getName())) {
                        if (++cursor[0] < events.tokens.size()) {
                            return events.tokens.get(cursor[0]).type;
                        }
                        if (!events.complete) throw new IOException("Malformed test XML");
                        return XmlPullParser.END_DOCUMENT;
                    }
                    Token token = events.tokens.get(cursor[0]);
                    switch (method.getName()) {
                        case "getAttributeCount":
                            return token.attributes.getLength();
                        case "getAttributeValue":
                            return args.length == 1 ? token.attributes.getValue((Integer) args[0])
                                    : token.attributes.getValue(
                                            args[0] == null ? "" : (String) args[0], (String) args[1]);
                        case "getDepth":
                            return token.depth;
                        case "getName":
                            return token.name;
                        default:
                            throw new AssertionError(method.getName());
                    }
                });
        return IconPackMapping.parse(parser, ids);
    }

    private static final class SaxTokens extends DefaultHandler2 {
        final List<Token> tokens = new ArrayList<>();
        int depth;
        boolean complete;

        @Override public void startElement(String uri, String localName, String qualifiedName,
                Attributes attributes) {
            tokens.add(new Token(XmlPullParser.START_TAG, ++depth, localName,
                    new AttributesImpl(attributes)));
        }

        @Override public void endElement(String uri, String localName, String qualifiedName) {
            tokens.add(new Token(XmlPullParser.END_TAG, depth--, localName, null));
        }

        @Override public void startDTD(String name, String publicId, String systemId)
                throws SAXException {
            tokens.add(new Token(XmlPullParser.DOCDECL, depth, name, null));
            throw new SAXException("Stop before processing the document type");
        }
    }

    private static final class Token {
        final int type;
        final int depth;
        final String name;
        final Attributes attributes;

        Token(int type, int depth, String name, Attributes attributes) {
            this.type = type;
            this.depth = depth;
            this.name = name;
            this.attributes = attributes;
        }
    }
}
