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
import android.widget.Switch;
import android.widget.RadioButton;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.LayerDrawable;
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
public final class EyeComfortProbe extends Instrumentation {
    private static final String PKG = "org.mimikko.launcher";
    private static final String DESKTOP="com.android.launcher3.DesktopTools";
    private Bundle options;
    private Activity page;
    private String stage = "target";
    private int checks;
    private String state="NOT_RUN";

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
            child(idIs("launcher_settings_eye_comfort"));
            if (phase.equals("author")) author(); else if (phase.equals("cold")) cold(); else throw new AssertionError();
            stage = "cleanup";
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(() -> { page.finish(); return true; });
            result.putString("probe", "PASS_" + phase);
            result.putInt("checks", checks);
            result.putString("warm",state);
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

    private Object tint() throws Exception {return field(page,"tintPanel");}
    private View dialog() throws Exception {return modal(field(tint(),"help"));}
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
        Object oldTint=ui(this::tint);
        sendKeyDownUpSync(android.view.KeyEvent.KEYCODE_BACK);
        page=parent;
        await(this::page,idIs("launcher_settings_eye_comfort"));
        check(ui(()->old.isFinishing()&&!((Boolean)field(oldTint,"tintShowing"))
            && tint()==null && page.getWindow().getDecorView()!=old.getWindow().getDecorView()));
        child(idIs("launcher_settings_eye_comfort"));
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
        check(ui(()->bar.getMin()==0 && bar.getMax()==100 && bar.getProgress()==expected &&
            string("tint_percent",string(key),expected).equals(chars(bar.getContentDescription())) &&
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

    private static final String STRENGTH="tint_strength",DIM="tint_dim";
    private static final String[] COLORS={"tint_amber","tint_green","tint_slate","tint_sky"};
    private Switch toggle() throws Exception {return (Switch)await(this::page,v->v instanceof Switch &&
        string("tint_title").contentEquals(((Switch)v).getText()));}
    private void warm(boolean desired) throws Exception {
        Switch sw=toggle();
        if(ui(sw::isChecked)!=desired) {
            check(ui(()->sw.isShown()&&sw.isEnabled()&&sw.hasWindowFocus()&&reveal(sw)));
            ui(()->{sw.performClick();return true;});
        }
        check(ui(sw::isChecked)==desired);
    }
    private void cards(int expected) throws Exception {
        boolean donor=page.getResources().getBoolean(id("launcher_settings_original_art","bool"));
        for(int i=0;i<COLORS.length;i++){
            String label=string(COLORS[i]);boolean checked=i==expected;
            RadioButton radio=(RadioButton)await(this::page,v->v instanceof RadioButton&&label.contentEquals(((RadioButton)v).getText()));
            check(ui(()->radio.isChecked()==checked && (!donor || ((View)radio.getParent()).isSelected()==checked)));
        }
        check(ui(()->{List<View> choices=new ArrayList<>();scan(page(),v->v instanceof RadioButton,choices);return choices.size()==4;}));
    }
    private void color(int index) throws Exception {
        RadioButton radio=(RadioButton)await(this::page,v->v instanceof RadioButton&&string(COLORS[index]).contentEquals(((RadioButton)v).getText()));
        check(ui(()->radio.isEnabled()&&radio.hasWindowFocus()&&radio.isShown()&&reveal(radio)));
        ui(()->{radio.performClick();return true;});cards(index);
    }
    private boolean layers(android.graphics.drawable.Drawable drawable,int color,int mask) {
        if(!(drawable instanceof LayerDrawable))return false;
        LayerDrawable layer=(LayerDrawable)drawable;
        return layer.getNumberOfLayers()==2 && layer.getDrawable(0) instanceof ColorDrawable &&
            layer.getDrawable(1) instanceof ColorDrawable && ((ColorDrawable)layer.getDrawable(0)).getColor()==color &&
            ((ColorDrawable)layer.getDrawable(1)).getColor()==mask;
    }
    private void preview(boolean showing,int color,int mask) throws Exception {
        check(ui(()->{
            Object owner=tint();View sample=(View)field(owner,"sample"), decor=(View)field(owner,"decor");
            if(!(sample.getBackground() instanceof ColorDrawable)||((ColorDrawable)sample.getBackground()).getColor()!=0xffffffff
                || decor!=page.getWindow().getDecorView() || !sample.isAttachedToWindow() || sample.getRootView()!=decor
                || !(Boolean.valueOf(showing).equals(field(owner,"tintShowing"))))return false;
            android.graphics.drawable.Drawable owned=(android.graphics.drawable.Drawable)field(owner,"windowTint");
            if(showing)return decor.hasWindowFocus() && sample.getForeground()==null &&
                layers(owned,color,mask)&&owned.getBounds().equals(new android.graphics.Rect(0,0,decor.getWidth(),decor.getHeight()));
            return layers(sample.getForeground(),color,mask);
        }));
    }
    private void author() throws Exception {
        stage="tint-initial";cards(0);checkAxis(STRENGTH,50);checkAxis(DIM,0);
        boolean initial=ui(toggle()::isChecked);state=initial?"INITIAL_ON":"INITIAL_OFF";
        preview(initial,0x33ffac25,0);
        stage="tint-off-slate";warm(false);color(2);
        chooseAxis(STRENGTH,25);checkAxis(DIM,0);
        chooseAxis(DIM,75);checkAxis(STRENGTH,25);
        preview(false,0x19333541,0x99000000);
        stage="tint-on";warm(true);preview(true,0x19333541,0x99000000);
        stage="tint-help";click(this::page,idIs("launcher_tint_help"));
        View helpRoot=await(this::dialog,v->v instanceof Button&&string("tint_help_ok").contentEquals(((Button)v).getText()));
        check(ui(()->helpRoot.getRootView()!=page.getWindow().getDecorView()&&!page.getWindow().getDecorView().hasWindowFocus()&&helpRoot.hasWindowFocus()));
        preview(false,0x19333541,0x99000000);
        click(this::dialog,text(string("tint_help_ok")));
        await(this::page,idIs("launcher_tint_help"));preview(true,0x19333541,0x99000000);
        stage="tint-off-back";warm(false);preview(false,0x19333541,0x99000000);
        commitAndReturn();cards(2);checkAxis(STRENGTH,25);checkAxis(DIM,75);check(!ui(toggle()::isChecked));
        stage="tint-independent";chooseAxis(DIM,40);checkAxis(STRENGTH,25);
        preview(false,0x19333541,0x51000000);warm(true);preview(true,0x19333541,0x51000000);
        commitAndReturn();cards(2);checkAxis(STRENGTH,25);checkAxis(DIM,40);check(ui(toggle()::isChecked));preview(true,0x19333541,0x51000000);
    }
    private void cold() throws Exception {
        stage="cold-eye";cards(2);checkAxis(STRENGTH,25);checkAxis(DIM,40);
        check(ui(toggle()::isChecked));preview(true,0x19333541,0x51000000);state="COLD_ON";
        stage="cold-root";commitAndReturn();preview(true,0x19333541,0x51000000);
    }
}
