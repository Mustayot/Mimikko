package org.mimikko.observation;

import android.app.*;
import android.accessibilityservice.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.os.*;
import android.view.*;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.*;
import java.lang.reflect.Field;
import java.util.*;
import java.util.concurrent.*;

public final class AlbumProbe extends Instrumentation {
    static final String PKG="org.mimikko.launcher", DOCS="com.android.documentsui";
    Activity page; Bundle options; UiAutomation auto;
    int checks; String stage="target";
    @Override public void onCreate(Bundle args){super.onCreate(args); options=args; start();}
    @Override public void onStart(){
        Bundle result=new Bundle();
        try {
            Context ctx=getTargetContext();
            check(Build.VERSION.SDK_INT==28 && PKG.equals(ctx.getPackageName()));
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            check(ctx.checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE")!=PackageManager.PERMISSION_GRANTED);
            check(ctx.checkSelfPermission("android.permission.CAMERA")!=PackageManager.PERMISSION_GRANTED);
            auto=getUiAutomation();
            AccessibilityServiceInfo info=auto.getServiceInfo();
            info.flags|=AccessibilityServiceInfo.FLAG_REPORT_VIEW_IDS|AccessibilityServiceInfo.FLAG_INCLUDE_NOT_IMPORTANT_VIEWS;
            auto.setServiceInfo(info);
            Intent route=new Intent().setClassName(PKG,"com.android.launcher3.FeedbackDraftActivity")
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            page=startActivitySync(route); waitForIdleSync();
            check(page.getComponentName().equals(route.getComponent()));
            check((page.getWindow().getAttributes().flags&WindowManager.LayoutParams.FLAG_SECURE)!=0);
            String phase=options.getString("phase","");
            if(phase.equals("author")) author(); else if(phase.equals("cold")) cold(); else throw new AssertionError();
            stage="cleanup";
            check(ctx.getContentResolver().getPersistedUriPermissions().isEmpty());
            ui(()->{page.finish();return true;});
            result.putString("probe","PASS_"+phase);
            result.putInt("checks",checks); finish(Activity.RESULT_OK,result);
        } catch(Throwable failure){
            result.putString("probe","FAIL_"+stage);
            result.putInt("checks",checks);finish(Activity.RESULT_CANCELED,result);
        }
    }
    void check(boolean yes){if(!yes)throw new AssertionError();checks++;}
    <T>T ui(Callable<T> c)throws Exception{FutureTask<T> t=new FutureTask<>(c);runOnMainSync(t);return t.get();}
    interface WindowSource{View root()throws Exception;}
    interface Match{boolean test(View v);}
    private View main(){return page.getWindow().getDecorView();}
    private Object field(Object o,String key)throws Exception{
        if(o==null)return null;
        Field f=o.getClass().getDeclaredField(key);f.setAccessible(true);return f.get(o);
    }
    // Only read existing activity-owned window references.
    private View modal(String key)throws Exception{
        Object o=field(page,key);
        if(o==null)return null;
        Dialog d=(Dialog)field(o,"window");
        return d.isShowing()?d.getWindow().getDecorView():null;
    }
    View album()throws Exception{return modal("albumDialog");}
    View review()throws Exception{return modal("mediaReview");}
    private void scan(View v,Match m,List<View> out){
        if(v==null||!v.isShown())return;
        if(m.test(v))out.add(v);
        if(v instanceof ViewGroup){ViewGroup g=(ViewGroup)v;for(int i=0;i<g.getChildCount();i++)scan(g.getChildAt(i),m,out);}
    }
    List<View> find(View v,Match m){List<View> out=new ArrayList<>();scan(v,m,out);return out;}
    View await(WindowSource w,Match m)throws Exception{
        long end=SystemClock.uptimeMillis()+9000;
        while(SystemClock.uptimeMillis()<end){
            View v=ui(()->{
                View root=w.root();
                if(root==null||!root.hasWindowFocus())return null;
                List<View> all=find(root,m);return all.size()==1?all.get(0):null;
            });
            if(v!=null)return v;
            SystemClock.sleep(70);
        }
        throw new AssertionError();
    }
    int id(String s,String type){return page.getResources().getIdentifier(s,type,PKG);}
    String str(String s,Object... args){return page.getString(id(s,"string"),args);}
    Match text(String s){return v->v instanceof TextView&&s.contentEquals(((TextView)v).getText());}
    Match desc(String s){return v->s.equals(v.getContentDescription());}
    Match key(String s){return v->v.getId()==id(s,"id");}
    void click(WindowSource w,Match m)throws Exception{tap(await(w,m));}
    void tap(View v)throws Exception{check(ui(()->v.hasWindowFocus()&&v.isAttachedToWindow()&&v.isShown()&&v.isEnabled()&&v.performClick()));}
    void expect(WindowSource w,Match m)throws Exception{await(w,m);checks++;}
    private AccessibilityNodeInfo docRoot(){
        AccessibilityNodeInfo root=auto.getRootInActiveWindow();
        if(root==null||!DOCS.contentEquals(root.getPackageName()))return null;return root;
    }
    private AccessibilityNodeInfo findText(AccessibilityNodeInfo root,String name){
        if(root==null)return null;AccessibilityNodeInfo answer=null;
        for(AccessibilityNodeInfo n:root.findAccessibilityNodeInfosByText(name)){
            if(name.contentEquals(n.getText()==null?"":n.getText())){
                if(answer!=null)return null;answer=n;
            }
        }
        return answer;
    }
    private AccessibilityNodeInfo findDesc(AccessibilityNodeInfo n,String name){
        if(n==null)return null;
        if(name.contentEquals(n.getContentDescription()==null?"":n.getContentDescription()))return n;
        for(int i=0;i<n.getChildCount();i++){
            AccessibilityNodeInfo x=findDesc(n.getChild(i),name);if(x!=null)return x;
        }return null;
    }
    private void docClick(AccessibilityNodeInfo node){
        for(int i=0;i<6&&node!=null;i++,node=node.getParent()){
            if(!DOCS.contentEquals(node.getPackageName()))break;
            if(node.isClickable()&&node.isEnabled()){
                check(node.performAction(AccessibilityNodeInfo.ACTION_CLICK));return;
            }
        }throw new AssertionError();
    }
    private AccessibilityNodeInfo awaitDocText(String name)throws Exception{
        long end=SystemClock.uptimeMillis()+8000;
        while(SystemClock.uptimeMillis()<end){
            AccessibilityNodeInfo n=findText(docRoot(),name);if(n!=null)return n;
            SystemClock.sleep(100);
        }throw new AssertionError();
    }
    void source(int count,int item)throws Exception{
        check(getTargetContext().getContentResolver().getPersistedUriPermissions().isEmpty());
        click(this::album,text(str("feedback_add_count",count,5)));
        stage="documents-window";
        long end=SystemClock.uptimeMillis()+8000;
        AccessibilityNodeInfo root=null;
        while(SystemClock.uptimeMillis()<end&&(root=docRoot())==null)SystemClock.sleep(100);
        check(root!=null);
        stage="documents-root";
        // The fixed root may be remembered by DocumentsUI. Otherwise select it
        // through its navigation drawer. Never inspect/select another document.
        if(findText(root,SyntheticDocuments.title(1))==null){
            AccessibilityNodeInfo n=findText(root,SyntheticDocuments.LABEL);
            // If only the current toolbar title matches, the normal drawer is used instead.
            if(n==null){
                n=findDesc(root,"Show roots");
                if(n==null)n=findDesc(root,"Open navigation drawer");
                check(n!=null);docClick(n);
            }
            docClick(awaitDocText(SyntheticDocuments.LABEL));
        }
        check(awaitDocText(SyntheticDocuments.title(1))!=null);
        if(item==0){
            stage="documents-cancel";
            check(auto.performGlobalAction(AccessibilityService.GLOBAL_ACTION_BACK));return;
        }
        stage="documents-select";
        AccessibilityNodeInfo selected=awaitDocText(SyntheticDocuments.title(item));
        check(DOCS.contentEquals(selected.getPackageName())&&selected.isVisibleToUser());
        Rect bounds=new Rect();selected.getBoundsInScreen(bounds);
        check(!bounds.isEmpty()&&bounds.left>=0&&bounds.top>=0
            &&bounds.right<=1080&&bounds.bottom<=1920);
        stage="documents-tap";
        long t=SystemClock.uptimeMillis();
        for(int action:new int[]{MotionEvent.ACTION_DOWN,MotionEvent.ACTION_UP}){
            MotionEvent e=MotionEvent.obtain(t,SystemClock.uptimeMillis(),action,bounds.centerX(),bounds.centerY(),0);
            e.setSource(InputDevice.SOURCE_TOUCHSCREEN);
            sendPointerSync(e);e.recycle();
        }
        // A single click normally returns an ACTION_OPEN_DOCUMENT result. If
        // multi-select UI is present, only its exact enabled menu-open control is accepted.
        SystemClock.sleep(450);
        AccessibilityNodeInfo current=docRoot();
        if(current!=null){
            List<AccessibilityNodeInfo> buttons=current.findAccessibilityNodeInfosByViewId(DOCS+":id/action_menu_select");
            if(buttons.size()==1&&buttons.get(0).isEnabled()&&buttons.get(0).isClickable())docClick(buttons.get(0));
        }
    }
    private CheckBox box(View root,int n){
        List<View> a=find(root,v->v instanceof CheckBox);
        return a.size()<n?null:(CheckBox)a.get(n-1);
    }
    void grid(int inventory,int count,String wanted)throws Exception{
        expect(this::album,text(str("feedback_add_count",count,5)));
        check(ui(()->{
            View root=album(); if(root==null)return false;
            List<View> boxes=find(root,v->v instanceof CheckBox);
            if(boxes.size()!=inventory)return false;
            StringBuilder bits=new StringBuilder();for(View v:boxes)bits.append(((CheckBox)v).isChecked()?'1':'0');
            if(!bits.toString().equals(wanted))return false;
            List<View> notice=find(root,text(str("feedback_album_inventory_full")));
            return (notice.size()==(inventory==7?1:0));
        }));
    }
    private void toggle(int n)throws Exception{
        View marker=await(this::album,desc(str("feedback_photo",n)));
        View checkbox=ui(()->{
            View cell=(View)((View)marker.getParent()).getParent();
            List<View> b=find(cell,v->v instanceof CheckBox);
            return b.size()==1?b.get(0):null;
        });
        check(checkbox!=null);tap(checkbox);
    }
    private void stagedColors(int... seq)throws Exception{
        check(ui(()->{
            View root=album(); if(root==null)return false;
            for(int i=0;i<seq.length;i++){
                List<View> item=find(root,desc(str("feedback_photo",i+1)));
                if(item.size()!=1||!color((ImageView)item.get(0),seq[i]))return false;
            }return true;
        }));
    }
    private boolean color(ImageView image,int i){
        if(!(image.getDrawable() instanceof BitmapDrawable))return false;
        android.graphics.Bitmap b=((BitmapDrawable)image.getDrawable()).getBitmap();
        return b!=null&&b.getPixel(b.getWidth()/2,b.getHeight()/2)==SyntheticDocuments.color(i);
    }
    private void reviewPosition(int index,int size)throws Exception{
        expect(this::review,v->key("photo_album_review_position").test(v)&&text(str("photo_album_review_position",index,size)).test(v));
    }
    private void swipe()throws Exception{
        View viewport=await(this::review,key("photo_album_review_viewport"));
        Rect r=ui(()->{Rect visible=new Rect();if(!viewport.getGlobalVisibleRect(visible))throw new AssertionError();return visible;});
        long down=SystemClock.uptimeMillis();float y=r.centerY();
        for(int i=0;i<=10;i++){
            float x=r.left+r.width()*(.85f-.07f*i);
            int action=i==0?MotionEvent.ACTION_DOWN:i==10?MotionEvent.ACTION_UP:MotionEvent.ACTION_MOVE;
            MotionEvent e=MotionEvent.obtain(down,SystemClock.uptimeMillis(),action,x,y,0);
            e.setSource(InputDevice.SOURCE_TOUCHSCREEN);
            sendPointerSync(e);e.recycle();SystemClock.sleep(22);
        } 
    }
    private void author()throws Exception{
        stage="fresh-feedback";
        expect(this::main,desc(str("feedback_add_count",0,5)));
        click(this::main,text(str("feedback_add")));
        for(int n=1;n<=5;n++){
            stage="initial-pick";source(n-1,n);stage="initial-grid";
            String s="11111".substring(0,n);grid(n,n,s);
        }
        stagedColors(1,2,3,4,5);
        stage="sixth-retained";toggle(1);grid(5,4,"01111");
        source(4,6);stage="sixth-grid";grid(6,5,"011111");stagedColors(1,2,3,4,5,6);
        stage="grid-cap";toggle(1);grid(6,5,"011111");
        stage="pager-cap";click(this::album,desc(str("feedback_photo",1)));reviewPosition(1,6);
        View checkBox=await(this::review,key("photo_album_review_checked"));
        check(ui(()->!((CheckBox)checkBox).isChecked()));tap(checkBox);
        check(ui(()->!((CheckBox)checkBox).isChecked()));
        expect(this::review,text(str("photo_album_review_done",5,5)));reviewPosition(1,6);
        stage="pager-swipe";swipe();reviewPosition(2,6);
        for(int n=3;n<=5;n++){click(this::review,key("photo_album_review_next"));reviewPosition(n,6);}
        stage="pager-back";click(this::review,key("photo_album_review_back"));grid(6,5,"011111");
        toggle(2);grid(6,4,"001111");
        source(4,7);stage="seventh-grid";grid(7,5,"0011111");
        toggle(3);grid(7,4,"0001111");
        stage="inventory-full";
        View add=await(this::album,text(str("feedback_add_count",4,5)));
        check(ui(()->!add.isEnabled()));
        click(this::album,desc(str("feedback_remove_number",1)));grid(6,4,"001111");
        stage="cancel-picker";source(4,0);stage="canceled-grid";grid(6,4,"001111");
        stage="eighth-pick";source(4,8);stage="eighth-grid";grid(7,5,"0011111");stagedColors(2,3,4,5,6,7,8);
        stage="finish";click(this::album,text(str("photo_album_finish",5)));
        expect(this::main,desc(str("feedback_add_count",5,5)));
        stage="finish-order";
        check(ui(()->{
            int[] order={4,5,6,7,8};
            for(int i=0;i<order.length;i++){
                List<View> views=find(main(),desc(str("feedback_photo",i+1)));
                if(views.size()!=1)return false;
                if(!color((ImageView)views.get(0),order[i]))return false;
            }
            return find(main(),desc(str("feedback_photo",6))).isEmpty();
        }));
    }
    private void cold()throws Exception{
        stage="cold-retired";expect(this::main,desc(str("feedback_add_count",0,5)));
        check(ui(()->find(main(),desc(str("feedback_photo",1))).isEmpty()));
    }
}
