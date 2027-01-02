package org.mimikko.launcher.planner;

import org.junit.Test;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;

import static org.junit.Assert.*;

public final class ScheduleDraftTest {
    private static final ZoneId PARIS = ZoneId.of("Europe/Paris");
    private static final ZonedDateTime START = ZonedDateTime.of(2026, 3, 28, 10, 0, 0, 0, PARIS);

    @Test public void fixedTemplateRetainsItsStoredLabelAndDateOrRepeatMode() {
        ScheduleDraft daily = new ScheduleDraft(Roster.Template.BREAKFAST, "Saved breakfast", START,
                Recurrence.EVERY_DAY);
        assertFalse(daily.editableTitle());
        daily.repeat(false);
        assertTrue(daily.weekly());
        ScheduleDraft.Submit run = daily.submit("wrong title", Recurrence.WORK_DAYS, START);
        assertEquals("Saved breakfast", run.label);
        assertEquals(Recurrence.WORK_DAYS, run.weekdays);

        ScheduleDraft appointment = new ScheduleDraft(Roster.Template.DATE, "Meeting", START.plusDays(1), 0);
        appointment.repeat(true);
        assertFalse(appointment.weekly());
        assertEquals(0, appointment.submit("", Recurrence.EVERY_DAY, START).weekdays);
    }

    @Test public void flexibleModeKeepsCivilFieldsIndependentOfWeekdays() {
        ScheduleDraft form = new ScheduleDraft(Roster.Template.CUSTOM, "", START, Recurrence.EVERY_DAY);
        form.setDate(LocalDate.of(2026, 4, 3));
        form.setTime(LocalTime.of(14, 10, 21));
        form.repeat(false);
        ScheduleDraft.Submit one = form.submit(" custom ", Recurrence.WORK_DAYS, START);
        assertEquals(" custom ", one.label);
        assertEquals(0, one.weekdays);
        assertEquals(ZonedDateTime.of(2026, 4, 3, 14, 10, 0, 0, PARIS).toInstant().toEpochMilli(),
                one.time);
        form.repeat(true);
        assertEquals(Recurrence.WORK_DAYS, form.submit("custom", Recurrence.WORK_DAYS, START).weekdays);
        form.repeat(false);
        assertEquals(one.time, form.submit("custom", 0, START).time);
    }

    @Test public void onlyTypedCustomAcceptsAndPreservesAnAuthoredEmptyOrPaddedDocument() {
        ZonedDateTime due = START.plusDays(2);
        ScheduleDraft custom = new ScheduleDraft(Roster.Template.CUSTOM, "Preset", due,
                Recurrence.EVERY_DAY);
        ScheduleDraft generic = new ScheduleDraft(null, "", due, 0);
        for (String document : new String[]{"", "  ", "  hi  ", "Preset"}) {
            custom.repeat(true);
            assertEquals(document, custom.submit(document, Recurrence.EVERY_DAY, START).label);
            custom.repeat(false);
            assertEquals(document, custom.submit(document, 0, START).label);
            ScheduleDraft reopened = new ScheduleDraft(Roster.Template.CUSTOM, document, due, 0);
            assertEquals(document, reopened.initialLabel);
            assertEquals(document, reopened.submit(document, 0, START).label);
            if (document.trim().isEmpty()) {
                assertEquals(ScheduleDraft.Problem.TITLE, assertThrows(ScheduleDraft.Invalid.class,
                        () -> generic.submit(document, 0, START)).problem);
            } else {
                assertEquals(document.trim(), generic.submit(document, 0, START).label);
            }
        }
        assertEquals(ScheduleDraft.Problem.TITLE, assertThrows(ScheduleDraft.Invalid.class,
                () -> custom.submit(null, 0, START)).problem);
    }

    @Test public void customTitleUsesOriginalLimitWithoutDroppingLongerStoredTitle() {
        ScheduleDraft fresh = new ScheduleDraft(Roster.Template.CUSTOM, "", START, Recurrence.EVERY_DAY);
        assertEquals(10, fresh.titleLimit());
        assertEquals(ScheduleDraft.Problem.TITLE, assertThrows(ScheduleDraft.Invalid.class,
                () -> fresh.submit(" 1234567890", Recurrence.EVERY_DAY, START)).problem);
        String old = "Previously longer";
        ScheduleDraft retained = new ScheduleDraft(Roster.Template.CUSTOM, old, START, Recurrence.EVERY_DAY);
        assertEquals(old.length(), retained.titleLimit());
        assertEquals(old, retained.submit(old, Recurrence.EVERY_DAY, START).label);
    }

    @Test public void rejectsEmptyTextPastOnceAndInvalidRepeatInTheRetainedForm() {
        ScheduleDraft once = new ScheduleDraft(null, "", START.minusDays(1), 0);
        assertEquals(ScheduleDraft.Problem.TITLE,
                assertThrows(ScheduleDraft.Invalid.class, () -> once.submit("  ", 0, START)).problem);
        assertEquals(ScheduleDraft.Problem.PAST,
                assertThrows(ScheduleDraft.Invalid.class, () -> once.submit("Text", 0, START)).problem);
        once.setDate(START.toLocalDate().plusDays(1));
        assertEquals(0, once.submit("Text", Recurrence.WORK_DAYS, START).weekdays);

        ScheduleDraft repeating = new ScheduleDraft(Roster.Template.CUSTOM, "", START, Recurrence.EVERY_DAY);
        for (int unsupported : new int[]{0, 2, Recurrence.EVERY_DAY | 8}) {
            assertEquals(ScheduleDraft.Problem.WEEK, assertThrows(ScheduleDraft.Invalid.class,
                    () -> repeating.submit("Text", unsupported, START)).problem);
        }
    }

    @Test public void nonexistentOneOffTimeIsRejectedWhileWeeklyAnchorKeepsTheRequestedHour() {
        ZonedDateTime transition = START.plusDays(1);
        ScheduleDraft once = new ScheduleDraft(null, "", START, 0);
        once.setDate(transition.toLocalDate());
        once.setTime(LocalTime.of(2, 30));
        assertEquals(ScheduleDraft.Problem.CLOCK,
                assertThrows(ScheduleDraft.Invalid.class, () -> once.submit("Gap", 0, START)).problem);

        ScheduleDraft weekly = new ScheduleDraft(Roster.Template.CUSTOM, "", START, Recurrence.EVERY_DAY);
        weekly.setTime(LocalTime.of(2, 30));
        ScheduleDraft.Submit selected = weekly.submit("Weekly", Recurrence.EVERY_DAY, transition);
        assertEquals(LocalTime.of(2, 30), Instant.ofEpochMilli(selected.time).atZone(PARIS).toLocalTime());
    }

    @Test public void editingAnAmbiguousWallTimeUsesTheSavedOccurrenceWhenStillValid() {
        ZonedDateTime early = ZonedDateTime.of(2026, 10, 25, 2, 30, 0, 0, PARIS).withEarlierOffsetAtOverlap();
        ZonedDateTime late = early.withLaterOffsetAtOverlap();
        for (ZonedDateTime stored : new ZonedDateTime[]{early, late}) {
            ScheduleDraft editor = new ScheduleDraft(null, "Existing", stored, 0);
            assertEquals(stored.toInstant().toEpochMilli(),
                    editor.submit("Existing", 0, stored.minusDays(1)).time);
        }
    }
}
