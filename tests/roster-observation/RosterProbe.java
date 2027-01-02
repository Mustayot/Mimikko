package org.mimikko.observation;

import android.app.Activity;
import android.app.Dialog;
import android.app.Instrumentation;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.NumberPicker;
import android.widget.RadioButton;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.FutureTask;

/** Disposable test process; drives existing views in the candidate only.
 * Read-only reflection obtains application-owned modal windows, not framework internals,
 * persisted state, draft models, listeners, source data or trusted preferences.
 */
public final class RosterProbe extends Instrumentation {
    private static final String PKG = "org.mimikko.launcher";
    private static final String PADDED = "  xy  ";
    private Bundle options;
    private Activity page;
    private String stage = "target";
    private int checks;

    @Override public void onCreate(Bundle args) { super.onCreate(args); options = args; start(); }

    @Override public void onStart() {
        Bundle result = new Bundle();
        try {
            Context ctx = getTargetContext();
            check(Build.VERSION.SDK_INT == 28 && PKG.equals(ctx.getPackageName()));
            check(!ctx.getSystemService(NotificationManager.class).areNotificationsEnabled());
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            check(ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") != PackageManager.PERMISSION_GRANTED);
            check(ctx.checkSelfPermission("android.permission.RECORD_AUDIO") != PackageManager.PERMISSION_GRANTED);
            Intent route = new Intent().setClassName(PKG, "org.mimikko.launcher.planner.PlannerActivity")
                    .putExtra("duty_roster", true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            page = startActivitySync(route);
            waitForIdleSync();
            check(page.getComponentName().equals(route.getComponent()));
            check((page.getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) != 0);
            String phase = options.getString("phase", "");
            if (phase.equals("author")) author(); else if (phase.equals("cold")) cold(); else throw new AssertionError();
            stage = "cleanup";
            check(!ctx.getSystemService(NotificationManager.class).areNotificationsEnabled());
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(() -> { page.finish(); return true; });
            result.putString("probe", "PASS_" + phase);
            result.putInt("checks", checks);
            finish(Activity.RESULT_OK, result);
        } catch (Throwable failure) {
            result.putString("probe", "FAIL_" + stage);
            result.putInt("checks", checks);
            finish(Activity.RESULT_CANCELED, result);
        }
    }
    private void check(boolean yes) { if (!yes) throw new AssertionError(); checks++; }
    private <T> T ui(Callable<T> call) throws Exception {
        FutureTask<T> task = new FutureTask<>(call);
        runOnMainSync(task);
        return task.get();
    }
    interface WindowSource { View root() throws Exception; }
    interface Choose { boolean matches(View v); }
    private static Object field(Object o, String name) throws ReflectiveOperationException {
        if (o == null) return null;
        Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }
    private View modal(Object object) {
        if (!(object instanceof Dialog)) return null;
        Dialog d = (Dialog)object;
        if (!d.isShowing() || d.getWindow() == null) return null;
        return d.getWindow().getDecorView();
    }
    private View page() { return page.getWindow().getDecorView(); }
    private View templates() throws Exception { return modal(field(field(field(page,"rosterView"),"picker"),"dialog")); }
    private View editor() throws Exception { return modal(field(page,"scheduleEditor")); }
    private View sheet() throws Exception { return modal(field(field(page,"scheduleEditor"),"picker")); }
    private void scan(View v, Choose which, List<View> found) {
        if (v == null || !v.isShown()) return;
        if (which.matches(v)) found.add(v);
        if (v instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)v;
            for (int n=0;n<group.getChildCount();n++) scan(group.getChildAt(n),which,found);
        }
    }
    private View await(WindowSource window, Choose match) throws Exception {
        long end = SystemClock.uptimeMillis()+7000;
        while(SystemClock.uptimeMillis()<end) {
            View v = ui(() -> {
                View root=window.root();
                if (root==null || !root.hasWindowFocus()) return null;
                List<View> found=new ArrayList<>(); scan(root,match,found);
                return found.size()==1 ? found.get(0) : null;
            });
            if (v!=null) return v;
            SystemClock.sleep(70);
        }
        throw new AssertionError();
    }
    private String string(String key,Object... args) {
        return page.getString(id(key,"string"),args);
    }
    private int id(String key,String type) { return page.getResources().getIdentifier(key,type,PKG); }
    private Choose text(String s) { return v -> v instanceof Button && ((TextView)v).getText().toString().equals(s); }
    private void click(WindowSource win, Choose which) throws Exception {
        View v=await(win,which);
        check(ui(() -> v.isAttachedToWindow() && v.hasWindowFocus() && v.isShown() && v.isEnabled() && v.performClick()));
    }
    private void setDoc(String value) throws Exception {
        EditText title=(EditText)await(this::editor,v -> v instanceof EditText);
        ui(() -> { title.setText(value); return true; });
    }
    private void doc(String value) throws Exception {
        EditText title=(EditText)await(this::editor,v -> v instanceof EditText);
        check(ui(() -> title.getText().toString().equals(value)));
    }
    private void mode(String key,boolean selected) throws Exception {
        RadioButton button=(RadioButton)await(this::editor,text(string(key)));
        check(ui(() -> button.isChecked()==selected));
    }
    private void dateIs(LocalDate date) throws Exception {
        await(this::editor,text(string("schedule_form_date",date.toString()))); checks++;
    }
    private void save() throws Exception { click(this::editor,text(string("schedule_form_save"))); }
    private void openSaved() throws Exception { click(this::page,v -> v.getId()==id("roster_content","id")); }
    private void author() throws Exception {
        stage="fresh-roster";
        await(this::page,v->v.getId()==id("roster_create","id"));
        check(ui(() -> page.findViewById(id("roster_content","id"))==null));
        click(this::page,v -> v.getId()==id("roster_create","id"));
        stage="custom-picker";
        String custom=page.getResources().getStringArray(id("roster_templates","array"))[10];
        click(this::templates,text(custom));
        stage="today-default";
        doc(""); mode("roster_weekly",true);
        click(this::editor,text(string("roster_once")));
        LocalDate today=LocalDate.now(); dateIs(today);
        click(this::editor,text(string("roster_weekly")));
        stage="clear-and-save";
        setDoc("erase");
        click(this::editor,text(string("schedule_form_clear_title")));
        doc(""); save(); openSaved();
        stage="blank-reopen";
        doc(""); mode("roster_weekly",true);
        stage="padded-once";
        setDoc(PADDED); doc(PADDED);
        click(this::editor,text(string("roster_once")));
        // A reopened weekly reminder may project its next occurrence, not its creation day.
        click(this::editor,v -> v instanceof Button && ((Button)v).getText().toString()
                .equals(string("schedule_form_date",today.toString()))
                || v instanceof Button && ((Button)v).getText().toString()
                .equals(string("schedule_form_date",today.plusDays(1).toString())));
        stage="tomorrow-picker";
        LocalDate tomorrow=today.plusDays(1);
        wheel("schedule_picker_year",tomorrow.getYear());
        wheel("schedule_picker_month",tomorrow.getMonthValue());
        wheel("schedule_picker_day",tomorrow.getDayOfMonth());
        click(this::sheet,text(page.getString(android.R.string.ok)));
        dateIs(tomorrow); mode("roster_once",true);
        stage="padded-save"; save();
        await(this::page,v -> v.getId()==id("roster_content","id"));
        check(LocalDate.now().equals(today)); // reject a midnight-crossing sample
    }
    private void wheel(String key,int value) throws Exception {
        String description=string(key);
        NumberPicker picker=(NumberPicker)await(this::sheet,v -> v instanceof NumberPicker
                && description.contentEquals(((NumberPicker)v).getContentDescription()));
        ui(() -> { picker.setValue(value); return true; });
        check(ui(() -> picker.getValue()==value));
    }
    private void cold() throws Exception {
        stage="cold-row"; openSaved();
        stage="cold-document"; doc(PADDED); mode("roster_once",true);
        stage="cold-date"; dateIs(LocalDate.now().plusDays(1));
    }
}
