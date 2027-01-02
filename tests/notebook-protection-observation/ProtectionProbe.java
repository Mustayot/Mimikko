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
public final class ProtectionProbe extends Instrumentation {
    private static final String PKG = "org.mimikko.launcher";
    private String kind="todo";
    private static final String NAME="Synthetic Before Lock";
    private static final String DENIED="Synthetic During Lock";
    private static final String MARK="SyntheticPrivateMarker";
    private static final String TASK="Synthetic Checklist";
    private static final String DESKTOP="com.android.launcher3.DesktopTools";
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
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            check(ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") != PackageManager.PERMISSION_GRANTED);
            check(ctx.checkSelfPermission("android.permission.RECORD_AUDIO") != PackageManager.PERMISSION_GRANTED);
            String phase = options.getString("phase", "");
            launchNotebook();
            if (phase.equals("seed")) {seed();mark("backup-before-lock");saveBeforeLock();}
            else if (phase.equals("author")) author(); else if (phase.equals("denial")) denial();
            else if (phase.equals("restore")) restore();
            else if (phase.equals("cold")) cold(); else throw new AssertionError();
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
    private void mark(String fixed) {
        stage=fixed;
        Bundle note=new Bundle();note.putString("stage",fixed);note.putInt("count",checks);
        sendStatus(0,note);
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
    private void changeCategory(String key) throws Exception {
        click(this::page,text(string("book_back")));row(string(key));
    }
    private void saveMemo(String contents) throws Exception {
        create("note");write(input(null),contents);back();
    }

    private void launchNotebook() throws Exception {
        Intent route=new Intent().setClassName(PKG,"org.mimikko.launcher.planner.PlannerActivity")
                .putExtra("open_notebook",true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        page=startActivitySync(route); waitForIdleSync();
        check(page.getComponentName().equals(route.getComponent()));
        secure();
    }
    private void secure() throws Exception {
        check(ui(()->(page.getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE)!=0));
    }
    private void launchSettings() throws Exception {
        Intent route=new Intent().setClassName(PKG,DESKTOP).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        page=startActivitySync(route); waitForIdleSync(); check(page.getComponentName().equals(route.getComponent()));
    }
    private void finishPage() throws Exception {
        Activity old=page; ui(()->{old.finish();return true;}); waitForIdleSync();
    }
    private void child(Choose clicker) throws Exception {
        Activity prior=page;
        ActivityMonitor monitor=addMonitor(DESKTOP,null,false);
        try {
            click(this::page,clicker);
            Activity next=waitForMonitorWithTimeout(monitor,7000);
            check(next!=null && next!=prior && DESKTOP.equals(next.getClass().getName()));
            page=next;
            waitForIdleSync();
        } finally {removeMonitor(monitor);}
    }
    private Choose idIs(String key) {return v->v.getId()==id(key,"id");}
    private Choose button(String key) {String s=string(key);return v->v instanceof Button && v.isEnabled() && s.contentEquals(((Button)v).getText());}
    private Choose textAny(String s) {return v->v instanceof TextView && s.contentEquals(((TextView)v).getText());}
    private void see(String s) throws Exception {await(this::page,textAny(s));checks++;}
    private void action(String key) throws Exception {click(this::page,button(key));}
    private CheckBox box(String key) throws Exception {
        String s=string(key);return (CheckBox)await(this::page,v->v instanceof CheckBox && s.contentEquals(((CheckBox)v).getText()));
    }
    private void setBox(String key,boolean want) throws Exception {
        CheckBox v=box(key);
        if(ui(v::isChecked)!=want) {
            check(ui(()->v.isAttachedToWindow()&&v.isEnabled()&&v.hasWindowFocus()&&reveal(v)));
            ui(()->{v.performClick();return true;});
        }
        check(ui(v::isChecked)==want);
    }
    private void seed() throws Exception {
        mark("seed-memo");row(string("book_memos"));list();saveMemo(MARK);list(MARK);
        mark("seed-checklist");changeCategory("book_lists");list();create("todo");
        write(input(string("todo_title")),TASK);
        write(input(string("todo_row",1)),"Synthetic task");back();list(TASK);finishPage();
    }
    private void shelf() throws Exception {
        child(idIs("launcher_settings_backups"));
        await(this::page,button("desktop_save"));
    }
    private Choose namedShelf() {String label=NAME+".mmd\n"+string("snapshot_notes");return v->v instanceof Button && label.contentEquals(((Button)v).getText());}
    private Choose counts() {return textAny(string("notes_backup_counts",0,1,1));}
    private void reviewCreate() throws Exception {
        action("snapshot_save_device");
        await(this::page,counts());checks++;secure();
        await(this::page,button("notes_backup_save_here"));
    }
    private void reviewRestore() throws Exception {
        click(this::page,namedShelf());
        await(this::page,button("snapshot_restore_review"));secure();
        String[] scope={"snapshot_home","snapshot_settings","snapshot_wallpaper","snapshot_notes"};
        for(int k=0;k<scope.length;k++){
            CheckBox v=box(scope[k]);final boolean wanted=k==3;
            check(ui(()->v.isChecked()==wanted && (wanted || !v.isEnabled())));
        }
        action("snapshot_restore_review");
        await(this::page,counts());checks++;secure();see(string("notes_backup_copy_only"));
        see(string("notes_backup_memo_target",string("notes_backup_folder")));
        see(string("notes_backup_todo_target",string("notes_backup_folder")));
        await(this::page,button("snapshot_device_restore"));
    }

    private void setNotesOnly(String name) throws Exception {
        child(button("desktop_save"));write((EditText)await(this::page,idIs("snapshot_new_name")),name);
        setBox("snapshot_home",false);setBox("snapshot_settings",false);setBox("snapshot_notes",true);setBox("snapshot_wallpaper",false);
        View external=await(this::page,v->v instanceof Button && string("snapshot_new_destination").contentEquals(((Button)v).getText()));
        check(ui(()->!external.isEnabled()));
    }
    private WindowSource menu() {return ()->secureModal(field(field(page,"actions"),"notebookQuestion"));}
    private View secureModal(Object object) {
        View root=modal(object);
        if(root!=null)check((((Dialog)object).getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE)!=0);
        return root;
    }
    private View pinWindow() throws Exception {return secureModal(field(field(field(page,"notebook"),"pinPrompt"),"dialog"));}
    private void longRow(String label) throws Exception {
        View cell=titleCell(label);
        check(ui(()->{
            View v=cell;
            while(!v.isLongClickable() && v.getParent() instanceof View)v=(View)v.getParent();
            return v.isAttachedToWindow()&&v.isShown()&&v.hasWindowFocus()&&v.isEnabled()&&v.performLongClick();
        }));
    }
    private void lockAction(String label,String key) throws Exception {
        longRow(label);
        String action=string(key);
        android.widget.ListView list=(android.widget.ListView)await(menu(),v->v instanceof android.widget.ListView);
        int selected=-1;
        for(int i=0;i<ui(list::getCount);i++){
            final int k=i;
            if(action.equals(ui(()->list.getItemAtPosition(k).toString())))selected=i;
        }
        check(selected>=0);
        final int pos=selected;
        ui(()->{list.setSelection(pos);return true;});
        long end=SystemClock.uptimeMillis()+2000;
        View found=null;
        while(found==null&&SystemClock.uptimeMillis()<end){
            found=ui(()->list.getChildAt(pos-list.getFirstVisiblePosition()));
            if(found==null)SystemClock.sleep(70);
        }
        check(found!=null);View chosen=found;
        check(ui(()->chosen.isShown()&&list.hasWindowFocus()&&list.performItemClick(chosen,pos,list.getItemIdAtPosition(pos))));
    }
    private EditText pinInput(String prompt) throws Exception {
        EditText v=(EditText)await(this::pinWindow,w->w instanceof EditText &&
            string(prompt).equals(chars(w.getContentDescription())));
        check(ui(()->v.getTransformationMethod() instanceof android.text.method.PasswordTransformationMethod
            && !v.isSaveEnabled() && v.getImportantForAutofill()==View.IMPORTANT_FOR_AUTOFILL_NO
            && (v.getImeOptions()&android.view.inputmethod.EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING)!=0));
        return v;
    }
    private void submitPin(String prompt,boolean valid) throws Exception {
        EditText v=pinInput(prompt);
        // Synthetic disposable input only. Never log/read a verifier or copy the entered digits.
        char[] chars=new char[4];
        for(int i=0;i<chars.length;i++) chars[i]=Character.forDigit((2+3*i)%10,10);
        if(!valid)chars[0]=Character.forDigit(1,10);
        try { check(ui(()->{
            if(!v.hasWindowFocus()||!v.isShown()||!v.requestFocus())return false;
            v.getText().replace(0,v.length(),java.nio.CharBuffer.wrap(chars));
            return v.length()==4;
        })); } finally {java.util.Arrays.fill(chars,'\0');}
        click(this::pinWindow,text(page.getString(android.R.string.ok)));
    }
    private void redacted(String... extra) throws Exception {
        String[] labels=new String[extra.length+1];
        labels[0]=string("book_locked");System.arraycopy(extra,0,labels,1,extra.length);
        list(labels);
        check(ui(()->{
            List<View> nodes=new ArrayList<>();scan(page(),v->true,nodes);
            for(View v:nodes) {
                if(v instanceof TextView && chars(((TextView)v).getText()).contains(MARK))return false;
                if(chars(v.getContentDescription()).contains(MARK))return false;
            }
            return true;
        }));
    }
    private void noSearchLeak() throws Exception {
        click(this::page,button("book_search"));
        EditText search=(EditText)await(this::page,v->v instanceof EditText && string("book_search").equals(chars(((EditText)v).getHint())));
        write(search,MARK);action("book_search");
        await(this::page,textAny(string("book_no_results")));checks++;
        check(ui(()->{
            List<View> nodes=new ArrayList<>();scan(page(),v->v.getId()==id("book_row_title","id"),nodes);return nodes.isEmpty();
        }));
        click(this::page,button("book_files"));
        redacted();
    }
    private void openProtected() throws Exception {
        kind="note";row(string("book_locked"));pinInput("book_pin_enter");submitPin("book_pin_enter",true);
        fieldIs(input(null),MARK);
    }
    private void checkCover() throws Exception {
        Context ctx=getTargetContext();
        String pkg="com.android.settings";
        Intent settings=new Intent(Settings.ACTION_SETTINGS).setPackage(pkg);
        android.content.ComponentName component=settings.resolveActivity(ctx.getPackageManager());
        check(component!=null&&pkg.equals(component.getPackageName()));
        settings.setComponent(component);
        final java.util.concurrent.atomic.AtomicInteger paused=new java.util.concurrent.atomic.AtomicInteger();
        final java.util.concurrent.atomic.AtomicInteger resumed=new java.util.concurrent.atomic.AtomicInteger();
        Activity exact=page;
        android.app.Application.ActivityLifecycleCallbacks callbacks=new android.app.Application.ActivityLifecycleCallbacks(){
            public void onActivityPaused(Activity a){if(a==exact)paused.incrementAndGet();}
            public void onActivityResumed(Activity a){if(a==exact)resumed.incrementAndGet();}
            public void onActivityCreated(Activity a,Bundle b){}public void onActivityStarted(Activity a){}
            public void onActivityStopped(Activity a){}public void onActivitySaveInstanceState(Activity a,Bundle b){}
            public void onActivityDestroyed(Activity a){}
        };
        ui(()->{exact.getApplication().registerActivityLifecycleCallbacks(callbacks);return true;});
        UiAutomation auto=getUiAutomation();
        try{
            ui(()->{exact.startActivity(settings);return true;});
            long end=SystemClock.uptimeMillis()+7000;boolean front=false;
            while(SystemClock.uptimeMillis()<end&&!front){
                AccessibilityNodeInfo r=auto.getRootInActiveWindow();
                if(r!=null){front=pkg.equals(chars(r.getPackageName()));r.recycle();}
                if(!front)SystemClock.sleep(80);
            }
            check(front&&paused.get()==1);
            check(auto.performGlobalAction(AccessibilityService.GLOBAL_ACTION_BACK));
            titleCell(string("book_locked"));check(resumed.get()==1&&ui(()->editor()==null));
            redacted();
        } finally {ui(()->{exact.getApplication().unregisterActivityLifecycleCallbacks(callbacks);return true;});}
    }
    private void saveBeforeLock() throws Exception {
        launchSettings();shelf();
        Activity shelf=page;see(string("snapshot_device_empty"));
        setNotesOnly(NAME);reviewCreate();action("notes_backup_save_here");page=shelf;
        await(this::page,namedShelf());checks++;
        finishPage();
    }
    private void refuseExport() throws Exception {
        launchSettings();shelf();Activity shelf=page;
        await(this::page,namedShelf());setNotesOnly(DENIED);
        action("snapshot_save_device");
        see(string("snapshot_new_notes_unavailable"));
        await(this::page,button("snapshot_save_device"));
        check(ui(()->{
            List<View> found=new ArrayList<>();scan(page(),textAny(string("notes_backup_save_here")),found);
            return found.size()==1&&found.get(0).isEnabled()&&(page.getWindow().getAttributes().flags&WindowManager.LayoutParams.FLAG_SECURE)==0;
        }));
        finishPage();page=shelf;await(this::page,namedShelf());
        check(ui(()->{
            List<View> f=new ArrayList<>();scan(page(),v->v instanceof Button&&chars(((Button)v).getText()).startsWith(DENIED+".mmd"),f);
            return f.isEmpty();
        }));
        finishPage();
    }
    private void restoreBeforeLock() throws Exception {
        launchSettings();shelf();reviewRestore();action("snapshot_device_restore");
        see(string("snapshot_restore_complete"));see(string("notes_backup_restored"));
        click(this::page,text(page.getString(android.R.string.ok)));await(this::page,namedShelf());finishPage();
    }
    private void author() throws Exception {
        mark("lock-setup");row(string("book_memos"));list(MARK);
        lockAction(MARK,"book_lock_action");submitPin("book_pin_setup",true);submitPin("book_pin_again",true);
        redacted();
        mark("protected-search");noSearchLeak();
        mark("cancel-challenge");row(string("book_locked"));pinInput("book_pin_enter");
        click(this::pinWindow,text(page.getString(android.R.string.cancel)));redacted();
        mark("wrong-pin-once");row(string("book_locked"));submitPin("book_pin_enter",false);
        EditText field=pinInput("book_pin_enter");
        long end=SystemClock.uptimeMillis()+7000;
        boolean refused=false;
        while(SystemClock.uptimeMillis()<end&&!refused){
            refused=ui(()->string("book_pin_rejected").equals(chars(field.getError()))&&field.length()==0);
            if(!refused)SystemClock.sleep(80);
        }
        check(refused);click(this::pinWindow,text(page.getString(android.R.string.cancel)));redacted();
        mark("ordinary-unlock-visit");openProtected();back();redacted();
        mark("ordinary-cover-retires");openProtected();checkCover();
    }
    private void denial() throws Exception {
        mark("backup-cold-redaction");row(string("book_memos"));redacted();finishPage();
        mark("refuse-locked-export");refuseExport();
    }
    private void restore() throws Exception {
        mark("restore-cold-redaction");row(string("book_memos"));redacted();finishPage();
        mark("restore-prior-private-copy");restoreBeforeLock();
        mark("copy-separate");launchNotebook();row(string("book_memos"));
        String folder=string("book_folder_row",string("notes_backup_folder"));
        redacted(folder);row(folder);list(MARK);kind="note";row(MARK);fieldIs(input(null),MARK);back();
        action("book_back");redacted(folder);changeCategory("book_lists");list(TASK,folder);
        row(folder);list(TASK);kind="todo";row(TASK);fieldIs(input(string("todo_row",1)),"Synthetic task");back();
    }
    private void cold() throws Exception {
        mark("cold-protection");row(string("book_memos"));
        String folder=string("book_folder_row",string("notes_backup_folder"));
        redacted(folder);openProtected();back();redacted(folder);
        mark("explicit-unlock");lockAction(string("book_locked"),"book_unlock_action");submitPin("book_pin_enter",true);
        list(MARK,folder);kind="note";row(MARK);fieldIs(input(null),MARK);back();finishPage();
        mark("export-after-unlock");launchSettings();shelf();Activity shelf=page;setNotesOnly(DENIED);
        action("snapshot_save_device");see(string("notes_backup_counts",2,2,2));secure();
        await(this::page,button("notes_backup_save_here"));
        click(this::page,v->v instanceof Button && v.isEnabled() && page.getString(android.R.string.cancel).contentEquals(((Button)v).getText()));
        await(this::page,button("snapshot_save_device"));finishPage();page=shelf;await(this::page,namedShelf());
        check(ui(()->{
            List<View> f=new ArrayList<>();scan(page(),v->v instanceof Button&&chars(((Button)v).getText()).startsWith(DENIED+".mmd"),f);
            return f.isEmpty();
        }));
    }
}
