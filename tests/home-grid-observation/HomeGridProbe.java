package org.mimikko.observation;

import android.app.*;
import android.content.*;
import android.content.pm.*;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.*;
import android.graphics.Rect;
import android.view.*;
import android.widget.*;
import java.lang.reflect.*;
import java.util.*;
import java.util.concurrent.*;

public final class HomeGridProbe extends Instrumentation {
    static final String PKG="org.mimikko.launcher", HOME="com.android.launcher3.Launcher", TOOLS="com.android.launcher3.DesktopTools";
    Bundle opts; Activity home; Application app; ComponentName defaultHome;
    int checks, dockRank=-1; String stage="target";
    final Set<Activity> owners=new LinkedHashSet<>();
    @Override public void onCreate(Bundle args){super.onCreate(args);opts=args;start();}
    final Application.ActivityLifecycleCallbacks lifecycle=new Application.ActivityLifecycleCallbacks(){
        public void onActivityResumed(Activity a){if(PKG.equals(a.getPackageName())){owners.remove(a);owners.add(a);}}
        public void onActivityDestroyed(Activity a){owners.remove(a);}
        public void onActivityCreated(Activity a,Bundle b){}public void onActivityStarted(Activity a){}
        public void onActivityPaused(Activity a){}public void onActivityStopped(Activity a){}
        public void onActivitySaveInstanceState(Activity a,Bundle b){}
    };
    @Override public void onStart(){
        Bundle result=new Bundle();
        try {
            Context ctx=getTargetContext();check(Build.VERSION.SDK_INT==28&&PKG.equals(ctx.getPackageName()));
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            check(ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE")!=PackageManager.PERMISSION_GRANTED);
            app=(Application)ctx.getApplicationContext();defaultHome=resolveHome(ctx);
            ui(()->{app.registerActivityLifecycleCallbacks(lifecycle);return true;});
            stage="app-icon";
            Intent icon=new Intent(Intent.ACTION_MAIN).setClassName(PKG,"org.mimikko.launcher.SetupActivity")
                .addCategory(Intent.CATEGORY_LAUNCHER).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK|Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
            startActivitySync(icon);
            home=awaitActivity(HOME,null);
            stage="ordinary-offline-exit";exitGuide();
            String phase=opts.getString("phase","");
            if(phase.equals("author"))author();else if(phase.equals("cold"))cold();else throw new AssertionError();
            stage="cleanup";check(Objects.equals(defaultHome,resolveHome(ctx)));checkUnaccepted();
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(()->{app.unregisterActivityLifecycleCallbacks(lifecycle);home.finish();return true;});
            result.putString("probe","PASS_"+phase);result.putInt("checks",checks);finish(Activity.RESULT_OK,result);
        }catch(Throwable failure){
            result.putString("probe","FAIL_"+stage);result.putInt("checks",checks);finish(Activity.RESULT_CANCELED,result);
        }
    }
    ComponentName resolveHome(Context ctx){
        ResolveInfo r=ctx.getPackageManager().resolveActivity(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME),PackageManager.MATCH_DEFAULT_ONLY);
        return r==null||r.activityInfo==null?null:new ComponentName(r.activityInfo.packageName,r.activityInfo.name);
    }
    void checkUnaccepted(){
        android.content.SharedPreferences p=getTargetContext().getSharedPreferences("first_run",Context.MODE_PRIVATE);
        check(!p.getBoolean("key_inited",false)&&!p.contains("key_launcher_name")&&!p.contains("key_career")
            &&!p.contains("key_birthday")&&p.getInt("key_servant_pkg_version",0)==0);
        check(Objects.equals(defaultHome,resolveHome(getTargetContext())));
    }
    void check(boolean yes){if(!yes)throw new AssertionError();checks++;}
    <T>T ui(Callable<T> c)throws Exception{FutureTask<T> t=new FutureTask<>(c);runOnMainSync(t);return t.get();}
    interface Source{View get()throws Exception;}interface Match{boolean test(View v);}
    View tree(Activity a){return a.getWindow().getDecorView();}
    Source root(Activity a){return ()->tree(a);}
    Object field(Object o,String key)throws Exception{
        if(o==null)return null;Class<?> c=o.getClass();
        while(c!=null){try{Field f=c.getDeclaredField(key);f.setAccessible(true);return f.get(o);}
            catch(NoSuchFieldException no){c=c.getSuperclass();}}
        throw new NoSuchFieldException();
    }
    Object call(Object o,String method,Class<?>[] types,Object... args)throws Exception {
        Class<?> c=o.getClass();
        while(c!=null){try{Method m=c.getDeclaredMethod(method,types);m.setAccessible(true);return m.invoke(o,args);}
            catch(NoSuchMethodException no){c=c.getSuperclass();}}
        throw new NoSuchMethodException();
    }
    Object get(Object o,String method)throws Exception{return call(o,method,new Class<?>[]{});}
    View modal(Dialog d){return d!=null&&d.isShowing()&&d.getWindow()!=null?d.getWindow().getDecorView():null;}
    Dialog guide()throws Exception {return (Dialog)field(field(home,"mFirstRun"),"dialog");}
    View guideRoot()throws Exception{return modal(guide());}
    View gridDialog(Activity a)throws Exception {return modal((Dialog)field(field(field(a,"desktopSizing"),"grids"),"active"));}
    Activity awaitActivity(String cls,String extra)throws Exception{
        long end=SystemClock.uptimeMillis()+15000;
        while(SystemClock.uptimeMillis()<end){
            Activity a=ui(()->{
                Activity found=null;for(Activity v:owners)if(!v.isFinishing()&&!v.isDestroyed()
                    &&v.getComponentName().getClassName().equals(cls)&&(extra==null||v.getIntent().getBooleanExtra(extra,false)))found=v;
                return found;});
            if(a!=null)return a;SystemClock.sleep(100);
        }throw new AssertionError();
    }
    void scan(View v,Match match,List<View> found){
        if(v==null||!v.isShown())return;if(match.test(v))found.add(v);
        if(v instanceof ViewGroup){ViewGroup g=(ViewGroup)v;for(int i=0;i<g.getChildCount();i++)scan(g.getChildAt(i),match,found);}
    }
    View await(Source source,Match match)throws Exception{
        long end=SystemClock.uptimeMillis()+15000;
        while(SystemClock.uptimeMillis()<end){
            View v=ui(()->{
                View tree=source.get();if(tree==null||!tree.hasWindowFocus())return null;
                List<View> candidate=new ArrayList<>();scan(tree,match,candidate);return candidate.size()==1?candidate.get(0):null;});
            if(v!=null)return v;SystemClock.sleep(100);
        }throw new AssertionError();
    }
    int id(String s,String type){return getTargetContext().getResources().getIdentifier(s,type,PKG);}
    String str(String s,Object... args){return getTargetContext().getString(id(s,"string"),args);}
    Match key(String k){return v->v.getId()==id(k,"id");}
    Match text(String s){return v->v instanceof TextView&&s.contentEquals(((TextView)v).getText());}
    void tap(View v)throws Exception{check(ui(()->v.isAttachedToWindow()&&v.isShown()&&v.isEnabled()&&v.hasWindowFocus()&&v.performClick()));}
    void click(Source source,Match match)throws Exception{tap(await(source,match));}
    void exitGuide()throws Exception{
        // Observe ordinary candidate. If it has no guide, readiness is still checked
        // separately. If a guide is visible, reject it via explicit native refusal.
        long end=SystemClock.uptimeMillis()+10000;
        while(SystemClock.uptimeMillis()<end){
            if(ui(()->guide()!=null&&guide().isShowing()))break;
            if(ui(()->tree(home).hasWindowFocus()&&(Boolean)get(home,"isHomeWorkspaceReady"))){checkUnaccepted();return;}
            SystemClock.sleep(120);
        }
        stage="guide-welcome";
        View initial=await(this::guideRoot,v->{
            if(key("first_run_offline_exit").test(v))return text(str("guide_offline")).test(v)||text(str("guide_home_without_agreeing")).test(v);
            if(!key("first_run_welcome_next").test(v))return false;
            View off=v.getRootView().findViewById(id("first_run_offline_exit","id"));
            return off==null||!off.isShown();
        });
        SystemClock.sleep(850);
        if(key("first_run_welcome_next").test(initial)){
            tap(initial);
            stage="guide-decline";
            View disagree=await(this::guideRoot,key("guide_disagree"));
            check(!key("guide_agree").test(disagree));SystemClock.sleep(850);tap(disagree);
            stage="guide-refused-offline";
            click(this::guideRoot,v->key("first_run_offline_exit").test(v)&&text(str("guide_home_without_agreeing")).test(v));
        }else{tap(initial);}
        stage="guide-disposed";
        long until=SystemClock.uptimeMillis()+10000;
        while(SystemClock.uptimeMillis()<until){
            if(ui(()->guide()==null&&tree(home).hasWindowFocus())){checkUnaccepted();return;}
            SystemClock.sleep(100);
        }
        throw new AssertionError();
    }
    ViewGroup workspace()throws Exception{return (ViewGroup)field(home,"mWorkspace");}
    View currentCell()throws Exception{
        ViewGroup ws=workspace();int p=(Integer)get(ws,"getCurrentPage");return ws.getChildAt(p);
    }
    void waitReady(int rows,int cols)throws Exception{
        long end=SystemClock.uptimeMillis()+15000;
        while(SystemClock.uptimeMillis()<end){
            boolean ok=ui(()->{
                if(home.isFinishing()||home.isDestroyed()||!tree(home).hasWindowFocus()||
                        !(Boolean)get(home,"isHomeWorkspaceReady"))return false;
                ViewGroup ws=workspace();View cell=currentCell();
                return ws.isAttachedToWindow()&&ws.isShown()&&ws.getWidth()>0&&cell!=null&&cell.isShown()
                    &&(Integer)get(cell,"getCountX")==cols&&(Integer)get(cell,"getCountY")==rows;
            });
            if(ok){checks++;return;}
            SystemClock.sleep(100);
        }
        throw new AssertionError();
    }
    int scalar(SQLiteDatabase db,String query){
        try(Cursor c=db.rawQuery(query,null)){if(!c.moveToFirst())throw new AssertionError();return c.getInt(0);}
    }
    void storage(int profile,int rows,int cols)throws Exception{
        checkUnaccepted();
        java.io.File f=getTargetContext().getDatabasePath("launcher.db");
        check(f.isFile());
        try(SQLiteDatabase db=SQLiteDatabase.openDatabase(f.getAbsolutePath(),null,SQLiteDatabase.OPEN_READONLY)){
            Class<?> type=Class.forName("com.android.launcher3.DesktopGridStore",false,home.getClassLoader());
            Method select=type.getDeclaredMethod("selected",SQLiteDatabase.class);select.setAccessible(true);
            check((Integer)select.invoke(null,db)==profile);
            check(scalar(db,"SELECT count(*) FROM sqlite_master WHERE type='table' AND name='desktop_first_creation_v1'")==0);
            check(scalar(db,"SELECT count(*) FROM workspaceScreens WHERE _id=0 AND screenRank=0")==1);
            check(scalar(db,"SELECT count(*) FROM favorites WHERE container=-100 AND screen=0")==0);
            check(scalar(db,"SELECT count(*) FROM favorites WHERE container IN (-100,-101)")>0);
            check(scalar(db,"SELECT count(*) FROM favorites WHERE container=-100 AND (cellX<0 OR cellY<0 OR cellX+spanX>"+cols+" OR cellY+spanY>"+rows+")")==0);
        }
        check(ui(()->{
            Class<?> state=Class.forName("com.android.launcher3.LauncherAppState",false,home.getClassLoader());
            Method read=state.getDeclaredMethod("getIDP",Context.class);read.setAccessible(true);
            Object inv=read.invoke(null,getTargetContext());
            int rank=(Integer)get(inv,"getAllAppsButtonRank");
            if(dockRank<0)dockRank=rank;
            return (Integer)field(inv,"numHotseatIcons")==5&&rank==dockRank
                &&(Integer)field(inv,"numRows")==rows&&(Integer)field(inv,"numColumns")==cols;
        }));
    }
    void emptyLongPress()throws Exception{
        Rect cell=ui(()->{
            View v=currentCell();ViewGroup ws=workspace();int current=(Integer)get(ws,"getCurrentPage");
            // On this pristine guest initial reserved page has no ordinary favorites.
            long id=(Long)call(ws,"getScreenIdForPageIndex",new Class<?>[]{int.class},current);
            if(id!=0L||!v.isShown()||!v.hasWindowFocus())throw new AssertionError();
            int[] xy=new int[2];v.getLocationOnScreen(xy);
            return new Rect(xy[0],xy[1],xy[0]+v.getWidth(),xy[1]+v.getHeight());
        });
        check(cell.width()>180&&cell.height()>180&&cell.left>=0&&cell.right<=1080&&cell.top>=0&&cell.bottom<=1920);
        int x=cell.centerX(),y=cell.centerY();long down=SystemClock.uptimeMillis();
        MotionEvent first=MotionEvent.obtain(down,down,MotionEvent.ACTION_DOWN,x,y,0);first.setSource(InputDevice.SOURCE_TOUCHSCREEN);sendPointerSync(first);first.recycle();
        SystemClock.sleep(ViewConfiguration.getLongPressTimeout()+250);
        MotionEvent last=MotionEvent.obtain(down,SystemClock.uptimeMillis(),MotionEvent.ACTION_UP,x,y,0);last.setSource(InputDevice.SOURCE_TOUCHSCREEN);sendPointerSync(last);last.recycle();
    }
    String dimensions(int r,int c){return str("desktop_grid_dimensions",r,c);}
    View gridValue(Activity a,int rows,int cols)throws Exception{
        View result=await(root(a),v->key("desktop_grid_value").test(v)&&text(dimensions(rows,cols)).test(v));
        checks++;return result;
    }
    void openGrid(Activity size,int rows,int cols)throws Exception{
        View value=gridValue(size,rows,cols);View v=ui(()->{
            View cursor=value;while(cursor!=null&&!cursor.hasOnClickListeners()){
                if(!(cursor.getParent() instanceof View))return null;cursor=(View)cursor.getParent();
            }return cursor;
        });check(v!=null);tap(v);
    }
    void pickGrid(Activity size,int rows,int cols)throws Exception{
        ListView list=(ListView)await(()->gridDialog(size),key("launcher_choice_items"));
        check(ui(()->{
            List<View> matches=new ArrayList<>();scan(list,text(dimensions(rows,cols)),matches);
            if(matches.size()!=1)return false;View item=matches.get(0);
            while(item.getParent()!=list){if(!(item.getParent() instanceof View))return false;item=(View)item.getParent();}
            int pos=list.getPositionForView(item);return pos>=0&&list.hasWindowFocus()&&list.performItemClick(item,pos,list.getAdapter().getItemId(pos));
        }));
    }
    void reviewGrid(Activity size)throws Exception{
        await(()->gridDialog(size),text(str("desktop_grid_confirmation")));checks++;
    }
    void author()throws Exception{
        stage="native-home-ready";waitReady(5,4);
        stage="native-home-storage";storage(2,5,4);
        stage="overview-longpress";emptyLongPress();
        stage="overview-settled";
        long overviewEnd=SystemClock.uptimeMillis()+12000;boolean settled=false;
        while(SystemClock.uptimeMillis()<overviewEnd){
            if(ui(()->tree(home).hasWindowFocus()&&(Boolean)get(home,"canUseOverview"))){settled=true;break;}
            SystemClock.sleep(100);
        }
        check(settled);
        stage="overview-settings-click";click(root(home),key("settings_button"));
        stage="overview-settings-receipt";Activity tools=awaitActivity(TOOLS,null);
        stage="layout-settings";click(root(tools),key("launcher_settings_icons"));
        Activity size=awaitActivity(TOOLS,"desktop_sizing");
        stage="grid-current-noop";openGrid(size,5,4);pickGrid(size,5,4);
        await(()->gridDialog(size),key("launcher_choice_items"));checks++;
        stage="grid-alternate-cancel";pickGrid(size,4,4);reviewGrid(size);
        click(()->gridDialog(size),text(getTargetContext().getString(android.R.string.cancel)));gridValue(size,5,4);
        stage="grid-cancel-storage";storage(2,5,4);
        stage="grid-confirm";openGrid(size,5,4);pickGrid(size,4,4);reviewGrid(size);
        click(()->gridDialog(size),text(getTargetContext().getString(android.R.string.ok)));
        stage="grid-committed";gridValue(size,4,4);storage(1,4,4);
        stage="return-home";click(root(size),key("launcher_settings_back"));click(root(tools),key("launcher_settings_back"));
        home=awaitActivity(HOME,null);
        // Wait for either genuine owned guide or unobscured focus; never
        // advance an unknown setup/role/permission dialog.
        long returnEnd=SystemClock.uptimeMillis()+10000;
        while(SystemClock.uptimeMillis()<returnEnd){
            home=awaitActivity(HOME,null);
            if(ui(()->guide()!=null&&guide().isShowing()||tree(home).hasWindowFocus()))break;
            SystemClock.sleep(100);
        }
        // Native grid migration may recreate the Launcher. Only a real visible
        // refusal and offline exit is used if the unaccepted guide appears again.
        if(ui(()->guide()!=null&&guide().isShowing()))exitGuide();
        stage="home-new-grid";waitReady(4,4);storage(1,4,4);
    }
    void cold()throws Exception{
        stage="cold-home-ready";waitReady(4,4);
        stage="cold-home-storage";storage(1,4,4);
    }
}
