package com.android.launcher3;

import org.junit.Test;

import static com.android.launcher3.PhotoSession.Request.CAMERA;
import static com.android.launcher3.PhotoSession.Request.COPY;
import static com.android.launcher3.PhotoSession.Request.PICK;
import static org.junit.Assert.*;

public final class PhotoSessionTest {
    private static PhotoSession<Object, String> withImage(Object image, String source) {
        PhotoSession<Object, String> owner = new PhotoSession<>();
        assertTrue(owner.confirm(owner.stage(image, source)));
        return owner;
    }

    @Test public void passOnlyOneConsistentUriFromSingleSelection() {
        assertEquals("uriA", PhotoSession.singleSource("uriA", 0, null));
        assertEquals("uriA", PhotoSession.singleSource(null, 1, "uriA"));
        assertEquals("uriA", PhotoSession.singleSource("uriA", 1, "uriA"));
        for (int count : new int[]{-1, 2, 3}) {
            assertThrows(IllegalArgumentException.class, () -> PhotoSession.singleSource("uriA", count, "uriA"));
        }
        assertThrows(IllegalArgumentException.class, () -> PhotoSession.singleSource("uriA", 1, "uriB"));
        assertThrows(IllegalArgumentException.class, () -> PhotoSession.singleSource("uriA", 1, null));
        assertThrows(RuntimeException.class, () -> PhotoSession.singleSource(null, 0, null));
    }

    @Test public void cancelGalleryLeavesPreviouslyEditedPhotoIntact() {
        Object original = new Object(), trimmed = new Object(), filtered = new Object();
        PhotoSession<Object, String> owner = withImage(original, "uriA");
        assertTrue(owner.crop(original, trimmed));
        assertTrue(owner.filter(trimmed, filtered));
        PhotoSession.Selection<Object, String> staged = owner.stage(new Object(), "uriB");
        assertSame(filtered, owner.shown());
        assertFalse(owner.begin(COPY));
        owner.cancel(staged);
        assertSame(filtered, owner.shown());
        owner.reset();
        assertSame(original, owner.shown());
    }

    @Test public void onlyTheCurrentPreviewCanReplaceTheEditor() {
        PhotoSession<Object, String> owner = new PhotoSession<>();
        Object first = new Object(), next = new Object();
        PhotoSession.Selection<Object, String> stale = owner.stage(first, "uriA");
        owner.cancel(stale);
        assertNull(owner.shown());
        PhotoSession.Selection<Object, String> current = owner.stage(next, "uriB");
        assertFalse(owner.confirm(stale));
        owner.cancel(stale);
        assertTrue(owner.confirm(current));
        assertSame(next, owner.shown());
        assertSame(next, owner.base());
        assertFalse(owner.confirm(current));
    }

    @Test public void callbackMustBelongToTheOneInFlightKind() {
        PhotoSession<Object, String> owner = new PhotoSession<>();
        assertTrue(owner.begin(CAMERA));
        assertFalse(owner.begin(PICK));
        assertNull(owner.finish(PICK.code));
        assertNull(owner.stage(new Object(), "late"));
        assertEquals(CAMERA.code, owner.pendingCode());
        assertEquals(CAMERA, owner.finish(CAMERA.code).request);
        assertNull(owner.finish(CAMERA.code));
        assertTrue(owner.available());
    }

    @Test public void exportOwnsConfirmedPreviewAndOriginalInputButNotAcrossRecreation() {
        Object first = new Object(), altered = new Object();
        PhotoSession<Object, String> owner = withImage(first, "input");
        assertTrue(owner.filter(first, altered));
        assertTrue(owner.begin(COPY));
        assertFalse(owner.filter(first, new Object()));
        assertNull(owner.finish(CAMERA.code));
        PhotoSession.Handoff<Object, String> handoff = owner.finish(COPY.code);
        assertEquals("input", handoff.copy.source);
        assertSame(altered, handoff.copy.image);

        PhotoSession<Object, String> replacement = new PhotoSession<>();
        replacement.restorePending(COPY.code);
        replacement.restorePending(PICK.code);
        assertEquals(COPY.code, replacement.pendingCode());
        assertNull(replacement.finish(COPY.code).copy);
        assertNull(replacement.shown());
        assertFalse(replacement.begin(COPY));
    }

    @Test public void lateEditResultCannotChangeAnotherConfirmedImage() {
        Object first = new Object(), next = new Object();
        PhotoSession<Object, String> owner = withImage(first, "doc");
        assertTrue(owner.confirm(owner.stage(next, null))); // Private camera pixels, not an input grant.
        assertFalse(owner.crop(first, new Object()));
        assertFalse(owner.filter(first, new Object()));
        assertSame(next, owner.shown());
        assertTrue(owner.begin(COPY));
        assertNull(owner.finish(COPY.code).copy.source);
    }
}
