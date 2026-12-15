package org.mimikko.launcher;

import org.junit.Test;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNull;

public final class GuideNavArtworkTest {
    @Test public void onlyPagesWithRecoveredNonAgreementArtAreMapped() {
        String[] expected = {
                "null/NEXT", "null/null", "BACK/NEXT", "BACK/NEXT", "BACK/NEXT", "BACK/NEXT",
                "CONFIRM_BACK/CONFIRM_NEXT", "null/null"
        };
        GuidePresenter.Page[] pages = GuidePresenter.Page.values();
        assertEquals(expected.length, pages.length);
        for (int i = 0; i < pages.length; i++) {
            assertEquals(pages[i].name(), expected[i], GuideNavArtwork.label(pages[i], true)
                    + "/" + GuideNavArtwork.label(pages[i], false));
        }
        assertNull(GuideNavArtwork.label(GuidePresenter.Page.AGREEMENT, false));
    }

    @Test public void mirroredSlotsKeepTheirOriginalGap() {
        assertEquals(10, GuideNavArtwork.labelLeft(true) - GuideNavArtwork.arrowLeft(true)
                - GuideNavArtwork.ARROW, 0);
        assertEquals(10, GuideNavArtwork.arrowLeft(false) - GuideNavArtwork.labelLeft(false)
                - GuideNavArtwork.LABEL_WIDTH, 0);
        assertEquals(17, GuideNavArtwork.LABEL_HEIGHT, 0);
    }
}
