package org.mimikko.launcher.companion;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.TextureView;
import android.view.View;
import android.widget.FrameLayout;
import java.lang.reflect.Field;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;

/** Only the authored synthetic APK, observing actual Android views and GL-worker state. */
public final class PlacementRunner extends Instrumentation {
    private String mode;
    private String stage = "launch";
    private String observation = "";
    private final StringBuilder evidence = new StringBuilder();
    private PlacementActivity activity;
    private static final int BLUE=0xff30b0e0, ORANGE=0xffff8830;
    @Override public void onCreate(Bundle args) {
        super.onCreate(args);
        mode=args.getString("variant");
        start();
    }
    private static void require(boolean ok,String reason) {
        if(!ok)throw new AssertionError(reason);
    }
    private static Object field(Object owner,String key) throws Exception {
        Field f=owner.getClass().getDeclaredField(key); f.setAccessible(true); return f.get(owner);
    }
    private static Object staticField(Class<?> owner,String key) throws Exception {
        Field f=owner.getDeclaredField(key); f.setAccessible(true); return f.get(null);
    }
    private <T> T ui(Callable<T> work) throws Exception {
        FutureTask<T> task=new FutureTask<>(work); runOnMainSync(task); return task.get();
    }
    private static <T> T gl(Callable<T> work) throws Exception {
        FutureTask<T> task=new FutureTask<>(work);
        ((Executor)staticField(LocalHomeGeometryPreview.class,"RENDER")).execute(task);
        return task.get(5,TimeUnit.SECONDS);
    }
    private TextureView image() throws Exception {return (TextureView)field(activity.preview,"image");}
    private FrameLayout layer() throws Exception {return (FrameLayout)field(activity.preview,"layer");}

    private void await(String name,Callable<Boolean> check) throws Exception {
        stage=name;
        long deadline=SystemClock.uptimeMillis()+12000;
        while(SystemClock.uptimeMillis()<deadline){
            if(check.call())return;
            SystemClock.sleep(80);
        }
        throw new AssertionError("deadline:"+name);
    }
    private boolean approx(int color,int expected) {
        if((color>>>24)<240)return false;
        for(int shift:new int[]{0,8,16})
            if(Math.abs(((color>>shift)&255)-((expected>>shift)&255))>16)return false;
        return true;
    }
    private float sx(){return mode.equals("B")?.85f:1;}
    private float sy(){return mode.equals("B")?.95f:1;}
    private float ox(){return mode.equals("B")?.18f:0;}
    private float oy(){return mode.equals("B")?-.12f:0;}
    // Independent authored model landmarks. Each triangle has a different atlas.
    private int x(float coordinate,int w){return Math.round((1+(.02f*coordinate-.64f)*sx()+ox())*w/2);}
    private int y(float coordinate,int w,int h){return Math.round(h/2f-(-.028f*coordinate+.896f)*sy()*w/2-oy()*w/2);}
    private void enter() throws Exception {
        ui(()->{activity.enter(); return null;});
        await("first-latch",()->ui(()->activity.preview.framePresented()));
        evidence.append("first-latch PASS\n");
    }
    private void resize(int w,int h) throws Exception {
        ui(()->{layer().setLayoutParams(new FrameLayout.LayoutParams(w,h));return null;});
    }
    private Object scene() throws Exception {return ui(()->field(field(activity.preview,"current"),"scene"));}
    private int[] egl(Object scene) throws Exception {
        return gl(()->{ClassicGlWindow win=(ClassicGlWindow)field(scene,"window");
            return new int[]{win.width(),win.height()};});
    }
    private void landmarks(String name,int w,int h) throws Exception {
        Object scene=scene();
        await(name+"-size",()->{
            int[] layout=ui(()->new int[]{image().getWidth(),image().getHeight(),
                    layer().getWidth(),layer().getHeight(),
                    activity.preview.framePresented()?1:0,
                    (boolean)field(activity.preview,"rejected")?1:0});
            int[] size=layout[5]==0?egl(scene):new int[]{0,0};
            observation="expected="+w+"x"+h+" texture="+layout[0]+"x"+layout[1]
                    +" layer="+layout[2]+"x"+layout[3]+" presented="+layout[4]
                    +" rejected="+layout[5]+" egl="+size[0]+"x"+size[1];
            if(layout[5]==1) observation+="\ncause="+ui(()->field(activity.preview,"witnessCause"));
            return layout[0]==w&&layout[1]==h&&layout[4]==1&&size[0]==w&&size[1]==h;
        });
        final int bx=x(12,w), by=y(12,w,h), rx=x(44,w), ry=y(44,w,h);
        await(name+"-pixels",()->ui(()->{
            TextureView view=image(); Bitmap bitmap=view.getBitmap();
            if(bitmap==null)return false;
            try {
                return bitmap.getWidth()==w&&bitmap.getHeight()==h
                        && approx(bitmap.getPixel(bx,by),BLUE) && approx(bitmap.getPixel(rx,ry),ORANGE)
                        && (bitmap.getPixel(0,0)>>>24)==0;
            } finally {bitmap.recycle();}
        }));
        // Positive and negative pixels: the other's transformed blue center cannot be
        // used as a verdict by itself (shape overlap); the expected orange point must
        // not be blue. Check actual recovered gaze target using the same finger.
        ui(()->{
            int[] owner=new int[2],texture=new int[2];
            activity.preview.getLocationInWindow(owner);image().getLocationInWindow(texture);
            long now=SystemClock.uptimeMillis();
            MotionEvent.PointerProperties pp=new MotionEvent.PointerProperties();
            pp.id=0;pp.toolType=MotionEvent.TOOL_TYPE_FINGER;
            MotionEvent.PointerCoords pc=new MotionEvent.PointerCoords();
            pc.x=bx+texture[0]-owner[0];pc.y=by+texture[1]-owner[1];pc.pressure=1;pc.size=1;
            MotionEvent finger=MotionEvent.obtain(now,now,MotionEvent.ACTION_DOWN,1,
                    new MotionEvent.PointerProperties[]{pp},new MotionEvent.PointerCoords[]{pc},
                    0,0,1,1,0,0,android.view.InputDevice.SOURCE_TOUCHSCREEN,0);
            try{activity.preview.observe(finger);}finally{finger.recycle();}
            return null;
        });
        await(name+"-gaze",()->gl(()->{
            ClassicGaze gaze=(ClassicGaze)field(field(scene,"model"),"gaze");
            return Math.abs((float)field(gaze,"targetX")-(-.4f))<.006f
                    && Math.abs((float)field(gaze,"targetY")-.56f)<.006f;
        }));
        ui(()->{activity.preview.cancel();return null;});
        await(name+"-cancel",()->gl(()->{
            ClassicGaze gaze=(ClassicGaze)field(field(scene,"model"),"gaze");
            return (float)field(gaze,"targetX")==0 && (float)field(gaze,"targetY")==0;
        }));
        evidence.append(name+" EGL="+w+"x"+h+" blue="+bx+","+by+" orange="+rx+","+ry+" gaze=PASS\n");
    }
    @Override public void onStart() {
        Bundle result=new Bundle();
        int status=Activity.RESULT_CANCELED;
        try{
            require("A".equals(mode)||"B".equals(mode)||"bad".equals(mode),"unknown variant");
            Intent intent=new Intent(getTargetContext(),PlacementActivity.class);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity=(PlacementActivity)startActivitySync(intent);
            if(mode.equals("bad")){
                ui(()->{activity.enter();return null;});
                await("bad-pin-rejected",()->ui(()->(boolean)field(activity.preview,"rejected")));
                require(ui(()->!activity.preview.framePresented()),"bad file admitted");
                evidence.append("bad-pin rejected; no presented frame\n");
            } else {
                enter();
                resize(720,1080); landmarks("portrait",720,1080);
                resize(960,720); landmarks("landscape-shaped",960,720);
                resize(720,1080); landmarks("restored-portrait",720,1080);
                stage="departure";
                Object old=ui(()->field(activity.preview,"current"));
                SurfaceTexture previous=ui(()->image().getSurfaceTexture());
                ui(()->{activity.leave();return null;});
                await("retired-lease",()->ui(()->(boolean)field(old,"retired")));
                enter();
                require(ui(()->image().getSurfaceTexture()!=previous),"old texture reused");
                resize(720,1080); landmarks("fresh-return",720,1080);
            }
            status=Activity.RESULT_OK;
            result.putString("stream","\nP1_NATIVE_SYNTHETIC_"+mode+"=PASS\n"+evidence);
        }catch(Exception|AssertionError failure){
            result.putString("stream","\nP1_NATIVE_SYNTHETIC_"+mode+"=FAIL stage="+stage
                +" type="+failure.getClass().getSimpleName()+"\n"+observation+"\ncause="+PlacementGlTrace.fault+"\n"+evidence);
        }finally{
            if(activity!=null)runOnMainSync(activity::finish);
            finish(status,result);
        }
    }
}
