package org.mimikko.launcher;

import static org.junit.Assert.*;

import org.junit.Test;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import java.io.File;
import java.util.ArrayList;
import java.util.GregorianCalendar;
import java.util.List;

import javax.xml.parsers.DocumentBuilderFactory;

public final class GuideInitialNameTest {
    // Read the actual source resources; this is not a test of Android locale selection.
    private static final File RES = new File("src/main/res");
    private static final String NAME = "guide_initial_name";

    private static List<String> initialNames(File source) throws Exception {
        DocumentBuilderFactory parser = DocumentBuilderFactory.newInstance();
        parser.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
        NodeList children = parser.newDocumentBuilder().parse(source)
                .getDocumentElement().getChildNodes();
        List<String> names = new ArrayList<>();
        for (int i = 0; i < children.getLength(); i++) {
            Node node = children.item(i);
            if (!(node instanceof Element)) continue;
            Element child = (Element) node;
            boolean string = "string".equals(child.getTagName())
                    || ("item".equals(child.getTagName())
                            && "string".equals(child.getAttribute("type")));
            if (string && NAME.equals(child.getAttribute("name"))) names.add(child.getTextContent());
        }
        return names;
    }

    @Test public void seedUsesTheOnlyUnqualifiedOriginalName() throws Exception {
        assertEquals(java.util.Collections.singletonList("兽耳桌面"),
                initialNames(new File(RES, "values/strings.xml")));
        File[] qualified = RES.listFiles((dir, name) -> name.startsWith("values-"));
        assertNotNull(qualified);
        for (File values : qualified) {
            File[] sources = values.listFiles((dir, name) -> name.endsWith(".xml"));
            assertNotNull(sources);
            for (File source : sources) {
                assertTrue("Unexpected guide seed override in " + source,
                        initialNames(source).isEmpty());
            }
        }
    }

    @Test public void freshNameCanBeAcceptedOrReplacedBeforeTheDelayedSave() throws Exception {
        String initial = initialNames(new File(RES, "values/strings.xml")).get(0);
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
