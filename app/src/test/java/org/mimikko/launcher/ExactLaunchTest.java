package org.mimikko.launcher;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public final class ExactLaunchTest {
    private final List<String> calls = new ArrayList<>();
    private final List<String> targets = new ArrayList<>(Collections.singletonList("work:app/Main"));
    private boolean available = true;
    private RuntimeException race;

    private final ExactLaunch.Host<String, String> host = new ExactLaunch.Host<String, String>() {
        public boolean available(String user) {
            return available;
        }

        public boolean listed(String component, String user) {
            return targets.contains(user + ":" + component);
        }

        public void start(String component, String user) {
            calls.add(user + ":" + component);
            if (race != null) throw race;
        }
    };

    @Test public void dispatchesOnceToSelectedProfile() {
        assertTrue(ExactLaunch.tryStart(host, "app/Main", "work"));
        assertEquals(Collections.singletonList("work:app/Main"), calls);
    }

    @Test public void neverSubstitutesAnotherProfileOrSamePackageAlias() {
        assertFalse(ExactLaunch.tryStart(host, "app/Main", "personal"));
        assertFalse(ExactLaunch.tryStart(host, "app/Other", "work"));
        assertTrue(calls.isEmpty());
    }

    @Test public void removalBetweenTapsPreventsSecondDispatch() {
        assertTrue(ExactLaunch.tryStart(host, "app/Main", "work"));
        targets.clear();
        assertFalse(ExactLaunch.tryStart(host, "app/Main", "work"));
        assertEquals(1, calls.size());
    }

    @Test public void missingIdentityAndQuietProfileCannotDispatch() {
        assertFalse(ExactLaunch.tryStart(host, null, "work"));
        assertFalse(ExactLaunch.tryStart(host, "app/Main", null));
        available = false;
        assertFalse(ExactLaunch.tryStart(host, "app/Main", "work"));
        assertTrue(calls.isEmpty());
    }

    @Test public void profilePermissionLossDoesNotRetryAsAnotherUser() {
        race = new SecurityException();
        assertFalse(ExactLaunch.tryStart(host, "app/Main", "work"));
        assertEquals(Collections.singletonList("work:app/Main"), calls);
    }

    @Test public void componentOrProfileDisappearsAtDispatch() {
        race = new IllegalArgumentException();
        assertFalse(ExactLaunch.tryStart(host, "app/Main", "work"));
        race = new IllegalStateException();
        assertFalse(ExactLaunch.tryStart(host, "app/Main", "work"));
        assertEquals(2, calls.size());
    }
}
