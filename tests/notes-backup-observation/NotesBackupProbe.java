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
public final class NotesBackupProbe extends Instrumentation {
    private static final String PKG = "org.mimikko.launcher";
    private String kind="todo";
    private static final String NAME="Synthetic Notes Probe";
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
        stage="seed-memos";
        row(string("book_memos"));list();
        saveMemo("(Inbox)");saveMemo("(Inbox)");saveMemo("erase");
        kind="note";row("erase");erase(input(null));back();list("(2)","(Inbox)","(Inbox)(1)");
        stage="seed-checklist";
        changeCategory("book_lists");list();create("todo");
        write(input(string("todo_title")),"Tasks");
        write(input(string("todo_row",1)),"Alpha");
        stage="seed-add-row";click(this::editor,button("todo_insert"));
        stage="seed-second-row";write(input(string("todo_row",2)),"Beta");
        stage="seed-check-row";
        EditText second=input(string("todo_row",2));
        ui(()->{getTargetContext().getSystemService(android.view.inputmethod.InputMethodManager.class).hideSoftInputFromWindow(second.getWindowToken(),0);return true;});
        CheckBox mark=(CheckBox)await(this::editor,desc(string("todo_check",2)));
        check(ui(()->!mark.isChecked()&&mark.isEnabled()&&mark.hasWindowFocus()));
        ui(()->{mark.performClick();return true;}); // CompoundButton may return false despite toggling.
        check(ui(mark::isChecked));
        stage="seed-close-checklist";back();list("Tasks");
        finishPage();
    }
    private void shelf() throws Exception {
        child(idIs("launcher_settings_backups"));
        await(this::page,button("desktop_save"));
    }
    private Choose namedShelf() {String label=NAME+".mmd\n"+string("snapshot_notes");return v->v instanceof Button && label.contentEquals(((Button)v).getText());}
    private Choose counts() {return textAny(string("notes_backup_counts",0,3,1));}
    private void reviewCreate() throws Exception {
        action("snapshot_save_device");
        await(this::page,counts());checks++;secure();
        await(this::page,button("notes_backup_save_here"));
    }
    private void assertOriginsWithoutCopies() throws Exception {
        stage="cancel-preserves-origins";
        launchNotebook();row(string("book_memos"));list("(2)","(Inbox)","(Inbox)(1)");
        changeCategory("book_lists");list("Tasks");finishPage();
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
    private void author() throws Exception {
        seed();
        stage="open-shelf";launchSettings();shelf();
        Activity shelf=page;see(string("snapshot_device_empty"));
        stage="create-form";child(button("desktop_save"));
        EditText name=(EditText)await(this::page,idIs("snapshot_new_name"));write(name,NAME);
        setBox("snapshot_home",false);setBox("snapshot_settings",false);setBox("snapshot_wallpaper",false);
        setBox("snapshot_notes",true);
        View external=await(this::page,v->v instanceof Button && string("snapshot_new_destination").contentEquals(((Button)v).getText()));
        check(ui(()->!external.isEnabled()));
        stage="cancel-create";reviewCreate();click(this::page,v->v instanceof Button && v.isEnabled() && page.getString(android.R.string.cancel).contentEquals(((Button)v).getText()));
        await(this::page,button("snapshot_save_device"));
        // Both ordinary and protected review use the same localized caption. After cancellation
        // there must be exactly one visible Save, the ordinary form, with secure review retired.
        check(ui(()->{List<View> found=new ArrayList<>();scan(page(),textAny(string("notes_backup_save_here")),found);return found.size()==1&&found.get(0).isEnabled()&&(page.getWindow().getAttributes().flags&WindowManager.LayoutParams.FLAG_SECURE)==0;}));
        finishPage();page=shelf;see(string("snapshot_device_empty"));
        stage="save-notes";child(button("desktop_save"));write((EditText)await(this::page,idIs("snapshot_new_name")),NAME);
        setBox("snapshot_home",false);setBox("snapshot_settings",false);setBox("snapshot_notes",true);setBox("snapshot_wallpaper",false);
        reviewCreate();action("notes_backup_save_here");page=shelf;stage="saved-shelf-record";await(this::page,namedShelf());checks++;
        stage="share-absent";
        View item=await(this::page,namedShelf());check(ui(()->item.isEnabled()&&item.performLongClick()));
        WindowSource sheet=()->modal(field(field(page,"backupShelf"),"actions"));
        await(sheet,idIs("backup_shelf_action_restore"));
        check(ui(()->{View v=sheet.root().findViewById(id("backup_shelf_action_share","id"));return v!=null&&v.getVisibility()==View.GONE;}));
        sendKeyDownUpSync(android.view.KeyEvent.KEYCODE_BACK);await(this::page,namedShelf());
        stage="cancel-restore";reviewRestore();action("snapshot_restore_back");
        await(this::page,button("snapshot_restore_review"));click(this::page,text(page.getString(android.R.string.cancel)));await(this::page,namedShelf());
        assertOriginsWithoutCopies();
        page=shelf;stage="confirm-restore";reviewRestore();action("snapshot_device_restore");see(string("snapshot_restore_complete"));see(string("notes_backup_restored"));
        click(this::page,text(page.getString(android.R.string.ok)));await(this::page,namedShelf());
        stage="restored-notebook";launchNotebook();verifyImported();finishPage();page=shelf;
    }
    private String folderLabel() {return string("book_folder_row",string("notes_backup_folder"));}
    private void verifyChecklist() throws Exception {
        kind="todo";row("Tasks");fieldIs(input(string("todo_title")),"Tasks");
        fieldIs(input(string("todo_row",1)),"Alpha");fieldIs(input(string("todo_row",2)),"Beta");
        for(int i=1;i<=2;i++){
            View v=await(this::editor,desc(string("todo_check",i)));final boolean checked=i==2;
            check(ui(()->v instanceof CheckBox && ((CheckBox)v).isChecked()==checked));
        }
        back();
    }
    private void verifyMemos() throws Exception {
        kind="note";row("(2)");fieldIs(input(null),"");back();
        for(String s:new String[]{"(Inbox)","(Inbox)(1)"}) {row(s);fieldIs(input(null),"(Inbox)");back();}
    }
    private void verifyImported() throws Exception {
        row(string("book_memos"));list("(2)","(Inbox)","(Inbox)(1)",folderLabel());verifyMemos();
        row(folderLabel());list("(2)","(Inbox)","(Inbox)(1)");verifyMemos();
        action("book_back");changeCategory("book_lists");list("Tasks",folderLabel());verifyChecklist();
        row(folderLabel());list("Tasks");verifyChecklist();
    }
    private void cold() throws Exception {
        stage="cold-imported";verifyImported();finishPage();
        stage="cold-shelf";launchSettings();shelf();await(this::page,namedShelf());checks++;
    }
}
