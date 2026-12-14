package org.mimikko.launcher;

import org.junit.Test;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

import static org.junit.Assert.*;

public class HomeEntryTest {
    @Test public void aWorkingPackageMatchNeverStartsTheExplicitActivityToo() {
        List<String> attempts = new ArrayList<>();
        assertTrue(HomeEntry.open(() -> { attempts.add("package"); return true; },
                () -> { attempts.add("explicit"); return true; }));
        assertEquals(Collections.singletonList("package"), attempts);
    }

    @Test public void aMissingPackageMatchGetsOneSuccessfulExplicitFallback() {
        List<String> attempts = new ArrayList<>();
        assertTrue(HomeEntry.open(() -> { attempts.add("package"); return false; },
                () -> { attempts.add("explicit"); return true; }));
        assertEquals(Arrays.asList("package", "explicit"), attempts);
    }

    @Test public void bothMissesReportFailureWithoutReissuingEitherLaunch() {
        List<String> attempts = new ArrayList<>();
        assertFalse(HomeEntry.open(() -> { attempts.add("package"); return false; },
                () -> { attempts.add("explicit"); return false; }));
        assertEquals(Arrays.asList("package", "explicit"), attempts);
    }

    @Test public void unexpectedLaunchFaultDoesNotBecomeAnotherActivityRequest() {
        List<String> attempts = new ArrayList<>();
        assertThrows(IllegalStateException.class,
                () -> HomeEntry.open(() -> { throw new IllegalStateException("unexpected"); },
                        () -> { attempts.add("explicit"); return true; }));
        assertTrue(attempts.isEmpty());
    }
}
