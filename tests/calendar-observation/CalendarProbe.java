package org.mimikko.observation;

import android.app.Activity;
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
import android.view.MotionEvent;
import android.view.InputDevice;
import android.graphics.Rect;
import android.widget.ScrollView;
import java.time.format.DateTimeFormatter;
import java.time.format.FormatStyle;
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
public final class CalendarProbe extends Instrumentation {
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
    private static final String A="Firstday", B="Nextday";
    private LocalDate startWeek(LocalDate today){return today.minusDays(today.getDayOfWeek().getValue()%7);}
    private View calendar() throws Exception {return modal(field(field(field(page,"rosterView"),"calendar"),"dialog"));}
    private Choose key(String name){return v->v.getId()==id(name,"id");}
    private Choose description(String name){return v->name.equals(v.getContentDescription());}
    private String full(LocalDate date) {return DateTimeFormatter.ofLocalizedDate(FormatStyle.FULL).format(date);}
    private boolean within(View v,View outer) {
        int[] xy=new int[2], dest=new int[2];v.getLocationOnScreen(xy);outer.getLocationOnScreen(dest);
        float x=xy[0]+v.getWidth()/2f,y=xy[1]+v.getHeight()/2f;
        return v.getWidth()>0&&v.getHeight()>0&&x>=dest[0]&&x<dest[0]+outer.getWidth()
            &&y>=dest[1]&&y<dest[1]+outer.getHeight();
    }
    private void swipe(String name) throws Exception {
        View view=await(this::calendar,key(name));
        Rect r=ui(()->{
            check(view.isShown()&&view.hasWindowFocus());
            int[] xy=new int[2];view.getLocationOnScreen(xy);
            return new Rect(xy[0],xy[1],xy[0]+view.getWidth(),xy[1]+view.getHeight());
        });
        check(r.width()>200&&r.height()>40&&r.left>=0&&r.right<=1080&&r.top>=0&&r.bottom<=1920);
        long down=SystemClock.uptimeMillis();float y=r.centerY();
        for(int i=0;i<=12;i++){
            float x=r.left+r.width()*(.86f-.06f*i);
            int action=i==0?MotionEvent.ACTION_DOWN:i==12?MotionEvent.ACTION_UP:MotionEvent.ACTION_MOVE;
            MotionEvent e=MotionEvent.obtain(down,SystemClock.uptimeMillis(),action,x,y,0);
            e.setSource(InputDevice.SOURCE_TOUCHSCREEN);
            sendPointerSync(e);e.recycle();SystemClock.sleep(26);
        }
        waitForIdleSync();
    }
    private void header(LocalDate date) throws Exception{
        View h=await(this::calendar,v->key("roster_calendar_date").matches(v)
            &&description(string("roster_calendar_today_date",full(date))).matches(v));
        check(ui(()->{
            TextView n=h.findViewById(id("roster_calendar_day","id"));
            return n!=null&&n.getText().toString().equals(String.format(java.util.Locale.getDefault(),"%02d",date.getDayOfMonth()));
        }));
    }
    private View weekCell(LocalDate date,boolean marked)throws Exception{
        View weeks=await(this::calendar,key("roster_calendar_weeks"));
        return await(this::calendar,v->description(marked?string("roster_marked_day",full(date)):full(date)).matches(v)
             &&within(v,weeks));
    }
    private void assertMarker(LocalDate date)throws Exception{
        View cell=weekCell(date,true);
        check(ui(()->{
            View marker=cell.findViewById(id("roster_calendar_cell_marker","id"));
            return marker!=null&&marker.isShown();
        }));
    }
    private void calendarRows(String expected)throws Exception{
        long limit=SystemClock.uptimeMillis()+7000;
        while(SystemClock.uptimeMillis()<limit){
            boolean ok=ui(()->{
                View d=calendar();if(d==null||!d.hasWindowFocus())return false;
                ViewGroup pager=d.findViewById(id("roster_calendar_days","id"));
                if(pager==null||pager.getWidth()==0)return false;
                ScrollView selected=null;
                for(int i=0;i<pager.getChildCount();i++){
                    View v=pager.getChildAt(i);
                    if(v instanceof ScrollView&&within(v,pager)){
                        int[] xy=new int[2],p=new int[2];v.getLocationOnScreen(xy);pager.getLocationOnScreen(p);
                        if(Math.abs(xy[0]-p[0])>2||selected!=null)return false;
                        selected=(ScrollView)v;
                    }
                }
                if(selected==null)return false;
                List<View> docs=new ArrayList<>(),controls=new ArrayList<>(),contents=new ArrayList<>();
                scan(selected,key("roster_doc"),docs);scan(selected,key("roster_switch"),controls);
                scan(selected,key("roster_content"),contents);
                if(!controls.isEmpty())return false;
                for(View v:contents)if(v.hasOnClickListeners()||v.isFocusable()||v.isClickable())return false;
                if(expected==null){
                    List<View> empty=new ArrayList<>();
                    scan(selected,v->v instanceof TextView&&string("roster_empty").contentEquals(((TextView)v).getText()),empty);
                    return docs.isEmpty()&&empty.size()==1;
                }
                return docs.size()==1&&expected.contentEquals(((TextView)docs.get(0)).getText())&&contents.size()==1;
            });
            if(ok){checks++;return;}
            SystemClock.sleep(80);
        }
        throw new AssertionError();
    }
    private void listDocuments(int expected)throws Exception{
        long end=SystemClock.uptimeMillis()+7000;
        while(SystemClock.uptimeMillis()<end){
            boolean ok=ui(()->{
                if(!page().hasWindowFocus())return false;
                List<View> docs=new ArrayList<>();scan(page(),key("roster_doc"),docs);
                if(docs.size()!=expected)return false;
                String wanted=expected==1?A:null;
                if(wanted!=null)return wanted.contentEquals(((TextView)docs.get(0)).getText());
                java.util.Set<String> values=new java.util.HashSet<>();
                for(View v:docs)values.add(((TextView)v).getText().toString());
                return values.equals(new java.util.HashSet<>(java.util.Arrays.asList(A,B)));
            });
            if(ok){checks++;return;}SystemClock.sleep(80);
        }throw new AssertionError();
    }
    private void create(LocalDate date,LocalDate today,String value,int count)throws Exception{
        click(this::page,key("roster_create"));
        String custom=page.getResources().getStringArray(id("roster_templates","array"))[10];
        click(this::templates,text(custom));setDoc(value);doc(value);
        click(this::editor,text(string("roster_once")));dateIs(today);
        click(this::editor,text(string("schedule_form_date",today.toString())));
        wheel("schedule_picker_year",date.getYear());
        wheel("schedule_picker_month",date.getMonthValue());
        wheel("schedule_picker_day",date.getDayOfMonth());
        click(this::sheet,text(page.getString(android.R.string.ok)));
        dateIs(date);mode("roster_once",true);save();listDocuments(count);
    }
    private void openCalendar()throws Exception{
        click(this::page,key("roster_open_calendar"));
        await(this::calendar,key("roster_calendar_date"));
        check(ui(()->{
            Dialog d=(Dialog)field(field(field(page,"rosterView"),"calendar"),"dialog");
            return (d.getWindow().getAttributes().flags&WindowManager.LayoutParams.FLAG_SECURE)!=0;
        }));
    }
    private void noHint()throws Exception{
        waitForIdleSync();check(ui(()->{
            List<View> found=new ArrayList<>();scan(calendar(),description(string("roster_calendar_hint_text")),found);
            return found.isEmpty();
        }));
    }
    private void author() throws Exception {
        LocalDate today=LocalDate.now(), first=startWeek(today), one=first.plusDays(13), two=first.plusDays(14);
        stage="fresh-roster";await(this::page,key("roster_create"));
        check(ui(()->page.findViewById(id("roster_content","id"))==null));
        stage="first-task";create(one,today,A,1);
        stage="second-task";create(two,today,B,2);
        stage="open-calendar";openCalendar();header(today);
        stage="first-hint";
        click(this::calendar,description(string("roster_calendar_hint_text")));noHint();
        header(today);calendarRows(null);
        stage="browse-week";swipe("roster_calendar_weeks");
        assertMarker(one);header(today);calendarRows(null);
        stage="select-marked";click(this::calendar,v->description(string("roster_marked_day",full(one))).matches(v));
        header(one);calendarRows(A);assertMarker(one);
        stage="swipe-day-boundary";swipe("roster_calendar_days");
        header(two);calendarRows(B);assertMarker(two);
        stage="restore-today";click(this::calendar,key("roster_calendar_date"));header(today);calendarRows(null);
        weekCell(first,false);checks++;
        stage="browse-today-noop";swipe("roster_calendar_weeks");
        assertMarker(one);header(today);
        click(this::calendar,key("roster_calendar_date"));
        assertMarker(one);header(today);calendarRows(null);
        stage="return-and-reopen";click(this::calendar,key("roster_calendar_return"));listDocuments(2);
        openCalendar();header(today);noHint();calendarRows(null);
        click(this::calendar,key("roster_calendar_return"));listDocuments(2);
        check(LocalDate.now().equals(today));
    }
    private void wheel(String key,int value) throws Exception {
        String description=string(key);
        NumberPicker picker=(NumberPicker)await(this::sheet,v -> v instanceof NumberPicker
                && description.contentEquals(((NumberPicker)v).getContentDescription()));
        ui(() -> { picker.setValue(value); return true; });
        check(ui(() -> picker.getValue()==value));
    }
    private void cold() throws Exception {
        stage="cold-roster";listDocuments(2);
        stage="cold-calendar";openCalendar();header(LocalDate.now());noHint();calendarRows(null);
        click(this::calendar,key("roster_calendar_return"));listDocuments(2);
    }
}
