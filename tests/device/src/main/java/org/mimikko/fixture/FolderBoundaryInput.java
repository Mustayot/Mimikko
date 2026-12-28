package org.mimikko.fixture;

import android.app.Activity;
import android.app.Instrumentation;
import android.app.UiAutomation;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.InputDevice;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;

/** Candidate-only P3 input prototype; no device setup, package changes, or data reads. */
public final class FolderBoundaryInput extends Instrumentation {
    private static final String OWNER = "org.mimikko.launcher";
    private static final String FOLDER = OWNER + ":id/folder_content";
    private static final String TITLE = OWNER + ":id/folder_name";
    private static final String EXPECTED_TITLE = "OfflinePageCheck";
    private static final String RANK_NINE = "AC Fixture 09";
    private static final String RANK_TEN = "AC Fixture 10";

    private UiAutomation automation;
    private boolean cancel;
    private int window;
    private int currentX;
    private int currentY;

    @Override public void onCreate(Bundle args) {
        super.onCreate(args);
        cancel = "cancel".equals(args.getString("terminal"));
        if (!cancel && !"commit".equals(args.getString("terminal"))) {
            finish(Activity.RESULT_CANCELED, outcome("blocked-terminal"));
            return;
        }
        start();
    }

    @Override public void onStart() {
        try {
            automation = getUiAutomation(UiAutomation.FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES);
            gesture();
            finish(Activity.RESULT_OK, outcome(cancel ? "hover-observed-cancel" : "hover-observed-commit"));
        } catch (RuntimeException blocked) {
            finish(Activity.RESULT_CANCELED, outcome("blocked-owner-or-motion"));
        }
    }

    private static Bundle outcome(String value) {
        Bundle result = new Bundle();
        result.putString("folder_boundary", value);
        return result;
    }

    private void gesture() {
        AccessibilityNodeInfo root = automation.getRootInActiveWindow();
        need(root != null && OWNER.contentEquals(root.getPackageName()));
        window = root.getWindowId();
        Rect extent = openFolder();
        Rect home = leaf(RANK_NINE, extent);
        need(home != null && leaf(RANK_TEN, extent) == null && extent.width() >= 150);
        int x = home.centerX();
        final int y = home.centerY();
        final int edge = extent.right - Math.max(8, extent.width() / 48);
        final long down = SystemClock.uptimeMillis();
        boolean began = false;
        boolean terminal = false;
        try {
            send(down, MotionEvent.ACTION_DOWN, x, y);
            began = true;
            SystemClock.sleep(ViewConfiguration.getLongPressTimeout() + 180L);
            move(down, x, y, edge, y);
            x = edge;
            long deadline = SystemClock.uptimeMillis() + 2400L;
            Rect destination = null;
            Rect prior = null;
            do {
                SystemClock.sleep(80L);
                Rect visible = leaf(RANK_TEN, openFolder());
                if (visible != null && visible.equals(prior)) {
                    destination = visible;
                    break;
                }
                prior = visible;
            } while (SystemClock.uptimeMillis() < deadline);
            need(destination != null && extent.contains(destination));
            final int toX = destination.centerX();
            final int toY = destination.centerY();
            move(down, x, y, toX, toY);
            SystemClock.sleep(340L);
            send(down, cancel ? MotionEvent.ACTION_CANCEL : MotionEvent.ACTION_UP, toX, toY);
            terminal = true;
        } finally {
            // Never commit unobserved or interrupted input.
            if (began && !terminal && ownsWindow()) {
                send(down, MotionEvent.ACTION_CANCEL, currentX, currentY);
            }
        }
    }

    private boolean ownsWindow() {
        AccessibilityNodeInfo root = automation.getRootInActiveWindow();
        return root != null && OWNER.contentEquals(root.getPackageName()) && root.getWindowId() == window;
    }

    private AccessibilityNodeInfo ownedRoot() {
        AccessibilityNodeInfo root = automation.getRootInActiveWindow();
        need(root != null && OWNER.contentEquals(root.getPackageName()) && root.getWindowId() == window);
        return root;
    }

    private Rect openFolder() {
        AccessibilityNodeInfo root = ownedRoot();
        java.util.List<AccessibilityNodeInfo> titles = root.findAccessibilityNodeInfosByViewId(TITLE);
        java.util.List<AccessibilityNodeInfo> folders = root.findAccessibilityNodeInfosByViewId(FOLDER);
        need(titles.size() == 1 && folders.size() == 1
                && EXPECTED_TITLE.contentEquals(titles.get(0).getText()));
        return screen(folders.get(0));
    }

    private Rect leaf(String label, Rect extent) {
        AccessibilityNodeInfo root = ownedRoot();
        java.util.List<AccessibilityNodeInfo> folders = root.findAccessibilityNodeInfosByViewId(FOLDER);
        need(folders.size() == 1);
        Rect match = null;
        for (AccessibilityNodeInfo child : folders.get(0).findAccessibilityNodeInfosByText(label)) {
            if (!label.contentEquals(child.getText()) || !child.isVisibleToUser()
                    || !OWNER.contentEquals(child.getPackageName())) continue;
            Rect bounds = screen(child);
            if (bounds.isEmpty() || !extent.contains(bounds)) continue;
            need(match == null);
            match = bounds;
        }
        return match;
    }

    private static Rect screen(AccessibilityNodeInfo view) {
        Rect rect = new Rect();
        view.getBoundsInScreen(rect);
        return rect;
    }

    private void move(long down, int x, int y, int tx, int ty) {
        for (int step = 1; step <= 6; step++) {
            SystemClock.sleep(38L);
            send(down, MotionEvent.ACTION_MOVE, x + (tx - x) * step / 6, y + (ty - y) * step / 6);
        }
    }

    private void send(long down, int action, int x, int y) {
        need(ownsWindow());
        long now = SystemClock.uptimeMillis();
        MotionEvent event = MotionEvent.obtain(down, now, action, x, y, 0);
        try {
            event.setSource(InputDevice.SOURCE_TOUCHSCREEN);
            need(automation.injectInputEvent(event, true));
            currentX = x;
            currentY = y;
        } finally {
            event.recycle();
        }
    }

    private static void need(boolean value) {
        if (!value) throw new IllegalStateException();
    }
}
