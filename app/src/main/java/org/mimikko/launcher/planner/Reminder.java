package org.mimikko.launcher.planner;

/** Only alarms and scheduled events own one-shot reminders. Times are absolute instants. */
final class Reminder {
    enum Kind { NOTE, TODO, EVENT, ALARM }
    enum State { LOCAL, WAITING, REQUESTED, BLOCKED, CONSUMED, DONE }

    final long id, version, due;
    final String text;
    final Kind kind;
    final State state;

    Reminder(long id, long version, Kind kind, String text, long due, State state) {
        this.id = id;
        this.version = version;
        this.kind = kind;
        this.text = text;
        this.due = due;
        this.state = state;
    }

    static boolean timed(Kind kind) {
        return kind == Kind.EVENT || kind == Kind.ALARM;
    }

    boolean pending() {
        return timed(kind) && (state == State.WAITING || state == State.REQUESTED || state == State.BLOCKED);
    }

    boolean claimable(long generation, long now) {
        return generation == version && pending() && state != State.BLOCKED && due <= now;
    }
}
