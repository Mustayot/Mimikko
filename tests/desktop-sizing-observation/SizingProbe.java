package org.mimikko.observation;

import android.app.Activity;
import android.accessibilityservice.AccessibilityService;
import android.app.UiAutomation;
import android.provider.Settings;
import android.view.accessibility.AccessibilityNodeInfo;
import android.app.Dialog;
import android.app.Instrumentation;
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
import android.widget.CheckBox;
import android.widget.SeekBar;
import android.widget.ListView;
import android.widget.EditText;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.FutureTask;

/** Disposable test process; drives existing views in the candidate only.
 * Read-only reflection obtains application-owned modal windows, not framework internals,
 * persisted state, draft models, listeners, source data or trusted preferences.
 */
public final class SizingProbe extends Instrumentation {
    private static final String PKG = "org.mimikko.launcher";
    private static final String DESKTOP="com.android.launcher3.DesktopTools";
    private Bundle options;
    private Activity page;
    private String stage = "target";
    private int checks;
    private String gridEvidence="NOT_RUN";
    private String expectedGrid;
    private String guardReceipt="NOT_RUN";

    @Override public void onCreate(Bundle args) { super.onCreate(args); options = args; start(); }

    @Override public void onStart() {
        Bundle result = new Bundle();
        try {
            Context ctx = getTargetContext();
            check(Build.VERSION.SDK_INT == 28 && PKG.equals(ctx.getPackageName()));
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            check(ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") != PackageManager.PERMISSION_GRANTED);
            check(ctx.checkSelfPermission("android.permission.RECORD_AUDIO") != PackageManager.PERMISSION_GRANTED);
            String phase = options.getString("phase", "");
            launchSettings();
            parent=page;
            child(idIs("launcher_settings_icons"));
            if (phase.equals("author")) author(); else if (phase.equals("cold")) cold(); else throw new AssertionError();
            stage = "cleanup";
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(() -> { page.finish(); return true; });
            result.putString("probe", "PASS_" + phase);
            result.putInt("checks", checks);
            result.putString("grid",gridEvidence);
            result.putString("guard",guardReceipt);
            if(expectedGrid!=null) result.putString("grid_expected",expectedGrid);
            finish(Activity.RESULT_OK, result);
        } catch (Throwable failure) {
            result.putString("probe", "FAIL_" + stage);
            // Only lines in this disposable probe; no raw exception, data, hierarchy or device logs.
            for (StackTraceElement e:failure.getStackTrace())
                if(getClass().getName().equals(e.getClassName()) && e.getLineNumber()>0 &&
                    !e.getMethodName().equals("check")){result.putInt("line",e.getLineNumber());break;}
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

    private View dialog() throws Exception {return modal(field(field(field(page,"desktopSizing"),"grids"),"active"));}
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
    private boolean reveal(View v) {
        v.requestRectangleOnScreen(new android.graphics.Rect(0,0,v.getWidth(),v.getHeight()),true);
        android.graphics.Rect shown=new android.graphics.Rect();
        return v.getGlobalVisibleRect(shown) && shown.width()>0 && shown.height()>0;
    }
    private String string(String key,Object... args) {
        return page.getString(id(key,"string"),args);
    }
    private int id(String key,String type) { return page.getResources().getIdentifier(key,type,PKG); }
    private Choose text(String s) { return v -> v instanceof Button && ((TextView)v).getText().toString().equals(s); }
    private void click(WindowSource win, Choose which) throws Exception {
        View v=await(win,which);
        // Scroll/IME layout settles asynchronously after requestRectangleOnScreen.
        ui(()->{reveal(v);return true;});
        long deadline=SystemClock.uptimeMillis()+2500;
        boolean visible=false;
        while(SystemClock.uptimeMillis()<deadline && !visible){
            visible=ui(()->v.isAttachedToWindow()&&v.isShown()&&v.hasWindowFocus()&&reveal(v));
            if(!visible)SystemClock.sleep(100);
        }
        check(visible);
        check(ui(()->v.isAttachedToWindow()&&v.isShown()&&v.hasWindowFocus()&&v.isEnabled()&&v.performClick()));
    }


    private static String chars(CharSequence s) {return s==null?"":s.toString();}
    private void launchSettings() throws Exception {
        Intent route=new Intent().setClassName(PKG,DESKTOP).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        page=startActivitySync(route);waitForIdleSync();check(page.getComponentName().equals(route.getComponent()));
    }
    private Choose idIs(String key) {return v->v.getId()==id(key,"id");}
    private void child(Choose clicker) throws Exception {
        Activity prior=page;
        ActivityMonitor monitor=addMonitor(DESKTOP,null,false);
        try {
            click(this::page,clicker);
            Activity next=waitForMonitorWithTimeout(monitor,7000);
            check(next!=null && next!=prior && DESKTOP.equals(next.getClass().getName()));
            page=next;waitForIdleSync();
        } finally {removeMonitor(monitor);}
    }
    private Activity parent;
    private void commitAndReturn() throws Exception {
        Activity old=page;
        sendKeyDownUpSync(android.view.KeyEvent.KEYCODE_BACK);
        page=parent;
        await(this::page,idIs("launcher_settings_icons"));
        check(ui(()->old.isFinishing()));
        child(idIs("launcher_settings_icons"));
    }
    private SeekBar slider(String key) throws Exception {
        String label=string(key);
        return (SeekBar)await(this::page,v->v instanceof SeekBar && v.getId()==id("desktop_sizing_seekbar","id")
                && v.getParent() instanceof View &&
                label.contentEquals(((TextView)((View)v.getParent()).findViewById(id("desktop_sizing_label","id"))).getText()));
    }
    private int percent(String key) throws Exception {
        SeekBar v=slider(key);
        return ui(v::getProgress);
    }
    private void checkAxis(String key,int expected) throws Exception {
        SeekBar bar=slider(key);
        check(ui(()->bar.getMin()==75 && bar.getMax()==125 && bar.getProgress()==expected &&
            string("desktop_sizing_summary",string(key),expected).equals(chars(bar.getContentDescription())) &&
            string("desktop_sizing_percent",expected).contentEquals(((TextView)((View)bar.getParent())
                    .findViewById(id("desktop_sizing_value","id"))).getText())));
    }
    private void chooseAxis(String key,int expected) throws Exception {
        SeekBar bar=slider(key);
        check(ui(()->bar.isEnabled()&&bar.isShown()&&bar.hasWindowFocus()&&reveal(bar)));
        Bundle arg=new Bundle();
        arg.putFloat(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE,(float)expected);
        // Public native accessibility action triggers fromUser=true; no setProgress or preference mutation.
        boolean handled=ui(()->bar.performAccessibilityAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS.getId(),arg));
        check(handled);
        checkAxis(key,expected);
    }
    private TextView gridValue() throws Exception {return (TextView)await(this::page,idIs("desktop_grid_value"));}
    private View gridRow() throws Exception {
        TextView value=gridValue();return ui(()->(View)value.getParent());
    }
    private String gridText() throws Exception {TextView v=gridValue();return ui(()->chars(v.getText()));}
    private int[] gridId(String value) throws Exception {
        for(int[] x:new int[][]{{4,4},{5,4},{4,5},{5,5},{6,4},{6,5}})
            if(string("desktop_grid_dimensions",x[0],x[1]).equals(value))return x;
        return null;
    }
    private void openGrid() throws Exception {
        View v=gridRow();
        check(ui(()->v.hasWindowFocus()&&v.isShown()&&v.isEnabled()&&reveal(v)&&v.performClick()));
    }
    private ListView options() throws Exception {return (ListView)await(this::dialog,idIs("launcher_choice_items"));}
    private void choose(ListView list,int index) throws Exception {
        ui(()->{list.setSelection(index);return true;});
        long end=SystemClock.uptimeMillis()+3000;View child=null;
        while(child==null&&SystemClock.uptimeMillis()<end) {
            child=ui(()->list.getChildAt(index-list.getFirstVisiblePosition()));
            if(child==null)SystemClock.sleep(70);
        }
        check(child!=null);
        View chosen=child;
        check(ui(()->chosen.isShown()&&list.hasWindowFocus()&&list.performItemClick(chosen,index,list.getItemIdAtPosition(index))));
    }
    private void checkGrid() throws Exception {
        stage="grid-initial";
        String current=gridText();
        int[] start=gridId(current);
        View row=gridRow();
        if(!ui(row::isEnabled)){
            gridEvidence="BLOCKED_NOT_ELIGIBLE";
            // Read only the existing, typed profile associated with this synthetic settings owner.
            Object app=ui(()->field(field(page,"desktopSizing"),"app"));
            Object profile=ui(()->app.getClass().getMethod("getInvariantDeviceProfile").invoke(app));
            boolean supported = start!=null && ((Number)field(profile,"numHotseatIcons")).intValue()==5
                 && ((Number)field(profile,"iconSize")).floatValue()==54f
                 && ((Number)field(profile,"landscapeIconSize")).floatValue()==54f
                 && ((Number)field(profile,"iconTextSize")).floatValue()==13f;
            if(!supported)gridEvidence="BLOCKED_PROFILE";
            else gridEvidence="BLOCKED_PENDING_OR_OWNER";
            return;
        }
        check(start!=null);
        stage="grid-store-observation";observeGuard();
        stage="grid-picker";openGrid();ListView list=options();
        android.graphics.Point physical=new android.graphics.Point();
        page.getWindowManager().getDefaultDisplay().getRealSize(physical);
        boolean tall=Math.max(physical.x,physical.y)>=2L*Math.min(physical.x,physical.y);
        int[][] available=tall?new int[][]{{4,4},{5,4},{4,5},{5,5},{6,4},{6,5}}:new int[][]{{4,4},{5,4},{4,5},{5,5}};
        check(ui(()->list.getCount()==available.length));
        int selected=-1;
        for(int i=0;i<available.length;i++){
            final int k=i;
            String label=string("desktop_grid_dimensions",available[i][0],available[i][1]);
            check(ui(()->label.equals(list.getItemAtPosition(k).toString())));
            if(label.equals(current))selected=i;
        }
        check(selected>=0);
        final int oldChoice=selected;
        check(ui(()->list.getCheckedItemPosition()==oldChoice));
        stage="grid-current-noop";choose(list,selected);ListView same=options();
        check(same==list&&ui(()->list.getCheckedItemPosition()==oldChoice));
        int target=selected==0?1:0;
        stage="grid-review-cancel";choose(list,target);
        await(this::dialog,v->v instanceof TextView && string("desktop_grid_confirmation").contentEquals(((TextView)v).getText()));checks++;
        click(this::dialog,text(page.getString(android.R.string.cancel)));
        await(this::page,idIs("desktop_grid_value"));check(gridText().equals(current));
        stage="grid-apply";openGrid();ListView second=options();choose(second,target);
        await(this::dialog,v->v instanceof TextView && string("desktop_grid_confirmation").contentEquals(((TextView)v).getText()));checks++;
        click(this::dialog,text(page.getString(android.R.string.ok)));
        // Observe the live row once the actual worker is finished, not a direct fixture mutation.
        View ready=await(this::page,v->v==row && v.isEnabled());
        check(ready==row);
        String result=gridText();
        String expected=string("desktop_grid_dimensions",available[target][0],available[target][1]);
        if(result.equals(expected)){gridEvidence="PASS_APPLIED";expectedGrid=available[target][0]+"x"+available[target][1];}
        else if(result.equals(current)){gridEvidence="BLOCKED_WORKER_UNCHANGED";expectedGrid=start[0]+"x"+start[1];}
        else throw new AssertionError();
    }
    // Read only the exact existing private workspace of this fresh synthetic installation.
    // No payload, names, intent strings or IDs are read; use the same source predicates as GridStore.
    private boolean exists(android.database.sqlite.SQLiteDatabase db,String table) {
        try(android.database.Cursor c=db.rawQuery("SELECT 1 FROM sqlite_master WHERE type='table' AND name=?",new String[]{table})){
            return c.moveToNext();
        }
    }
    private void observeGuard() throws Exception {
        Object app=ui(()->field(field(page,"desktopSizing"),"app"));
        Object profile=ui(()->{
            java.lang.reflect.Method method=app.getClass().getDeclaredMethod("getInvariantDeviceProfile");
            method.setAccessible(true);return method.invoke(app);
        });
        int source=((Number)field(profile,"desktopGridId")).intValue();
        java.io.File database=getTargetContext().getDatabasePath("launcher.db");
        check(database.isFile());
        android.database.sqlite.SQLiteDatabase db=android.database.sqlite.SQLiteDatabase.openDatabase(database.getPath(),null,
            android.database.sqlite.SQLiteDatabase.OPEN_READONLY);
        try {
            int persisted=0;
            if(exists(db,"desktop_grid_v1")){
                try(android.database.Cursor c=db.rawQuery("SELECT profile,typeof(profile) FROM desktop_grid_v1 WHERE id=1",null)){
                    if(c.moveToFirst()){check("integer".equals(c.getString(1)));persisted=c.getInt(0);check(!c.moveToNext());}
                }
            }
            boolean bootstrap=exists(db,"desktop_first_creation_v1");
            boolean companion;
            try(android.database.Cursor c=db.rawQuery("SELECT 1 FROM workspaceScreens WHERE _id=0 LIMIT 1",null)){companion=c.moveToFirst();}
            boolean empty;
            try(android.database.Cursor c=db.rawQuery("SELECT 1 FROM favorites LIMIT 1",null)){empty=!c.moveToFirst();}
            if(bootstrap && empty && !companion && source!=persisted)guardReceipt="FRESH_UNSEEDED_STALE_PROFILE";
            else if(bootstrap && empty && !companion)guardReceipt="FRESH_MISSING_COMPANION_PAGE";
            else if(source!=persisted)guardReceipt="STALE_PROFILE";
            else if(!companion)guardReceipt="MISSING_COMPANION_PAGE";
            else guardReceipt="PRECONDITIONS_PRESENT";
        } finally {db.close();}
    }
    private static final String ICON="desktop_sizing_icon", LABEL="desktop_sizing_labels";
    private void author() throws Exception {checkGrid();}
    private void cold() throws Exception {
        stage="cold-grid";String given=options.getString("grid_expected","");
        if(!given.isEmpty() && !given.equals("none")){
            check(given.matches("[456]x[45]"));
            String[] x=given.split("x");
            check(gridText().equals(string("desktop_grid_dimensions",Integer.parseInt(x[0]),Integer.parseInt(x[1]))));
        }
        gridEvidence="COLD_VERIFIED";
    }
}
