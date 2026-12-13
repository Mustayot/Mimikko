package org.mimikko.launcher.planner;

/** Only alarms and scheduled events own reminders. The next due time is an absolute instant. */
final class Reminder {
    enum Kind { NOTE, TODO, EVENT, ALARM }
    enum State { LOCAL, WAITING, REQUESTED, BLOCKED, CONSUMED, DONE }

    final long id, version, due;
    final String text;
    final Kind kind;
    final State state;
    final Roster.Template template; // null for ordinary journal entries and existing v1 rows
    final int week;
    final long snoozeUntil; // 0 means the ordinary due instant is in use
    final boolean alertOpen; // authorizes the actions on this generation, not proof of delivery

    Reminder(long id, long version, Kind kind, String text, long due, State state) {
        this(id, version, kind, text, due, state, null, 0);
    }

    Reminder(long id, long version, Kind kind, String text, long due, State state,
            Roster.Template template, int week) {
        this(id, version, kind, text, due, state, template, week, 0, false);
    }

    Reminder(long id, long version, Kind kind, String text, long due, State state,
            Roster.Template template, int week, long snoozeUntil, boolean alertOpen) {
        if ((week & ~Recurrence.EVERY_DAY) != 0) throw new IllegalArgumentException();
        if (template == null) {
            if (week != 0) throw new IllegalArgumentException();
        } else if (kind != Kind.EVENT || !template.accepts(week)) {
            throw new IllegalArgumentException();
        }
        this.template = template;
        this.week = week;
        this.id = id;
        this.version = version;
        this.kind = kind;
        this.text = text;
        this.due = due;
        this.state = state;
        this.snoozeUntil = snoozeUntil;
        this.alertOpen = alertOpen;
        if (snoozeUntil < 0 || (snoozeUntil != 0 && (alertOpen || !pending()))
                || (alertOpen && (!timed(kind) || (week == 0 ? state != State.CONSUMED : !pending())))) {
            throw new IllegalArgumentException();
        }
    }

    static boolean timed(Kind kind) {
        return kind == Kind.EVENT || kind == Kind.ALARM;
    }

    boolean pending() {
        return timed(kind) && (state == State.WAITING || state == State.REQUESTED || state == State.BLOCKED);
    }

    long deliveryTime() {
        return snoozeUntil == 0 ? due : snoozeUntil;
    }

    boolean claimable(long generation, long now) {
        return generation == version && pending() && state != State.BLOCKED && deliveryTime() <= now;
    }
}
