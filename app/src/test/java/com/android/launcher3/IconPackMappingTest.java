package com.android.launcher3;

import org.junit.Test;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

import java.io.IOException;
import java.io.StringReader;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;
import java.util.function.ToIntFunction;

import javax.xml.stream.XMLInputFactory;
import javax.xml.stream.XMLStreamConstants;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;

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
        images.remove("day_29");
        IconPackMapping incomplete = parse(wrap(ITEM + CALENDAR));
        assertEquals(14, incomplete.staticIcon(KEY));
        assertFalse(incomplete.hasCalendars());
        assertEquals(0, incomplete.calendarIcon(KEY, 1));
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
        for (String invalid : new String[]{"<!DOCTYPE resources><resources/>",
                "<resources>" + ITEM, "<resources>" + String.join("",
                java.util.Collections.nCopies(20, "<nested>")) + "</resources>"}) {
            try {
                parse(invalid);
                fail("Malformed appfilter was accepted");
            } catch (IOException | XmlPullParserException expected) {
                // No partially read entries may reach the cache.
            }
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
        XMLInputFactory factory = XMLInputFactory.newFactory();
        factory.setProperty(XMLInputFactory.SUPPORT_DTD, false);
        factory.setProperty(XMLInputFactory.IS_SUPPORTING_EXTERNAL_ENTITIES, false);
        XMLStreamReader reader = factory.createXMLStreamReader(new StringReader(input));
        int[] depth = {0};
        XmlPullParser parser = (XmlPullParser) Proxy.newProxyInstance(
                XmlPullParser.class.getClassLoader(), new Class<?>[]{XmlPullParser.class},
                (source, method, args) -> {
                    switch (method.getName()) {
                        case "getAttributeCount":
                            return reader.getAttributeCount();
                        case "getAttributeValue":
                            return args.length == 1 ? reader.getAttributeValue((Integer) args[0])
                                    : reader.getAttributeValue((String) args[0], (String) args[1]);
                        case "getDepth":
                            return depth[0];
                        case "getName":
                            return reader.getLocalName();
                        case "nextToken":
                            try {
                                switch (reader.next()) {
                                    case XMLStreamConstants.START_ELEMENT:
                                        depth[0]++;
                                        return XmlPullParser.START_TAG;
                                    case XMLStreamConstants.END_ELEMENT:
                                        depth[0]--;
                                        return XmlPullParser.END_TAG;
                                    case XMLStreamConstants.DTD:
                                        return XmlPullParser.DOCDECL;
                                    case XMLStreamConstants.END_DOCUMENT:
                                        return XmlPullParser.END_DOCUMENT;
                                    default:
                                        return XmlPullParser.TEXT;
                                }
                            } catch (XMLStreamException failure) {
                                throw new XmlPullParserException("Malformed input");
                            }
                        default:
                            throw new AssertionError(method.getName());
                    }
                });
        try {
            return IconPackMapping.parse(parser, ids);
        } finally {
            reader.close();
        }
    }
}
