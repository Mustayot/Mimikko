"""Exercise exact M217/M219 production row binding in the same private journal path."""
from pathlib import Path
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
A = "{http://schemas.android.com/apk/res/android}"

PROBE = """package org.mimikko.launcher.planner;

import java.time.*;
import java.time.format.*;
import java.util.*;
import java.util.function.*;

class R {
    static class id {
        static final int roster_clock=1, roster_label=2, roster_detail=3, roster_switch=4,
            roster_content=5, roster_repeat=6, roster_doc=7, roster_mark=8;
    }
    static class string { static final int roster_empty=1, roster_due=2, roster_toggle=3, alarm_alert_open=4; }
    static class array { static final int roster_units=1, roster_templates=2; }
    static class layout { static final int roster_row=1; }
}
class View {
    static final int GONE=8, VISIBLE=0;
    int visibility=VISIBLE;
    boolean focusable=true, attached=true, focused=true;
    boolean isAttachedToWindow() { return attached; }
    boolean isShown() { return visibility == VISIBLE; }
    boolean hasWindowFocus() { return focused; }
    final Map<Integer,View> children=new HashMap<>();
    @SuppressWarnings("unchecked") <T extends View> T findViewById(int id) { return (T) children.get(id); }
    void setFocusable(boolean value) { focusable=value; }
    void setVisibility(int value) { visibility=value; }
}
class TextView extends View { String text=""; void setText(String value) { text=value; } }
class ImageView extends View { int image; void setImageResource(int id) { image=id; } }
class CompoundButton extends View {
    interface OnCheckedChangeListener { void onCheckedChanged(CompoundButton v,boolean checked); }
    OnCheckedChangeListener listener;
    void setOnCheckedChangeListener(OnCheckedChangeListener value) { listener=value; }
    void setChecked(boolean value) {}
    String description;
    void setContentDescription(String description) { this.description=description; }
}
class Switch extends CompoundButton {}
class LinearLayout extends View {
    final List<View> rows=new ArrayList<>();
    void addView(View row) { rows.add(row); }
}
class Resources {
    String[] getStringArray(int id) {
        return id==R.array.roster_units ? new String[]{"d","h","m","s"}
                : new String[]{"Morning","Evening","Breakfast","Lunch","Dinner","School","Job",
                               "Work","Homework","Appointment","Custom","Birthday"};
    }
}
class Activity {
    final Resources resources=new Resources();
    boolean isFinishing() { return false; }
    boolean isDestroyed() { return false; }
    Resources getResources() { return resources; }
    Activity getLayoutInflater() { return this; }
    String getString(int id,Object... values) {
        if (id == 99) return "actual scheduler state";
        return values.length==0 ? "" : values[0].toString();
    }
    View inflate(int id,LinearLayout container,boolean attach) {
        if (id!=R.layout.roster_row || attach) throw new AssertionError("invalid row inflation");
        View row=new View();
        row.children.put(R.id.roster_content,new View());
        row.children.put(R.id.roster_switch,new Switch());
        row.children.put(R.id.roster_mark,new ImageView());
        for(int slot : new int[]{R.id.roster_clock,R.id.roster_label,R.id.roster_detail,
                R.id.roster_repeat,R.id.roster_doc}) row.children.put(slot,new TextView());
        for(int slot : new int[]{R.id.roster_mark,R.id.roster_repeat,R.id.roster_doc})
            row.findViewById(slot).setVisibility(View.GONE);
        return row;
    }
}
class PlannerActivity {
    static int stateLabel(Reminder item) { return 99; }
    static String delayLabel(Activity activity,Reminder item) { return "delayed"; }
}
class WeekPicker {
    static String summary(Activity activity,int week) {
        if (week==0) return "Once";
        if (week==Recurrence.EVERY_DAY) return "Every day";
        if (week==Recurrence.WORK_DAYS) return "Workdays";
        return "Chosen weekdays";
    }
}

public final class RosterRowIdentityProbe {
    final Activity activity=new Activity();
    final ZoneId zone=ZoneOffset.UTC;
    final DateTimeFormatter clock=DateTimeFormatter.ofPattern("HH:mm");
    final DateTimeFormatter date=DateTimeFormatter.ISO_LOCAL_DATE;
    List<Reminder> items;
    int[] marks=new int[Roster.Template.values().length];
    Reminder live;
    int rowsVersion;
    boolean active = true;
    Consumer<Reminder> toggle=item -> { throw new AssertionError("Unexpected toggle"); };
    Consumer<Reminder> alert=toggle;
    void closeOpenRow() {}
    String actionLabel;
    void addManagedRow(LinearLayout slot,View row,Reminder item,String label) { live=item; actionLabel=label; slot.addView(row); }
    View text(String label,int size) { return new View(); }
    View button(String label,Runnable click) { return new View(); }

    $ROWS

    static void check(boolean okay,String message) { if (!okay) throw new AssertionError(message); }
    static String text(View row,int slot) { return ((TextView) row.findViewById(slot)).text; }
    static int visibility(View row,int slot) { return row.findViewById(slot).visibility; }

    public static void main(String[] args) {
        RosterRowIdentityProbe probe=new RosterRowIdentityProbe();
        LocalDate day=LocalDate.of(2026,12,21);
        long due=day.atTime(8,15).toInstant(ZoneOffset.UTC).toEpochMilli();
        Reminder custom=new Reminder(19,2,Reminder.Kind.EVENT,"Feed the cat",due,
                Reminder.State.LOCAL,Roster.Template.CUSTOM,Recurrence.WORK_DAYS);
        Reminder fixed=new Reminder(20,1,Reminder.Kind.EVENT,"Appointment",due,
                Reminder.State.LOCAL,Roster.Template.DATE,0);
        Reminder generic=new Reminder(21,1,Reminder.Kind.ALARM,"Original text",due,Reminder.State.LOCAL);
        probe.marks[Roster.Template.CUSTOM.ordinal()]=333;
        probe.marks[Roster.Template.DATE.ordinal()]=444;
        for(String blank:Arrays.asList("","   ")){
            Reminder empty=new Reminder(22,1,Reminder.Kind.EVENT,blank,due,Reminder.State.LOCAL,Roster.Template.CUSTOM,0);
            probe.items=Arrays.asList(empty);
            LinearLayout emptyRows=new LinearLayout();
            probe.rows(emptyRows,null);
            View row=emptyRows.rows.get(0);
            check("Custom".equals(text(row,R.id.roster_label)) && visibility(row,R.id.roster_doc)==View.GONE
                    && "Custom".equals(probe.actionLabel)
                    && "Custom".equals(row.<Switch>findViewById(R.id.roster_switch).description)
                    && blank.equals(empty.text),"blank Custom lost identity or fabricated a document");
        }
        probe.items=Arrays.asList(custom,fixed,generic);
        LinearLayout managed=new LinearLayout();
        probe.rows(managed,null);
        check(managed.rows.size()==3,"managed scope changed");
        View first=managed.rows.get(0);
        check(text(first,R.id.roster_label).equals("Custom"),
                "ordinary roster lost the stored template identity");
        check(text(first,R.id.roster_doc).equals("Feed the cat")
                && text(first,R.id.roster_repeat).equals("Workdays")
                && text(first,R.id.roster_clock).equals("08:15")
                && text(first,R.id.roster_detail).contains("actual scheduler state")
                && ((ImageView)first.findViewById(R.id.roster_mark)).image==333,
                "task type, reminder, recurrence, clock, status and its own artwork must remain distinct");
        check(first.<Switch>findViewById(R.id.roster_switch).listener != null,
                "managed row lost the real switch");
        View second=managed.rows.get(1);
        check(text(second,R.id.roster_label).equals("Appointment")
                && text(second,R.id.roster_repeat).equals("Once")
                && visibility(second,R.id.roster_doc)==View.GONE
                && ((ImageView)second.findViewById(R.id.roster_mark)).image==444,
                "fixed task duplicated the title or borrowed another mark");
        View third=managed.rows.get(2);
        check(probe.live==generic && text(third,R.id.roster_label).equals("Original text")
                && visibility(third,R.id.roster_repeat)==View.GONE
                && visibility(third,R.id.roster_mark)==View.GONE,
                "generic row must retain literal identity without a synthetic template");
        probe.marks=new int[probe.marks.length];
        LinearLayout nextWeek=new LinearLayout();
        probe.rows(nextWeek,day.plusWeeks(1));
        check(nextWeek.rows.size()==1, "calendar retained a single-date or generic task from a different day");
        View readOnly=nextWeek.rows.get(0);
        check(text(readOnly,R.id.roster_label).equals("Custom")
                && text(readOnly,R.id.roster_doc).equals("Feed the cat")
                && text(readOnly,R.id.roster_detail).contains("2026-12-28")
                && visibility(readOnly,R.id.roster_mark)==View.GONE
                && visibility(readOnly,R.id.roster_switch)==View.GONE
                && readOnly.<Switch>findViewById(R.id.roster_switch).listener==null
                && !readOnly.findViewById(R.id.roster_content).focusable,
                "ordinary no-art Calendar must keep the same recurring identity but remain read-only");

        Reminder birthday = new Reminder(22,1,Reminder.Kind.EVENT,"Birthday reminder",due,
                Reminder.State.LOCAL,Roster.Template.BIRTHDAY,0);
        probe.items = Collections.singletonList(birthday);
        int[] switches = {0};
        probe.toggle = item -> {
            check(item == birthday, "Birthday switch changed the requested exact row");
            switches[0]++;
        };
        LinearLayout birthdays = new LinearLayout();
        probe.rows(birthdays, null);
        Switch target = birthdays.rows.get(0).findViewById(R.id.roster_switch);
        target.focused = false;
        target.listener.onCheckedChanged(target, true);
        target.focused = true;
        target.attached = false;
        target.listener.onCheckedChanged(target, true);
        target.attached = true;
        check(switches[0] == 0, "covered and detached Birthday controls dispatched");
        target.listener.onCheckedChanged(target, true);
        check(switches[0] == 1, "current Birthday switch did not dispatch");
        probe.rowsVersion++;
        target.listener.onCheckedChanged(target, true);
        check(switches[0] == 1, "older row dispatch survived list refresh");
        LinearLayout calendarBirthday = new LinearLayout();
        probe.rows(calendarBirthday, day);
        check(calendarBirthday.rows.get(0).<Switch>findViewById(R.id.roster_switch).listener == null,
                "Birthday rearm was exposed in the read-only calendar");

        Reminder regular = new Reminder(28,2,Reminder.Kind.EVENT,"Synthetic regular task",due,
                Reminder.State.REQUESTED,Roster.Template.HOMEWORK,Recurrence.WORK_DAYS);
        probe.items = Collections.singletonList(regular);
        int[] regularSwitches = {0};
        probe.toggle = item -> {
            check(item == regular, "ordinary Repeat switch dispatched the wrong item");
            regularSwitches[0]++;
        };
        LinearLayout regularRows = new LinearLayout();
        probe.rows(regularRows, null);
        Switch plain = regularRows.rows.get(0).findViewById(R.id.roster_switch);
        plain.focused = false;
        plain.listener.onCheckedChanged(plain, false);
        plain.focused = true;
        plain.attached = false;
        plain.listener.onCheckedChanged(plain, false);
        plain.attached = true;
        check(regularSwitches[0] == 0, "covered or detached ordinary Repeat switch dispatched");
        plain.listener.onCheckedChanged(plain, false);
        check(regularSwitches[0] == 1, "live ordinary Repeat switch did not dispatch");
        probe.rowsVersion++;
        plain.listener.onCheckedChanged(plain, false);
        check(regularSwitches[0] == 1, "retired ordinary Repeat switch dispatched");

        Reminder snoozed = new Reminder(29,3,Reminder.Kind.EVENT,"Recurring homework",due,
                Reminder.State.REQUESTED,Roster.Template.HOMEWORK,Recurrence.WORK_DAYS,due - 60000,false);
        probe.items = Collections.singletonList(snoozed);
        probe.toggle = item -> {
            check(item == snoozed, "delayed repeat confirmation borrowed a different row");
            switches[0]++;
        };
        LinearLayout delayed = new LinearLayout();
        probe.rows(delayed, null);
        Switch toggler = delayed.rows.get(0).findViewById(R.id.roster_switch);
        toggler.focused = false;
        toggler.listener.onCheckedChanged(toggler, false);
        toggler.focused = true;
        probe.active = false;
        toggler.listener.onCheckedChanged(toggler, false);
        probe.active = true;
        check(switches[0] == 1, "unowned delayed repeat switch dispatched");
        toggler.listener.onCheckedChanged(toggler, false);
        check(switches[0] == 2, "current delayed repeating switch did not dispatch");
        probe.rowsVersion++;
        toggler.listener.onCheckedChanged(toggler, false);
        check(switches[0] == 2, "retired delayed repeat switch dispatched");
    }
}
"""


class RosterRowIdentityTest(unittest.TestCase):
    def test_shared_rows_keep_type_recurrence_and_reminder_distinct(self):
        source = (APP / "RosterView.java").read_text()
        start = source.index("    private void rows(")
        end = source.index("    private void addManagedRow(")
        with tempfile.TemporaryDirectory() as tmp:
            file = Path(tmp) / "RosterRowIdentityProbe.java"
            file.write_text(PROBE.replace("$ROWS", source[start:end]), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            file, APP / "Reminder.java", APP / "Roster.java", APP / "Recurrence.java"], check=True)
            subprocess.run(["java", "-cp", tmp, "org.mimikko.launcher.planner.RosterRowIdentityProbe"], check=True)

    def test_native_row_keeps_art_inside_edit_target_not_the_switch(self):
        layout = ET.parse(ROOT / "app/src/main/res/layout/roster_row.xml").getroot()
        content = layout.find(f"*[@{A}id='@+id/roster_content']")
        self.assertIsNotNone(content)
        mark = content.find(f".//*[@{A}id='@+id/roster_mark']")
        self.assertIsNotNone(mark)
        self.assertEqual(mark.get(A + "layout_width"), "47dp")
        self.assertEqual(mark.get(A + "importantForAccessibility"), "no")
        self.assertIsNotNone(layout.find(f"*[@{A}id='@+id/roster_switch']"))
        for name in ("label", "repeat", "doc", "detail"):
            self.assertIsNotNone(content.find(f".//*[@{A}id='@+id/roster_{name}']"))
