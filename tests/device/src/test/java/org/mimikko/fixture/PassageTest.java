package org.mimikko.fixture;

import org.junit.Test;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNull;

public final class PassageTest {
    private static final String MIST = "The hill slipped into a cloud and came out wearing a pine needle.";
    private static final String TIDE = "末班船走了。月亮得以独占一小会儿海湾。";

    @Test public void acceptsExactPassageWithOrWithoutPlainCopy() {
        assertEquals(MIST, Passage.match(MIST, 1, false, null));
        assertEquals(TIDE, Passage.match(TIDE, 1, true, TIDE));
    }

    @Test public void rejectsMissingOrAdditionalData() {
        assertNull(Passage.match(null, 1, false, null));
        assertNull(Passage.match(MIST, 2, false, null));
        assertNull(Passage.match(MIST + " ", 1, false, null));
        assertNull(Passage.match("unrelated", 1, true, "unrelated"));
    }

    @Test public void rejectsInvalidOrDifferentClipEvenIfBothAreKnown() {
        assertNull(Passage.match(MIST, 1, true, null));
        assertNull(Passage.match(MIST, 1, true, TIDE));
    }
}
