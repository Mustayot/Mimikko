package com.android.launcher3;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicInteger;

import org.junit.*;
import org.junit.rules.TemporaryFolder;

import static com.android.launcher3.HiddenAppSession.Outcome.*;
import static com.android.launcher3.HiddenAppSession.State.*;
import static org.junit.Assert.*;

public class HiddenAppSessionTest {
    @Rule public TemporaryFolder files = new TemporaryFolder();
    private Path path;
    private HiddenAppCredential.Store store;
    private HiddenAppSession session;

    @Before public void init() {
        path = files.getRoot().toPath().resolve("auth");
        store = new HiddenAppCredential.Store(path);
        session = new HiddenAppSession(store);
    }

    private HiddenAppSession.Outcome enter(String code) {
        char[] input = code.toCharArray();
        HiddenAppSession.Outcome result = session.submit(input);
        for (char c : input) assertEquals(0, c);
        return result;
    }

    private void enroll() {
        assertEquals(CONTINUE, enter("125"));
        assertEquals(UPDATED, enter("125"));
        assertEquals(UNLOCK, session.state());
    }

    private void denied() {
        assertFalse(session.withUnlocked(() -> fail("Protected operation escaped the gate")));
    }

    @Test public void noRevealLaunchOrModificationBeforeAuthenticating() {
        assertEquals(SETUP, session.state());
        denied();
        assertEquals(REJECTED, enter("12"));
        assertEquals(REJECTED, enter("121"));
        assertEquals(CONTINUE, enter("125"));
        denied();
        assertEquals(REJECTED, enter("126"));
        denied();
        assertFalse(Files.exists(path));
        enroll();
        denied();
        assertEquals(REJECTED, enter("159"));
        denied();
        assertEquals(UNLOCKED, enter("125"));
        AtomicInteger operations = new AtomicInteger();
        for (int i = 0; i < 3; i++) assertTrue(session.withUnlocked(operations::incrementAndGet));
        assertEquals(3, operations.get());
        session.close();
        denied();
        assertEquals(HiddenAppSession.Outcome.UNAVAILABLE, enter("125"));
    }

    @Test public void oldSecretNeededForChangesAndCanceledSetupKeepsIt() throws Exception {
        enroll();
        byte[] before = Files.readAllBytes(path);
        session.change();
        denied();
        assertEquals(REJECTED, enter("159"));
        assertEquals(VERIFY_CHANGE, session.state());
        denied();
        assertEquals(CONTINUE, enter("125"));
        assertEquals(SETUP, session.state());
        assertEquals(HiddenAppCredential.Mode.GESTURE, session.mode());
        assertEquals(CONTINUE, enter("258"));
        session.cancelChange();
        assertEquals(UNLOCK, session.state());
        assertArrayEquals(before, Files.readAllBytes(path));
        assertEquals(UNLOCKED, enter("125"));
    }

    @Test public void switchingTypeChecksOldSecretAndSurvivesReopen() throws Exception {
        enroll();
        byte[] before = Files.readAllBytes(path);
        session.toggleMode();
        assertEquals(VERIFY_SWITCH, session.state());
        assertEquals(REJECTED, enter("152"));
        assertEquals(UNLOCK, session.state());
        assertEquals(HiddenAppCredential.Mode.GESTURE, session.mode());
        denied();
        assertArrayEquals(before, Files.readAllBytes(path));
        // The next valid attempt opens the original mode, not the abandoned switch.
        assertEquals(UNLOCKED, enter("125"));
        assertArrayEquals(before, Files.readAllBytes(path));
        session.close();
        session = new HiddenAppSession(store);
        session.toggleMode();
        assertEquals(CONTINUE, enter("125"));
        assertEquals(HiddenAppCredential.Mode.PIN, session.mode());
        assertEquals(REJECTED, enter("389"));
        assertEquals(CONTINUE, enter("3891"));
        assertArrayEquals(before, Files.readAllBytes(path));
        assertEquals(UPDATED, enter("3891"));
        denied();
        assertFalse(Arrays.equals(before, Files.readAllBytes(path)));
        session = new HiddenAppSession(store);
        assertEquals(UNLOCK, session.state());
        assertEquals(HiddenAppCredential.Mode.PIN, session.mode());
        assertEquals(REJECTED, enter("125"));
        assertEquals(UNLOCKED, enter("3891"));
    }

    @Test public void badFileDoesNotReEnrollOrReveal() throws Exception {
        byte[] broken = {1, 0, 4};
        Files.write(path, broken);
        session = new HiddenAppSession(store);
        assertEquals(HiddenAppSession.State.UNAVAILABLE, session.state());
        assertEquals(HiddenAppSession.Outcome.UNAVAILABLE, enter("125"));
        denied();
        assertArrayEquals(broken, Files.readAllBytes(path));
    }

    @Test public void staleGrantAndRacingEnrollmentDoNotOperateOrOverwrite() {
        HiddenAppSession stale = new HiddenAppSession(store);
        assertEquals(CONTINUE, stale.submit("369".toCharArray()));
        enroll();
        assertEquals(HiddenAppSession.Outcome.UNAVAILABLE, stale.submit("369".toCharArray()));
        assertEquals(UNLOCKED, enter("125"));

        HiddenAppSession replacer = new HiddenAppSession(store);
        replacer.change();
        assertEquals(CONTINUE, replacer.submit("125".toCharArray()));
        assertEquals(CONTINUE, replacer.submit("159".toCharArray()));
        assertEquals(UPDATED, replacer.submit("159".toCharArray()));
        denied();
        assertEquals(REJECTED, enter("125"));
        assertEquals(UNLOCKED, enter("159"));
    }

    @Test public void sparseAndDensePatternsEnrollAndUnlockAsTheSameCredential() {
        assertEquals(CONTINUE, enter("19"));
        assertEquals(UPDATED, enter("159"));
        denied();
        assertEquals(UNLOCKED, enter("19"));
        assertTrue(session.withUnlocked(() -> {}));
    }

}
