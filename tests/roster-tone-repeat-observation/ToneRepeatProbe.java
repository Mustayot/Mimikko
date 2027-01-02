package org.mimikko.observation;

import android.app.Activity;
import android.app.AlertDialog;
import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.UiAutomation;
import android.provider.Settings;
import android.view.accessibility.AccessibilityNodeInfo;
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
import android.widget.Switch;
import android.widget.CheckedTextView;
import android.widget.ListView;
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
public final class ToneRepeatProbe extends Instrumentation {
    private static final String PKG = "org.mimikko.launcher";
    private static final String TITLE = "ProbeTone";
    private boolean motor;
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
            stage = "notification-precondition";
            if ("author".equals(options.getString("phase"))) disableCandidateNotifications(ctx);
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
            motor=ctx.getSystemService(android.os.Vibrator.class)!=null && ctx.getSystemService(android.os.Vibrator.class).hasVibrator();
            if (phase.equals("author")) author(); else if (phase.equals("repeat")) repeat();
            else if (phase.equals("cold")) cold(); else throw new AssertionError();
            stage = "cleanup";
            check(!ctx.getSystemService(NotificationManager.class).areNotificationsEnabled());
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(() -> { page.finish(); return true; });
            result.putString("probe", "PASS_" + phase);
            result.putInt("checks", checks);
            result.putString("motor",motor?"PRESENT":"ABSENT");
            finish(Activity.RESULT_OK, result);
        } catch (Throwable failure) {
            result.putString("probe", "FAIL_" + stage);
            for(StackTraceElement e:failure.getStackTrace()) if(getClass().getName().equals(e.getClassName())&&e.getLineNumber()>0&&!e.getMethodName().equals("check")){result.putInt("line",e.getLineNumber());break;}
            result.putInt("checks", checks);
            finish(Activity.RESULT_CANCELED, result);
        }
    }
    // API 28 package notification policy is not reliably set by the POST_NOTIFICATION
    // app-op. Use the actual AOSP Settings master switch for the verified disposable
    // candidate. No grant, data, official package, or real device is involved.
    private void disableCandidateNotifications(Context ctx) throws Exception {
        NotificationManager manager=ctx.getSystemService(NotificationManager.class);
        if (!manager.areNotificationsEnabled()) return;
        String settings="com.android.settings";
        Intent i=new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).setPackage(settings)
                .putExtra(Settings.EXTRA_APP_PACKAGE,PKG).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        check(i.resolveActivity(ctx.getPackageManager()) != null &&
                settings.equals(i.resolveActivity(ctx.getPackageManager()).getPackageName()));
        String label=ctx.getApplicationInfo().loadLabel(ctx.getPackageManager()).toString();
        UiAutomation auto=getUiAutomation();
        AccessibilityServiceInfo info=auto.getServiceInfo();
        info.flags |= AccessibilityServiceInfo.FLAG_REPORT_VIEW_IDS | AccessibilityServiceInfo.FLAG_INCLUDE_NOT_IMPORTANT_VIEWS;
        auto.setServiceInfo(info);
        ctx.startActivity(i);
        stage="notification-settings-switch";
        boolean submitted=false;
        long end=SystemClock.uptimeMillis()+10000;
        while (!submitted && SystemClock.uptimeMillis()<end) {
            AccessibilityNodeInfo root=auto.getRootInActiveWindow();
            if (root!=null && settings.contentEquals(root.getPackageName())) {
                boolean named=false;
                for (AccessibilityNodeInfo n:root.findAccessibilityNodeInfosByText(label))
                    if (label.contentEquals(n.getText()==null ? "" : n.getText())) named=true;
                List<AccessibilityNodeInfo> bars=root.findAccessibilityNodeInfosByViewId(settings+":id/switch_bar");
                if (named && bars.size()==1) {
                    List<AccessibilityNodeInfo> children=bars.get(0).findAccessibilityNodeInfosByViewId(settings+":id/switch_widget");
                    if (children.size()==1 && children.get(0).isCheckable() && children.get(0).isChecked()) {
                        AccessibilityNodeInfo toggle=children.get(0);
                        if (toggle.isClickable() && toggle.isEnabled())
                            submitted=toggle.performAction(AccessibilityNodeInfo.ACTION_CLICK);
                        else if (bars.get(0).isClickable() && bars.get(0).isEnabled())
                            submitted=bars.get(0).performAction(AccessibilityNodeInfo.ACTION_CLICK);
                    }
                }
            }
            if (!submitted) SystemClock.sleep(150);
        }
        check(submitted);
        stage="notification-settings-off";
        end=SystemClock.uptimeMillis()+3500;
        while (manager.areNotificationsEnabled() && SystemClock.uptimeMillis()<end) SystemClock.sleep(80);
        check(!manager.areNotificationsEnabled());
        check(auto.performGlobalAction(AccessibilityService.GLOBAL_ACTION_BACK));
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
        ui(()->{v.requestRectangleOnScreen(new android.graphics.Rect(0,0,v.getWidth(),v.getHeight()),true);return true;});
        long end=SystemClock.uptimeMillis()+1500;
        boolean visible=false;
        while(SystemClock.uptimeMillis()<end&&!visible){
            visible=ui(()->v.getGlobalVisibleRect(new android.graphics.Rect()));
            if(!visible)SystemClock.sleep(70);
        }
        check(visible);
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

    private String chars(CharSequence s){return s==null?"":s.toString();}
    private void signal(String key) throws Exception {
        View v=await(this::editor,text(string("schedule_tone_row",string(key))));check(ui(()->v.isEnabled()));
    }
    private void openSignal(String key) throws Exception {
        click(this::editor,text(string("schedule_tone_row",string(key))));
        View v=await(this::sheet,w->w.getClass().getName().equals("org.mimikko.launcher.planner.AlarmToneWheel"));
        check(ui(()->{
            AlertDialog d=(AlertDialog)field(field(page,"scheduleEditor"),"picker");
            return d!=null&&d.isShowing()&&(d.getWindow().getAttributes().flags&WindowManager.LayoutParams.FLAG_SECURE)!=0&&v.hasWindowFocus();
        }));
    }
    private String wheelText(View wheel) throws Exception {
        return ui(()->{AccessibilityNodeInfo node=wheel.createAccessibilityNodeInfo();
            try{return chars(node.getText());}finally{node.recycle();}});
    }
    private View toneWheel() throws Exception {return await(this::sheet,w->w.getClass().getName().equals("org.mimikko.launcher.planner.AlarmToneWheel"));}
    private String[] toneNames() {
        return new String[]{string("schedule_tone_companion_unavailable"),string("schedule_tone_system"),
            string("schedule_tone_custom"),string(motor?"schedule_tone_vibrate":"schedule_tone_vibrate_unavailable"),string("schedule_tone_unchanged")};
    }
    private void wheelStep(View wheel,int direction) throws Exception {
        check(ui(()->wheel.hasWindowFocus()&&wheel.isShown()&&wheel.performAccessibilityAction(
            direction>0?AccessibilityNodeInfo.ACTION_SCROLL_FORWARD:AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD,null)));
    }
    private void toTone(int index) throws Exception {
        View wheel=toneWheel();String[] values=toneNames();
        int from=java.util.Arrays.asList(values).indexOf(wheelText(wheel));check(from>=0);
        int forward=(index-from+5)%5;
        for(int i=0;i<forward;i++){wheelStep(wheel,1);check(wheelText(wheel).equals(values[(from+i+1)%5]));}
    }
    private void toneAction(String title,boolean enabled) throws Exception {
        View v=await(this::sheet,text(title));check(ui(()->v.isEnabled()==enabled));
    }
    private void acceptTone() throws Exception {
        click(this::sheet,text(page.getString(android.R.string.ok)));
        await(this::editor,v->v instanceof EditText);
    }
    private void cancelTone() throws Exception {
        sendKeyDownUpSync(android.view.KeyEvent.KEYCODE_BACK);await(this::editor,v->v instanceof EditText);
    }
    private Switch vib() throws Exception {
        return (Switch)await(this::editor,v->v instanceof Switch&&string(motor?"schedule_vibration":"schedule_vibration_unavailable").contentEquals(((Switch)v).getText()));
    }
    private void vibration(boolean expected) throws Exception {
        Switch v=vib();check(ui(()->v.isEnabled()==motor&&v.isChecked()==expected));
    }
    private void setVibration(boolean desired) throws Exception {
        Switch v=vib();if(ui(v::isChecked)!=desired)ui(()->{v.performClick();return true;});vibration(desired);
    }
    private void onlyDay(int index) throws Exception {
        String[] labels=page.getResources().getStringArray(id("roster_days","array"));
        for(int i=0;i<7;i++){
            String name=labels[i];
            CheckedTextView row=(CheckedTextView)await(this::editor,v->v instanceof CheckedTextView&&name.contentEquals(((CheckedTextView)v).getText()));
            boolean desired=i==index;
            if(ui(row::isChecked)!=desired) check(ui(()->row.hasWindowFocus()&&row.performClick()));
            check(ui(row::isChecked)==desired);
        }
    }
    private void dayCheck(int index) throws Exception {
        String[] labels=page.getResources().getStringArray(id("roster_days","array"));
        for(int i=0;i<7;i++){
            String name=labels[i];boolean desired=i==index;
            CheckedTextView row=(CheckedTextView)await(this::editor,v->v instanceof CheckedTextView&&name.contentEquals(((CheckedTextView)v).getText()));
            check(ui(row::isChecked)==desired);
        }
    }
    private void picker(String key,int target) throws Exception {
        String label=string(key);NumberPicker number=(NumberPicker)await(this::sheet,v->v instanceof NumberPicker&&label.equals(chars(v.getContentDescription())));
        // Use actual platform NumberPicker accessibility step, never mutate the model or clock.
        int start=ui(number::getValue);
        check(target>=ui(number::getMinValue)&&target<=ui(number::getMaxValue));
        for(int moves=0;moves<8&&ui(number::getValue)!=target;moves++){
            int before=ui(number::getValue);int direction=target>before?1:-1;
            if(number.getWrapSelectorWheel()&&Math.abs(target-before)> (number.getMaxValue()-number.getMinValue()+1)/2)direction=-direction;
            final int action=direction>0?AccessibilityNodeInfo.ACTION_SCROLL_FORWARD:AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD;
            check(ui(()->number.hasWindowFocus()&&number.getAccessibilityNodeProvider().performAction(View.NO_ID,action,null)));
            long deadline=SystemClock.uptimeMillis()+1800;
            while(ui(number::getValue)==before&&SystemClock.uptimeMillis()<deadline)SystemClock.sleep(60);
            check(ui(number::getValue)!=before);
            SystemClock.sleep(320);
        }
        check(ui(number::getValue)==target);
    }
    private void saveCustom() throws Exception {
        stage="create-template";
        click(this::page,v->v.getId()==id("roster_create","id"));
        click(this::templates,text(page.getResources().getStringArray(id("roster_templates","array"))[10]));
        setDoc(TITLE);doc(TITLE);mode("roster_weekly",true);
        stage="default-missing-companion";signal("schedule_tone_default_companion_unavailable");vibration(motor);
        openSignal("schedule_tone_default_companion_unavailable");View wheel=toneWheel();
        check(wheelText(wheel).equals(toneNames()[4]));wheelStep(wheel,1);
        check(wheelText(wheel).equals(toneNames()[0]));toneAction(page.getString(android.R.string.ok),false);
        wheelStep(wheel,-1);check(wheelText(wheel).equals(toneNames()[4]));
        cancelTone();signal("schedule_tone_default_companion_unavailable");vibration(motor);
        stage="custom-choose-mode";openSignal("schedule_tone_default_companion_unavailable");toTone(2);
        toneAction(string("schedule_tone_choose"),true);cancelTone();signal("schedule_tone_default_companion_unavailable");
        stage="explicit-vibration";
        openSignal("schedule_tone_default_companion_unavailable");toTone(3);toneAction(page.getString(android.R.string.ok),motor);
        if(motor){
            acceptTone();signal("schedule_tone_vibrate");
            check(ui(()->{List<View> found=new ArrayList<>();scan(editor(),v->v instanceof Switch,found);return found.isEmpty();}));
            openSignal("schedule_tone_vibrate");toTone(1);acceptTone();signal("schedule_tone_system");vibration(true);
            setVibration(false);
        }else{
            cancelTone();signal("schedule_tone_default_companion_unavailable");vibration(false);
            openSignal("schedule_tone_default_companion_unavailable");toTone(4);acceptTone();signal("schedule_tone_unchanged");
            openSignal("schedule_tone_unchanged");toTone(1);acceptTone();signal("schedule_tone_system");vibration(false);
        }
        stage="native-date-time";
        LocalDate today=LocalDate.now();LocalDate tomorrow=today.plusDays(1);
        click(this::editor,text(string("roster_once")));dateIs(today);
        click(this::editor,text(string("schedule_form_date",today.toString())));
        picker("schedule_picker_year",tomorrow.getYear());picker("schedule_picker_month",tomorrow.getMonthValue());picker("schedule_picker_day",tomorrow.getDayOfMonth());
        click(this::sheet,text(page.getString(android.R.string.ok)));dateIs(tomorrow);
        click(this::editor,text(string("schedule_form_time","08:00")));
        picker("schedule_picker_hour",8);picker("schedule_picker_minute",2);
        click(this::sheet,text(page.getString(android.R.string.ok)));
        await(this::editor,text(string("schedule_form_time","08:02")));
        click(this::editor,text(string("roster_weekly")));onlyDay(tomorrow.getDayOfWeek().getValue()%7);
        check(LocalDate.now().equals(today));stage="commit-custom";save();await(this::page,v->v.getId()==id("roster_content","id"));
        Entry first=read(0);
        check(first.pending()&&first.tone==1&&first.vibration==0&&first.noSource&&first.week==bit(tomorrow));
        check(first.due==at(tomorrow)&&first.due>System.currentTimeMillis());enabled(true);
        stage="ordinary-reopen";verifyForm(first.due);leaveForm();enabled(true);
    }
    private long at(LocalDate d){return d.atTime(8,2).atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli();}
    private int bit(LocalDate day){return 1<<(4*(6-day.getDayOfWeek().getValue()%7));}
    private static final class Entry {
        long id,ver,due;int week,tone,vibration;String state;boolean noSource;
        boolean pending(){return state.equals("WAITING")||state.equals("REQUESTED")||state.equals("BLOCKED");}
    }
    private Entry read(long id) {
        android.database.sqlite.SQLiteDatabase db=android.database.sqlite.SQLiteDatabase.openDatabase(
            getTargetContext().getDatabasePath("planner.db").getPath(),null,android.database.sqlite.SQLiteDatabase.OPEN_READONLY);
        String query="SELECT id,version,due,week,state,alert_mode,alert_vibrate,alert_source IS NULL FROM entries WHERE kind='EVENT' AND template='CUSTOM' AND body=?"+(id>0?" AND id=?":"");
        try(android.database.Cursor c=db.rawQuery(query,id>0?new String[]{TITLE,""+id}:new String[]{TITLE})){
            check(c.moveToFirst());Entry r=new Entry();r.id=c.getLong(0);r.ver=c.getLong(1);r.due=c.getLong(2);r.week=c.getInt(3);
            r.state=c.getString(4);r.tone=c.getInt(5);r.vibration=c.getInt(6);r.noSource=c.getInt(7)==1;check(!c.moveToNext());return r;
        }finally{db.close();}
    }
    private Switch rowSwitch() throws Exception {
        return (Switch)await(this::page,v->v.getId()==id("roster_switch","id")&&v instanceof Switch&&string("roster_toggle",TITLE).equals(chars(v.getContentDescription())));
    }
    private void enabled(boolean desired) throws Exception {
        Switch sw=rowSwitch();check(ui(sw::isChecked)==desired);
    }
    private void toggle() throws Exception {
        Switch sw=rowSwitch();check(ui(()->sw.isShown()&&sw.hasWindowFocus()&&sw.isEnabled()));
        ui(()->{sw.performClick();return true;});
    }
    private View repeatMenu() throws Exception {
        Object obj=field(page,"rosterRepeatChoice");
        View v=modal(obj);
        if(v!=null)check((((Dialog)obj).getWindow().getAttributes().flags&WindowManager.LayoutParams.FLAG_SECURE)!=0);
        return v;
    }
    private void repeatOption(int index) throws Exception {
        ListView list=(ListView)await(this::repeatMenu,v->v instanceof ListView);
        String[] labels=page.getResources().getStringArray(id("roster_stop","array"));
        check(ui(()->list.getCount()==2&&labels[index].equals(list.getItemAtPosition(index).toString())));
        View item=ui(()->list.getChildAt(index-list.getFirstVisiblePosition()));check(item!=null);
        check(ui(()->item.hasWindowFocus()&&item.isShown()&&list.performItemClick(item,index,list.getItemIdAtPosition(index))));
        await(this::page,v->v.getId()==id("roster_content","id"));
    }
    private Entry sameSignal(Entry old) {
        Entry now=read(old.id);check(now.week==old.week&&now.tone==old.tone&&now.vibration==old.vibration&&now.noSource);
        return now;
    }
    private void verifyForm(long due) throws Exception {
        openSaved();doc(TITLE);mode("roster_weekly",true);signal("schedule_tone_system");vibration(false);
        await(this::editor,text(string("schedule_form_time","08:02")));
        dayCheck(java.time.Instant.ofEpochMilli(due).atZone(java.time.ZoneId.systemDefault()).getDayOfWeek().getValue()%7);
    }
    private void leaveForm() throws Exception {click(this::editor,text(string("schedule_editor_back")));await(this::page,v->v.getId()==id("roster_content","id"));}
    private void author() throws Exception {saveCustom();}
    private void repeat() throws Exception {
        stage="cold-author";Entry before=read(0);check(before.pending()&&before.tone==1&&before.vibration==0&&before.noSource);
        verifyForm(before.due);leaveForm();enabled(true);
        stage="repeat-cancel";toggle();await(this::repeatMenu,v->v instanceof ListView);
        click(this::repeatMenu,text(page.getString(android.R.string.cancel)));enabled(true);
        Entry canceled=sameSignal(before);check(canceled.ver==before.ver&&canceled.due==before.due&&canceled.state.equals(before.state));
        stage="repeat-skip";toggle();repeatOption(0);enabled(true);Entry skip=sameSignal(before);
        LocalDate next=java.time.Instant.ofEpochMilli(before.due).atZone(java.time.ZoneId.systemDefault()).toLocalDate().plusDays(7);
        check(skip.ver==before.ver+1&&skip.due==at(next)&&skip.pending());
        stage="repeat-disable";toggle();repeatOption(1);enabled(false);Entry disabled=sameSignal(skip);
        check(disabled.ver==skip.ver+1&&disabled.due==skip.due&&disabled.state.equals("LOCAL"));
        stage="repeat-reenable";toggle();enabled(true);Entry enabled=sameSignal(disabled);
        check(enabled.ver==disabled.ver+1&&enabled.pending()&&enabled.due==before.due&&enabled.due>System.currentTimeMillis());
    }
    private void cold() throws Exception {
        stage="cold-repeat";Entry saved=read(0);check(saved.pending()&&saved.tone==1&&saved.vibration==0&&saved.noSource&&saved.due>System.currentTimeMillis());
        enabled(true);verifyForm(saved.due);leaveForm();enabled(true);
    }
}
