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
public final class NotebookProbe extends Instrumentation {
    private static final String PKG = "org.mimikko.launcher";
    private String kind="todo";
    private Bundle options;
    private Activity page;
    private String stage = "target";
    private int checks;
    private final java.util.concurrent.atomic.AtomicInteger pauses=new java.util.concurrent.atomic.AtomicInteger();
    private final java.util.concurrent.atomic.AtomicInteger resumes=new java.util.concurrent.atomic.AtomicInteger();

    @Override public void onCreate(Bundle args) { super.onCreate(args); options = args; start(); }

    @Override public void onStart() {
        Bundle result = new Bundle();
        try {
            Context ctx = getTargetContext();
            check(Build.VERSION.SDK_INT == 28 && PKG.equals(ctx.getPackageName()));
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            check(ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") != PackageManager.PERMISSION_GRANTED);
            check(ctx.checkSelfPermission("android.permission.RECORD_AUDIO") != PackageManager.PERMISSION_GRANTED);
            Intent route = new Intent().setClassName(PKG, "org.mimikko.launcher.planner.PlannerActivity")
                    .putExtra("open_notebook", true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            page = startActivitySync(route);
            waitForIdleSync();
            check(page.getComponentName().equals(route.getComponent()));
            check((page.getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) != 0);
            page.getApplication().registerActivityLifecycleCallbacks(new android.app.Application.ActivityLifecycleCallbacks(){
                public void onActivityPaused(Activity a){if(a==page)pauses.incrementAndGet();}
                public void onActivityResumed(Activity a){if(a==page)resumes.incrementAndGet();}
                public void onActivityCreated(Activity a,Bundle s){} public void onActivityStarted(Activity a){}
                public void onActivityStopped(Activity a){} public void onActivitySaveInstanceState(Activity a,Bundle s){}
                public void onActivityDestroyed(Activity a){}
            });
            String phase = options.getString("phase", "");
            if (phase.equals("author")) author(); else if (phase.equals("cold")) cold(); else throw new AssertionError();
            stage = "cleanup";
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(() -> { page.finish(); return true; });
            result.putString("probe", "PASS_" + phase);
            result.putInt("checks", checks);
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

    private View editor() throws Exception {
        Object owner=field(field(page,"actions"),kind);
        Object obj=field(owner,"dialog");
        if (!(obj instanceof Dialog)) return null;
        Dialog d=(Dialog)obj;
        if (!"org.mimikko.launcher.planner.NotebookEditorDialog".equals(d.getClass().getName()) ||
            d.getWindow()==null || (d.getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE)==0)
            throw new AssertionError();
        return modal(d);
    }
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

    private static String chars(CharSequence s) { return s==null ? "" : s.toString(); }
    private Choose desc(String s) { return v->v.isEnabled() && s.equals(chars(v.getContentDescription())); }
    private void create(String type) throws Exception {
        kind=type;
        String selected=string("plan_"+type), alt=string(type.equals("note")?"plan_todo":"plan_note");
        String target=string("book_create",selected);
        View add=await(this::page,v->v instanceof Button && (target.equals(chars(v.getContentDescription()))
                || string("book_create",alt).equals(chars(v.getContentDescription()))));
        if(!target.equals(ui(()->chars(add.getContentDescription())))) {
            click(this::page,desc(string("book_choice",alt)));
            click(this::page,desc(string("book_fab_use",selected)));
        }
        click(this::page,desc(target));
        await(this::editor,v->v.getId()==id("todo_editor_back","id")); checks++;
    }
    private void back() throws Exception {
        click(this::editor,v->v.getId()==id("todo_editor_back","id"));
        await(this::page,v->v.getId()==android.R.id.content);
    }
    private View titleCell(String name) throws Exception {
        return await(this::page,v->v.getId()==id("book_row_title","id") && v instanceof TextView
                && name.contentEquals(((TextView)v).getText()));
    }
    private void row(String label) throws Exception {
        SystemClock.sleep(430); // Respect actual 400 ms consecutive-row click guard.
        View current=titleCell(label);
        check(ui(()->{
            View v=current;
            while(!v.isClickable() && v.getParent() instanceof View) v=(View)v.getParent();
            return v.isAttachedToWindow() && v.isShown() && v.hasWindowFocus() && v.isEnabled() && v.performClick();
        }));
    }
    private void list(String... labels) throws Exception {
        java.util.List<String> expected=new ArrayList<>(java.util.Arrays.asList(labels));
        java.util.Collections.sort(expected);
        if(labels.length==0) await(this::page,v->v instanceof TextView && string("book_empty").contentEquals(((TextView)v).getText()));
        else titleCell(labels[0]);
        check(ui(()->{
            List<View> found=new ArrayList<>();
            scan(page(),v->v instanceof TextView && v.getId()==id("book_row_title","id"),found);
            List<String> actual=new ArrayList<>(); for(View v:found) actual.add(chars(((TextView)v).getText()));
            java.util.Collections.sort(actual); return actual.equals(expected);
        }));
    }
    private EditText input(String key) throws Exception {
        return (EditText)await(this::editor,v->v instanceof EditText && (key==null ?
            v.getClass().getName().equals("org.mimikko.launcher.planner.NoteField")
            : key.equals(chars(((EditText)v).getHint()))));
    }
    private void write(EditText f,String s) throws Exception {
        check(ui(()->{
            if(!f.isShown() || !f.hasWindowFocus() || !f.requestFocus()) return false;
            f.getText().replace(0,f.length(),s);
            return s.contentEquals(f.getText());
        }));
    }
    private void erase(EditText f) throws Exception {
        check(ui(()->{
            if(!f.requestFocus() || !f.isShown() || !f.hasWindowFocus() || f.length()==0) return false;
            if(!f.onTextContextMenuItem(android.R.id.selectAll) || f.getSelectionStart()!=0 ||
                    f.getSelectionEnd()!=f.length()) return false;
            return true;
        }));
        // API 28 BaseInputConnection.sendKeyEvent returns false even after dispatch.
        // Observe the real focused field after a platform Delete key sequence instead.
        sendKeyDownUpSync(android.view.KeyEvent.KEYCODE_DEL);
        long end=SystemClock.uptimeMillis()+2000;
        while(SystemClock.uptimeMillis()<end && ui(()->f.length())!=0) SystemClock.sleep(50);
        check(ui(()->f.length()==0));
    }
    private void fieldIs(EditText f,String value) throws Exception {
        check(ui(()->f.isShown() && f.hasWindowFocus() && value.contentEquals(f.getText())));
    }
    private void cover() throws Exception {
        Context ctx=getTargetContext();
        String pkg="com.android.settings";
        Intent settings=new Intent(Settings.ACTION_SETTINGS).setPackage(pkg);
        android.content.ComponentName component=settings.resolveActivity(ctx.getPackageManager());
        check(component!=null && pkg.equals(component.getPackageName()));
        settings.setComponent(component);
        UiAutomation auto=getUiAutomation();
        int oldPause=pauses.get(),oldResume=resumes.get();
        ui(()->{page.startActivity(settings);return true;});
        long end=SystemClock.uptimeMillis()+8000;
        boolean front=false;
        while(SystemClock.uptimeMillis()<end && !front) {
            AccessibilityNodeInfo root=auto.getRootInActiveWindow();
            if(root!=null) {front=pkg.equals(chars(root.getPackageName()));root.recycle();}
            if(!front) SystemClock.sleep(80);
        }
        check(front && pauses.get()==oldPause+1);
        check(auto.performGlobalAction(AccessibilityService.GLOBAL_ACTION_BACK));
        await(this::editor,v->v.getId()==id("todo_editor_back","id"));
        check(resumes.get()==oldResume+1);
    }
    // No dump, mutation, or unconstrained reads. The ID is recovered only from the one exact synthetic
    // kind/parent/title; subsequent version checks additionally require its ID and same owner.
    private long[] receipt(String type,int parentId,String label,long priorId) {
        android.database.sqlite.SQLiteDatabase db=android.database.sqlite.SQLiteDatabase.openDatabase(
            getTargetContext().getDatabasePath("planner.db").getPath(),null,android.database.sqlite.SQLiteDatabase.OPEN_READONLY);
        try(android.database.Cursor c=db.rawQuery("SELECT id,version FROM entries WHERE kind=? AND note_parent=? AND body=?"
                +(priorId>0?" AND id=?":""),priorId>0?new String[]{type,""+parentId,label,""+priorId}:
                    new String[]{type,""+parentId,label})) {
            check(c.moveToFirst()); long[] r={c.getLong(0),c.getLong(1)}; check(!c.moveToNext()); return r;
        } finally {db.close();}
    }
    private void changeCategory(String key) throws Exception {
        click(this::page,text(string("book_back")));row(string(key));
    }
    private void saveMemo(String contents) throws Exception {
        create("note");write(input(null),contents);back();
    }
    private void author() throws Exception {
        stage="checklist-category";row(string("book_lists")); list();
        stage="title-only-fresh";create("todo");write(input(string("todo_title")),"Title only");back();list();
        stage="alpha-cover";create("todo");EditText title=input(string("todo_title")), line=input(string("todo_row",1));
        write(line,"Alpha");cover();fieldIs(title,"");fieldIs(line,"Alpha");
        long[] alpha=receipt("TODO",-101,"Alpha",0);
        stage="unchanged-cover";write(title,"Temporary");erase(title);cover();fieldIs(title,"");
        check(receipt("TODO",-101,"Alpha",alpha[0])[1]==alpha[1]);
        stage="beta-cover";write(line,"Beta");cover();fieldIs(title,"");fieldIs(line,"Beta");
        check(receipt("TODO",-101,"Beta",alpha[0])[1]==alpha[1]+1);back();list("Beta");
        stage="empty-rows-back";row("Beta");fieldIs(input(string("todo_title")),"Beta");
        line=input(string("todo_row",1));fieldIs(line,"Beta");erase(line);back();list("Beta");
        check(receipt("TODO",-101,"Beta",alpha[0])[1]==alpha[1]+1);
        stage="memo-category";changeCategory("book_memos");list();
        stage="untouched-memo";create("note");fieldIs(input(null),"");back();list();
        stage="ordinary-empty";saveMemo("Plain");list("Plain");long[] plain=receipt("NOTE",-100,"Plain",0);
        row("Plain");erase(input(null));back();list("");check(receipt("NOTE",-100,"",plain[0])[1]==plain[1]+1);
        row("");fieldIs(input(null),"");back();list("");
        stage="sibling-memos";saveMemo("(Inbox)");saveMemo("(Inbox)");list("","(Inbox)","(Inbox)(1)");
        saveMemo("erase");list("","erase","(Inbox)","(Inbox)(1)");long[] before=receipt("NOTE",-100,"erase",0);
        stage="erased-memo";row("erase");erase(input(null));back();list("","(2)","(Inbox)","(Inbox)(1)");
        check(receipt("NOTE",-100,"(2)",before[0])[1]==before[1]+1);
        row("(2)");fieldIs(input(null),"");back();list("","(2)","(Inbox)","(Inbox)(1)");
    }
    private void cold() throws Exception {
        stage="cold-checklist";row(string("book_lists"));list("Beta");kind="todo";
        row("Beta");fieldIs(input(string("todo_title")),"Beta");fieldIs(input(string("todo_row",1)),"Beta");back();
        stage="cold-memo";changeCategory("book_memos");list("","(2)","(Inbox)","(Inbox)(1)");
        kind="note";row("(2)");fieldIs(input(null),"");back();row("");fieldIs(input(null),"");back();
    }
}
