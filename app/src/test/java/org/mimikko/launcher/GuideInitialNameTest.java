package org.mimikko.launcher;

import static org.junit.Assert.*;

import org.junit.Test;
import org.w3c.dom.NodeList;

import java.io.File;
import java.util.ArrayList;
import java.util.GregorianCalendar;
import java.util.List;

import javax.xml.parsers.DocumentBuilderFactory;

public final class GuideInitialNameTest {
    // Read the actual source resource; this is not a test of Android locale selection.
    private String initialName() throws Exception {
        File source = new File("src/main/res/values-zh-rCN/strings.xml");
        DocumentBuilderFactory parser = DocumentBuilderFactory.newInstance();
        parser.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
        NodeList strings = parser.newDocumentBuilder().parse(source).getElementsByTagName("string");
        for (int i = 0; i < strings.getLength(); i++) {
            if ("guide_initial_name".equals(strings.item(i).getAttributes().getNamedItem("name").getNodeValue())) {
                return strings.item(i).getTextContent();
            }
        }
        throw new AssertionError("Missing zh-CN guide_initial_name");
    }

    @Test public void freshNameCanBeAcceptedOrReplacedBeforeTheDelayedSave() throws Exception {
        String initial = initialName();
        assertEquals("兽耳桌面", initial);
        for (String input : new String[]{initial, "小狐狸", "12345678"}) {
            GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2024, 1, 29), initial);
            List<String> writes = new ArrayList<>();
            GuidePresenter.Profile store = (name, career, date) -> writes.add(name);
            for (int i = 0; i < 4; i++) guide.next("", false, 0);
            assertEquals(GuidePresenter.Page.NAME, guide.page());
            assertEquals(initial, GuidePresenter.fieldValue(guide.name()));
            guide.next(input, false, 0);
            assertTrue(guide.back());
            assertEquals(input, guide.name());
            guide.next(input, false, 0);
            guide.select(false);
            guide.next("", false, 0);
            assertEquals(GuidePresenter.Page.CONFIRM, guide.page());
            assertEquals(input, guide.name());
            guide.next("", false, 0);
            assertFalse(guide.finish(4999, store));
            assertTrue(writes.isEmpty());
            assertTrue(guide.finish(5000, store));
            assertEquals(java.util.Collections.singletonList(input), writes);
        }
    }
}
