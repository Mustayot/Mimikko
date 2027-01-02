package org.mimikko.observation;

import android.app.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.lang.reflect.Field;
import java.util.*;
import java.util.concurrent.*;

public final class SettingsBackupProbe extends Instrumentation {
    static final String PKG="org.mimikko.launcher", CLS="com.android.launcher3.DesktopTools", NAME="Synthetic settings snapshot.mmd";
    Activity root; Bundle opts; String stage="target", diagnostic="none", snapshotSha="none", lifecycle="none"; int checks;
    ShelfLife shelfLife;
    @Override public void onCreate(Bundle args){super.onCreate(args);opts=args;start();}
    @Override public void onStart(){
        Bundle result=new Bundle();
        try {
            Context ctx=getTargetContext();
            check(Build.VERSION.SDK_INT==28&&PKG.equals(ctx.getPackageName()));
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            check(ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE")!=PackageManager.PERMISSION_GRANTED);
            root=startActivitySync(new Intent().setClassName(PKG,CLS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            waitForIdleSync();check(root.getComponentName().getClassName().equals(CLS));
            String phase=opts.getString("phase","");
            if(phase.equals("author"))author();else if(phase.equals("cold"))cold();else throw new AssertionError();
            stage="cleanup";check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(()->{root.finish();return true;});
            result.putString("probe","PASS_"+phase);
            result.putInt("checks",checks);result.putString("diagnostic",diagnostic);result.putString("snapshot_sha",snapshotSha);result.putString("lifecycle",lifecycle);finish(Activity.RESULT_OK,result);
        }catch(Throwable failure){
            result.putString("probe","FAIL_"+stage);
            result.putInt("checks",checks);result.putString("diagnostic",diagnostic);result.putString("snapshot_sha",snapshotSha);result.putString("lifecycle",lifecycle);
            finish(Activity.RESULT_CANCELED,result);
        }
    }
    void check(boolean yes){if(!yes)throw new AssertionError();checks++;}
    <T>T ui(Callable<T> c)throws Exception{FutureTask<T> t=new FutureTask<>(c);runOnMainSync(t);return t.get();}
    interface WindowSource{View get()throws Exception;}
    interface Match{boolean test(View v);}
    View tree(Activity a){return a.getWindow().getDecorView();}
    WindowSource in(Activity a){return ()->tree(a);}
    private Object field(Object o,String key)throws Exception{
        if(o==null)return null;
        Field f=o.getClass().getDeclaredField(key);f.setAccessible(true);return f.get(o);
    }
    // Read the actual owner's dialog window only; no application state or preference writes.
    View picker(Activity a)throws Exception{
        Dialog d=(Dialog)field(field(a,"quickMenu"),"picker");
        return d!=null&&d.isShowing()?d.getWindow().getDecorView():null;
    }
    void scan(View v,Match m,List<View> out){
        if(v==null||!v.isShown())return;if(m.test(v))out.add(v);
        if(v instanceof ViewGroup){ViewGroup g=(ViewGroup)v;for(int i=0;i<g.getChildCount();i++)scan(g.getChildAt(i),m,out);}
    }
    List<View> find(View tree,Match m){List<View> out=new ArrayList<>();scan(tree,m,out);return out;}
    View await(WindowSource w,Match m)throws Exception{
        long limit=SystemClock.uptimeMillis()+12000;
        while(SystemClock.uptimeMillis()<limit){
            View v=ui(()->{View d=w.get();if(d==null||!d.hasWindowFocus())return null;
                List<View> found=find(d,m);return found.size()==1?found.get(0):null;});
            if(v!=null)return v;SystemClock.sleep(80);
        }throw new AssertionError();
    }
    int id(String k,String type){return root.getResources().getIdentifier(k,type,PKG);}
    String str(String k,Object... args){return root.getString(id(k,"string"),args);}
    Match text(String t){return v->v instanceof TextView&&t.contentEquals(((TextView)v).getText());}
    Match btn(String t){return v->v instanceof Button&&text(t).test(v);}
    Match key(String k){return v->v.getId()==id(k,"id");}
    Match desc(String d){return v->d.equals(v.getContentDescription());}
    void click(Activity a,Match m)throws Exception{tap(await(in(a),m));}
    void tap(View v)throws Exception{check(ui(()->v.isAttachedToWindow()&&v.isShown()&&v.hasWindowFocus()&&v.isEnabled()&&v.performClick()));}
    void expect(Activity a,Match m)throws Exception{await(in(a),m);checks++;}
    Activity child(Activity parent,Match target,String extra)throws Exception{
        // The same class implements every panel. Observe the exact new resumed
        // Activity and its original Intent selector, rather than class-only
        // monitor matches that may arrive from the parent's Back resume.
        View control=await(in(parent),target);
        Application owner=parent.getApplication();
        java.util.concurrent.LinkedBlockingQueue<Activity> found=new java.util.concurrent.LinkedBlockingQueue<>();
        Application.ActivityLifecycleCallbacks callbacks=new Application.ActivityLifecycleCallbacks(){
            @Override public void onActivityResumed(Activity a){
                if(a!=parent&&a.getComponentName().getClassName().equals(CLS)
                    &&a.getIntent().getBooleanExtra(extra,false)) found.offer(a);
            }
            @Override public void onActivityCreated(Activity a,Bundle b){}
            @Override public void onActivityStarted(Activity a){}
            @Override public void onActivityPaused(Activity a){}
            @Override public void onActivityStopped(Activity a){}
            @Override public void onActivitySaveInstanceState(Activity a,Bundle b){}
            @Override public void onActivityDestroyed(Activity a){}
        };
        ui(()->{owner.registerActivityLifecycleCallbacks(callbacks);return true;});
        try {
            tap(control);
            Activity child=found.poll(12000,TimeUnit.MILLISECONDS);
            check(child!=null&&child!=parent&&child.getIntent().getBooleanExtra(extra,false));
            check(child.getComponentName().getClassName().equals(CLS));
            return child;
        } finally {
            ui(()->{owner.unregisterActivityLifecycleCallbacks(callbacks);return true;});
        }
    }
    void back(Activity a)throws Exception{click(a,key("launcher_settings_back"));}
    Activity menu()throws Exception{return child(root,key("launcher_settings_shortcuts"),"quick_menu");}
    Activity shelf()throws Exception{return child(root,key("launcher_settings_backups"),"snapshot_panel");}
    Match row(String title,String value){return desc(str(title)+"\n"+str(value));}
    Match choiceRow(String title){return v->v.isClickable()&&v.getContentDescription()!=null
            &&v.getContentDescription().toString().startsWith(str(title)+"\n");}
    void choose(Activity a,String title,String prev,String wanted)throws Exception{
        click(a,row(title,prev));
        ListView list=(ListView)await(()->picker(a),key("launcher_choice_items"));
        check(ui(()->{
            List<View> matches=find(list,text(str(wanted)));
            if(matches.size()!=1)return false;View item=matches.get(0);
            // Resolve the actual ListView child and dispatch its ordinary item-click callback.
            while(item.getParent()!=list){if(!(item.getParent() instanceof View))return false;item=(View)item.getParent();}
            int pos=list.getPositionForView(item);
            return pos>=0&&list.hasWindowFocus()&&item.isShown()&&list.performItemClick(item,pos,list.getAdapter().getItemId(pos));
        }));
        expect(a,row(title,wanted));
    }
    String current(Activity a,String title)throws Exception{
        View row=await(in(a),choiceRow(title));
        return ui(()->row.getContentDescription().toString().substring(str(title).length()+1));
    }
    void set(Activity a,String title,String[] choices,String wanted)throws Exception{
        String c=current(a,title);for(String k:choices)if(str(k).equals(c)){
            if(!k.equals(wanted))choose(a,title,k,wanted);
            else expect(a,row(title,k));return;
        }
        throw new AssertionError();
    }
    void version(Activity a,String v)throws Exception{set(a,"home_menu_version",new String[]{"home_menu_old","home_menu_new"},v);}
    void speed(Activity a,String v)throws Exception{set(a,"home_menu_speed",new String[]{"home_menu_speed_default","home_menu_speed_middle","home_menu_speed_high"},v);}
    Match labels(){return v->v instanceof Switch&&text(str("home_menu_app_labels")).test(v);}
    // CompoundButton.performClick toggles and notifies OnCheckedChangeListener even
    // when View.performClick reports false (no separate OnClickListener installed).
    void toggleNative(CompoundButton control)throws Exception{
        check(ui(()->{
            if(!control.isAttachedToWindow()||!control.isShown()||!control.isEnabled()||!control.hasWindowFocus())return false;
            control.performClick();return true;
        }));
    }
    void setLabels(Activity a,boolean wanted)throws Exception{
        Switch b=(Switch)await(in(a),labels());
        if(ui(()->b.isChecked())!=wanted)toggleNative(b);
        check(ui(()->b.isChecked()==wanted));
    }
    void newState(Activity a,String desired,boolean wanted)throws Exception{
        expect(a,row("home_menu_version","home_menu_new"));
        expect(a,row("home_menu_speed",desired));
        Switch s=(Switch)await(in(a),labels());check(ui(()->s.isChecked()==wanted));
    }
    void oldState(Activity a)throws Exception{
        expect(a,row("home_menu_version","home_menu_old"));
        check(ui(()->find(tree(a),choiceRow("home_menu_speed")).isEmpty()&&find(tree(a),labels()).isEmpty()));
    }
    Match category(String k){return v->v instanceof CheckBox&&text(str(k)).test(v);}
    void category(Activity a,String k,boolean checked,boolean enabled)throws Exception{
        CheckBox b=(CheckBox)await(in(a),category(k));
        check(ui(()->b.isChecked()==checked&&b.isEnabled()==enabled));
    }
    Match savedRow(){return btn(NAME+"\n"+str("snapshot_settings"));}
    void options(Activity shelf)throws Exception{
        expect(shelf,btn(str("snapshot_restore_review")));
        category(shelf,"snapshot_home",false,false);category(shelf,"snapshot_settings",true,true);
        category(shelf,"snapshot_wallpaper",false,false);category(shelf,"snapshot_notes",false,false);
    }
    void review(Activity shelf)throws Exception{
        click(shelf,btn(str("snapshot_restore_review")));
        expect(shelf,btn(str("snapshot_device_restore")));
        expect(shelf,text(str("snapshot_menu_choice",str("home_menu_version"),str("home_menu_old"))));
        expect(shelf,text(str("snapshot_menu_choice",str("home_menu_speed"),str("home_menu_speed_high"))));
        expect(shelf,text("○ "+str("home_menu_app_labels")));
    }
    void author()throws Exception{
        stage="initial-menu";
        Activity a=menu();version(a,"home_menu_old");oldState(a);
        stage="write-preferences";version(a,"home_menu_new");speed(a,"home_menu_speed_high");setLabels(a,false);
        newState(a,"home_menu_speed_high",false);version(a,"home_menu_old");oldState(a);back(a);
        stage="private-backup";Activity shelf=shelf();
        shelfLife=new ShelfLife(shelf); shelfLife.bind();
        Activity form=child(shelf,btn(str("desktop_save")),"new_backup");
        EditText name=(EditText)await(in(form),key("snapshot_new_name"));
        ui(()->{name.setText(NAME);return true;});
        CheckBox home=(CheckBox)await(in(form),category("snapshot_home"));
        if(ui(()->home.isChecked()))toggleNative(home);
        category(form,"snapshot_home",false,true);
        category(form,"snapshot_settings",true,true);
        CheckBox wallpaper=(CheckBox)await(in(form),category("snapshot_wallpaper"));
        CheckBox notes=(CheckBox)await(in(form),category("snapshot_notes"));
        check(ui(()->!wallpaper.isChecked()&&!notes.isChecked()));
        stage="save-precondition";
        check(ui(()->NAME.contentEquals(name.getText())));
        java.io.File target=snapshotFile();
        check(!target.exists());
        click(form,btn(str("snapshot_save_device")));
        stage="saved-shelf";
        shelf=observeSave(form,shelf,target);back(shelf);
        stage="modify-settings";a=menu();version(a,"home_menu_new");speed(a,"home_menu_speed_default");setLabels(a,true);
        newState(a,"home_menu_speed_default",true);back(a);
        stage="restore-review";shelf=shelf();click(shelf,savedRow());options(shelf);review(shelf);
        stage="review-back";click(shelf,btn(str("snapshot_restore_back")));options(shelf);
        click(shelf,btn(root.getString(android.R.string.cancel)));expect(shelf,savedRow());back(shelf);
        stage="no-early-restore";a=menu();newState(a,"home_menu_speed_default",true);back(a);
        stage="explicit-restore";shelf=shelf();click(shelf,savedRow());options(shelf);review(shelf);
        click(shelf,btn(str("snapshot_device_restore")));
        expect(shelf,text(str("snapshot_restore_complete")));
        click(shelf,btn(root.getString(android.R.string.ok)));expect(shelf,savedRow());back(shelf);
        stage="restored-dormant";a=menu();oldState(a);version(a,"home_menu_new");
        newState(a,"home_menu_speed_high",false);version(a,"home_menu_old");oldState(a);back(a);
    }
    final class ShelfLife implements Application.ActivityLifecycleCallbacks {
        final Activity owner;
        int generation, finalGeneration, starts, resumes, pauses, stops;
        ShelfLife(Activity owner){this.owner=owner;}
        private int generation()throws Exception {
            return (Integer)field(field(owner,"backupShelf"),"generation");
        }
        void bind()throws Exception {
            ui(()->{generation=generation();owner.getApplication().registerActivityLifecycleCallbacks(this);return true;});
        }
        String finish()throws Exception {
            return ui(()->{
                owner.getApplication().unregisterActivityLifecycleCallbacks(this);
                finalGeneration=generation();
                return "before-"+generation+"-after-"+finalGeneration+"-starts-"+starts+"-resumes-"+resumes+"-pauses-"+pauses+"-stops-"+stops;
            });
        }
        public void onActivityCreated(Activity a,Bundle b){}
        public void onActivityStarted(Activity a){if(a==owner)starts++;}
        public void onActivityResumed(Activity a){if(a==owner)resumes++;}
        public void onActivityPaused(Activity a){if(a==owner)pauses++;}
        public void onActivityStopped(Activity a){if(a==owner)stops++;}
        public void onActivitySaveInstanceState(Activity a,Bundle b){}
        public void onActivityDestroyed(Activity a){}
    }

    private java.io.File snapshotFile(){
        return new java.io.File(new java.io.File(getTargetContext().getFilesDir(),"local_backups"),NAME);
    }
    private boolean present(Activity a,Match match){
        return !find(tree(a),match).isEmpty();
    }
    private String formStatus(Activity form,String key)throws Exception{
        return ui(()->present(form,text(str(key)))?key:"");
    }
    private String observedForm(Activity form)throws Exception{
        return ui(()->{
            if(form.isFinishing()||form.isDestroyed())return "finished";
            EditText name=(EditText)form.findViewById(id("snapshot_new_name","id"));
            if(name!=null&&str("snapshot_new_invalid_name").contentEquals(name.getError()==null?"":name.getError()))return "invalid-name";
            String[] keys={"snapshot_new_empty","tool_failed","snapshot_device_duplicate","snapshot_new_writing"};
            String[] labels={"empty-scope","tool-failed","duplicate","writing"};
            for(int i=0;i<keys.length;i++)if(present(form,text(str(keys[i]))))return labels[i];
            return "open";
        });
    }
    private String observedShelf(Activity shelf)throws Exception{
        return ui(()->{
            if(!tree(shelf).hasWindowFocus())return "not-focused";
            if(present(shelf,savedRow()))return "exact-row";
            if(present(shelf,btn(NAME)))return "filename-only";
            String[] keys={"snapshot_device_loading","snapshot_device_empty","snapshot_device_failed"};
            String[] labels={"loading","empty","failed"};
            for(int i=0;i<keys.length;i++)if(present(shelf,text(str(keys[i]))))return labels[i];
            return "no-row";
        });
    }
    private String fileStatus(java.io.File target){
        try{
            if(!target.exists())return "absent";
            if(!target.isFile()||target.length()<=0||target.length()>65536)return "not-bounded";
            // Read only this exact synthetic file. Use the real bounded snapshot
            // decoder for section and dormant option classification; no raw bytes logged.
            Class<?> type=Class.forName("com.android.launcher3.DesktopSnapshot",true,root.getClassLoader());
            java.lang.reflect.Method read=type.getDeclaredMethod("read",java.io.InputStream.class);
            read.setAccessible(true);Object decoded;
            try(java.io.InputStream in=new java.io.FileInputStream(target)){decoded=read.invoke(null,in);}
            if((Integer)field(decoded,"sections")!=2)return "wrong-scope";
            Object options=field(decoded,"options");
            java.lang.reflect.Method value=options.getClass().getDeclaredMethod("value",int.class,int.class);
            value.setAccessible(true);
            if((Integer)value.invoke(options,128,-1)!=0||(Integer)value.invoke(options,256,-1)!=2
                ||(Integer)value.invoke(options,512,-1)!=0)return "wrong-values";
            java.security.MessageDigest sha=java.security.MessageDigest.getInstance("SHA-256");
            try(java.io.InputStream in=new java.io.FileInputStream(target)){
                byte[] buffer=new byte[1024];int n,total=0;
                while((n=in.read(buffer))!=-1){total+=n;if(total>65536)return "not-bounded";sha.update(buffer,0,n);}
            }
            StringBuilder hex=new StringBuilder();for(byte b:sha.digest())hex.append(String.format(java.util.Locale.ROOT,"%02x",b&255));
            snapshotSha=hex.toString();
            return "valid-settings";
        }catch(Exception bad){return "unreadable";}
    }
    private Activity observeSave(Activity form,Activity shelf,java.io.File target)throws Exception{
        long end=SystemClock.uptimeMillis()+12000;
        String seenForm="open",seenShelf="not-focused";boolean sawWriting=false;
        while(SystemClock.uptimeMillis()<end){
            seenForm=observedForm(form);seenShelf=observedShelf(shelf);
            if(seenForm.equals("writing"))sawWriting=true;
            if(seenForm.equals("tool-failed")||seenForm.equals("invalid-name")
                    ||seenForm.equals("empty-scope")||seenForm.equals("duplicate")||seenShelf.equals("exact-row"))break;
            SystemClock.sleep(80);
        }
        lifecycle=shelfLife.finish();
        String file=fileStatus(target);
        diagnostic=(sawWriting?"writing-seen":"writing-not-seen")+"-"+seenForm+"-"+seenShelf+"-file-"+file;
        if(seenShelf.equals("exact-row")&&file.equals("valid-settings")){
            check(shelfLife.resumes>0 && shelfLife.finalGeneration==shelfLife.generation+shelfLife.resumes);
            checks++;return shelf;
        }
        stage="save-"+seenForm+"-"+seenShelf+"-"+file;
        throw new AssertionError();
    }
    void cold()throws Exception{
        stage="cold-settings";Activity a=menu();oldState(a);version(a,"home_menu_new");
        newState(a,"home_menu_speed_high",false);back(a);
        stage="cold-shelf";Activity shelf=shelf();expect(shelf,savedRow());back(shelf);
    }
}
