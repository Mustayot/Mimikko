package org.mimikko.launcher.companion;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;

/** Short-lived text on exactly one installed Board while its matching role remains attached. */
final class ClassicBoardConversation {
    private static final int MAX_LINES = 32;
    private static final int MAX_LINE_LENGTH = 2048;
    private static final long RESTORE_IDLE_AFTER_ACTION_MS = 1500;

    static final class Line {
        final String text;
        final String icon;
        final long wallTime;
        final long deadline;

        Line(String text, String icon, long wallTime, long deadline) {
            this.text = text;
            this.icon = icon;
            this.wallTime = wallTime;
            this.deadline = deadline;
        }
    }

    private final ArrayDeque<Line> recent = new ArrayDeque<>();
    private Object roleOwner;
    private Object mountOwner;
    private Line current;

    void bind(Object role, Object mount) {
        if (role == roleOwner && mount == mountOwner) return;
        roleOwner = role;
        mountOwner = mount;
        current = null;
        recent.clear();
    }

    boolean owns(Object role, Object mount) {
        return role != null && role == roleOwner && mount != null && mount == mountOwner;
    }

    boolean offer(Object role, Object mount, String text, String icon, int duration,
            long now, long wallTime) {
        if (!owns(role, mount) || text == null || text.isEmpty() || text.length() > MAX_LINE_LENGTH
                || duration < 0 || now < 0 || now > Long.MAX_VALUE - duration - RESTORE_IDLE_AFTER_ACTION_MS) {
            return false;
        }
        current = new Line(text, icon, wallTime, now + duration + RESTORE_IDLE_AFTER_ACTION_MS);
        if (recent.size() == MAX_LINES) recent.removeLast();
        recent.addFirst(current);
        return true;
    }

    Line current(Object role, Object mount, long now) {
        return owns(role, mount) && current != null && now < current.deadline ? current : null;
    }

    List<Line> recent(Object role, Object mount) {
        return owns(role, mount) ? new ArrayList<>(recent) : new ArrayList<>();
    }
}
