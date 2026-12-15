package com.android.launcher3;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/** L3 ayu.alP order and overpanel paging. A route belongs to one visible panel session. */
final class DesktopBottomPageState {
    static final int COLUMNS = 3;
    static final int PAGE_SIZE = 6;
    static final int TRANSLATE_DP = 24;
    static final int HEIGHT_DP = 200;
    static final int ENTER_MS = 150;
    static final int EXIT_MS = 60;

    enum Action {
        WIDGETS(2), DESKTOP_SETTINGS(3), CHECK_IN(4), HIDDEN_APPS(11), SYSTEM_SETTINGS(8), HELP(0);

        final int sourceId;

        Action(int sourceId) {
            this.sourceId = sourceId;
        }

        boolean supported() {
            return this != HELP;
        }
    }

    private enum Phase { OPEN, EXITING, CLOSED }
    private final List<List<Action>> pages = paginate(Arrays.asList(Action.values()));
    private Phase phase = Phase.OPEN;
    private Action selected;

    static <T> List<List<T>> paginate(List<T> ordered) {
        List<List<T>> pages = new ArrayList<>();
        for (int first = 0; first < ordered.size(); first += PAGE_SIZE) {
            int end = Math.min(first + PAGE_SIZE, ordered.size());
            pages.add(Collections.unmodifiableList(new ArrayList<>(ordered.subList(first, end))));
        }
        return Collections.unmodifiableList(pages);
    }

    List<List<Action>> pages() {
        return pages;
    }

    boolean isOpen() {
        return phase == Phase.OPEN;
    }

    boolean exit(Action action, int page) {
        if (!isOpen()) return false;
        if (action != null && (!action.supported() || page < 0 || page >= pages.size()
                || !pages.get(page).contains(action))) return false;
        phase = Phase.EXITING;
        selected = action;
        return true;
    }

    Action finish() {
        if (phase != Phase.EXITING) return null;
        Action result = selected;
        revoke();
        return result;
    }

    void revoke() {
        selected = null;
        phase = Phase.CLOSED;
    }

    static int enterDelay(int index) {
        return index * 30;
    }

    static int exitDelay(int count, int index) {
        return (count - index) * 15;
    }
}
