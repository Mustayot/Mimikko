"""Run the preview's actual latch, frame pump and retire methods with deterministic queues."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PREVIEW = ROOT / "experiments/classic-runtime/home-geometry/org/mimikko/launcher/companion/LocalHomeGeometryPreview.java"


class HistoricalHomeIdleTest(unittest.TestCase):
    def test_visible_idle_and_lifecycle(self):
        source = PREVIEW.read_text()
        methods = "\n".join(re.search(r"(?ms)^    private (?:void|boolean) " + name +
                            r"\(.*?^    }", source).group()
                            for name in ("latch", "requestFrame", "retire", "active", "reject", "beginQualification"))
        methods = methods.replace("SurfaceTexture surface", "Surface surface")
        methods += "\n" + "\n".join(re.search(r"(?ms)^    @Override (?:public|protected) "
                    r"(?:void|boolean) " + name + r"\(.*?^    }", source).group()
                    .replace("@Override ", "").replace("SurfaceTexture surface", "Surface surface")
                    for name in ("onSurfaceTextureAvailable", "onSurfaceTextureSizeChanged",
                                 "onSurfaceTextureDestroyed", "onSurfaceTextureUpdated",
                                 "onDetachedFromWindow"))
        methods += "\n" + re.search(r"(?ms)^    private static ClassicGaze.View homeView\(.*?^    }", source).group()
        render = (ROOT / "experiments/classic-runtime/android-visual/ClassicAndroidVisualProbe.java").read_text()
        pose = re.search(r"(?ms)^        void drawPose\(.*?^        }", render).group()
        with tempfile.TemporaryDirectory() as work:
            path = Path(work) / "PreviewHost.java"
            path.write_text(HOST.replace("/* PRODUCTION */", methods).replace("/* POSE */", pose))
            lease = ROOT / "experiments/classic-runtime/android-visual/VisualSurfaceLease.java"
            lease_path = Path(work) / "VisualSurfaceLease.java"
            lease_path.write_text(re.sub(r"^package .*?;\n", "", lease.read_text()))
            input_path = Path(work) / "HistoricalGeometryInput.java"
            input_path.write_text(re.sub(r"^package .*?;\n", "",
                                         PREVIEW.with_name("HistoricalGeometryInput.java").read_text()))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                            "-d", work, str(path), str(lease_path), str(input_path)], check=True)
            subprocess.run(["java", "-cp", work, "PreviewHost"], check=True)


HOST = r"""
import java.util.ArrayDeque;
import java.util.function.BooleanSupplier;
import java.io.IOException;
class HostView {
    protected void onDetachedFromWindow(){}
}
class PreviewHost extends HostView {
    static class Queue {
        ArrayDeque<Runnable> q=new ArrayDeque<>();
        void post(Runnable r){q.add(r);}
        void postDelayed(Runnable r,long delay){if(delay<=0)throw new AssertionError();post(r);}
        void execute(Runnable r){post(r);}
        void step(){q.remove().run();}
    }
    static final Queue RENDER=new Queue(); final Queue ui=new Queue();
    static class SystemClock {static long uptimeMillis(){return 1;}}
    static class Bitmap {
        enum Config{ARGB_8888}
        static Bitmap createBitmap(int w,int h,Config c){return new Bitmap();}
        void recycle(){}
    }
    static class View {void invalidate(){}}
    static class FrameLayout extends View {void removeView(Image image){}}
    static class Gravity {static final int CENTER=17;}
    static class LayoutParams {
        static final int MATCH_PARENT=-1;
        final int width,height;
        LayoutParams(int w,int h){width=w;height=h;}
        LayoutParams(int w,int h,int gravity){this(w,h);}
    }
    static class ClassicGaze {
        static class View {
            final float sx,sy,x,y;
            View(float sx,float sy,float x,float y){this.sx=sx;this.sy=sy;this.x=x;this.y=y;}
        }
    }
    final class Image extends View {
        Surface texture;
        LayoutParams layout=new LayoutParams(WIDTH,HEIGHT);
        int width=WIDTH,height=HEIGHT;
        int getWidth(){return width;}
        int getHeight(){return height;}
        boolean isHardwareAccelerated(){return hardware;}
        void setLayoutParams(LayoutParams params){layout=params;}
        Object getParent(){return PreviewHost.this;}
        Surface getSurfaceTexture(){return texture;}
        boolean isAvailable(){return texture!=null;}
        void setVisibility(int state){}
    }
    static class Surface {
        long stamp=1; int width,height,releases;
        long getTimestamp(){return stamp;}
        void setDefaultBufferSize(int width,int height){this.width=width;this.height=height;}
        void release(){releases++;}
    }
    static class HistoricalGeometryFootprint {static boolean positive(int[] p,int a,int b){return a==b;}}
    static class Context {Context getAssets(){return this;} Object open(String path){return new Object();}}
    Context getContext(){return new Context();}
    static class VisualProbeSpec {
        static VisualProbeSpec fromAssets(java.util.function.Function<String,Object> read) throws IOException {
            read.apply("synthetic"); return new VisualProbeSpec();
        }
    }
    static class ClassicAndroidVisualProbe {
        static class Result{int visiblePixels=1;}
        static class Scene extends PreviewHost.Scene {
            static Scene open(Surface surface,int width,int height,VisualProbeSpec spec,boolean blank){
                if (width!=WIDTH || height!=HEIGHT) throw new AssertionError("unqualified Scene size");
                return new Scene();
            }
            Result firstFrame(boolean blank, Runnable beforeSwap){beforeSwap.run(); return new Result();}
        }
    }
    static class Scene {
        int swaps,draws,width=400,height=560;boolean tracking,closed;
        Runnable duringDraw=()->{};
        final class Model {
            ClassicGaze.View view;
            int lookWidth,lookHeight,drawWidth,drawHeight;
            void position(ClassicGaze.View next){view=next;}
            void look(boolean t,float x,float y,int w,int h){tracking=t;lookWidth=w;lookHeight=h;}
            void draw(int w,int h){if(closed)throw new AssertionError("draw after close");
                drawWidth=w;drawHeight=h;draws++;duringDraw.run();}
        }
        final class Graphics {
            int width(){return width;}
            int height(){return height;}
            void swap(){swaps++;}
        }
        final Model model=new Model();final Graphics window=new Graphics();
        /* POSE */
        void close(){closed=true;}
    }
    static class Window {final Surface surface;boolean retired,framePending;
        ClassicGaze.View placement;
        ClassicAndroidVisualProbe.Scene scene; VisualSurfaceLease lease=new VisualSurfaceLease();
        HistoricalGeometryInput input=new HistoricalGeometryInput();
        Window(Surface surface){this.surface=surface;lease.begin(surface.getTimestamp());}
    }
    final Image image=new Image(),label=new Image(),layer=new Image();
    static int VISIBLE=1,INVISIBLE=0,FRAME_MS=33,WIDTH=400,HEIGHT=560;
    static final String ASSETS="fixture/";
    Window current;boolean mounted=true,presented,rejected,attached=true,hardware=true;
    boolean blankCopy;
    boolean isAttachedToWindow(){return attached;}
    Object getParent(){return null;}
    int[] copy(Bitmap b,int sentinel)throws IOException{return new int[]{blankCopy ? 0 : 0xff000001};}
    Window fresh(){
        current=new Window(new Surface());image.texture=current.surface;
        current.scene=new ClassicAndroidVisualProbe.Scene();
        current.lease.beforeSwap(); current.lease.frameReadyOnUi(); current.lease.updated();
        current.surface.stamp++;
        return current;
    }
    void available(Surface next,int width,int height){
        image.texture=next;image.width=width;image.height=height;
        onSurfaceTextureAvailable(next,width,height);
    }
    void resized(int width,int height){
        image.width=width;image.height=height;onSurfaceTextureSizeChanged(image.texture,width,height);
    }
    void updated(Surface surface){surface.stamp++;onSurfaceTextureUpdated(surface);}
    void drainUi(){while(!ui.q.isEmpty())ui.step();}
    static void replacementLifecycle(){
        PreviewHost h=new PreviewHost();
        Surface old=new Surface();
        h.available(old,WIDTH,HEIGHT);
        RENDER.step(); h.updated(old); h.ui.step(); // Update may arrive before the worker completion.
        expect(h.presented && h.image.layout.width==-1,"initial verified frame did not expand");
        h.resized(1080,1920);
        Window first=h.current;
        expect(!h.onSurfaceTextureDestroyed(old),"active renderer owned the old texture");
        expect(!h.presented && h.current==null,"old surface's presentation was retained");
        Surface next=new Surface();
        h.available(next,1080,1920); // Callback before requested layout has shrunk the image.
        expect(h.current==null && next.width==0,"full-size replacement started before qualification");
        expect(h.image.layout.width==WIDTH && h.image.layout.height==HEIGHT,"destroy did not restore qualification layout");
        h.onSurfaceTextureSizeChanged(old,WIDTH,HEIGHT);
        expect(h.current==null,"stale size event opened the old texture");
        h.resized(WIDTH,HEIGHT);
        Window replacement=h.current;
        expect(replacement!=null && replacement.surface==next && replacement!=first
                && next.width==WIDTH && next.height==HEIGHT,"replacement did not start at the original footprint");
        h.updated(next); // Before this worker's swap: must not count as the required update.
        h.drainUi(); RENDER.step(); expect(first.scene.closed,"old scene was not closed first");
        RENDER.step(); h.ui.step(); h.ui.step(); // Old return and replacement first-frame result.
        expect(!h.presented && old.releases==1,"stale proof or release changed the new window");
        h.updated(old); h.ui.step();
        expect(!h.presented,"old texture update was accepted as replacement proof");
        h.updated(next); h.ui.step();
        expect(h.presented,"fresh replacement proof did not restore preview");
        h.resized(720,1280);
        expect(next.width==720 && next.height==1280,"qualified replacement did not expand its buffer");
        expect(h.onSurfaceTextureDestroyed(old),"repeated old destroy attempted to retire the live successor");
        expect(h.current==replacement && h.presented,"stale destroy revoked the replacement");
        expect(replacement.scene.swaps==0 && next.releases==0,"replacement preview used the wrong lifetime");
        // A Home pause/detach must beat an already-queued frame and any new TextureView callback.
        h.onDetachedFromWindow();
        expect(!h.onSurfaceTextureDestroyed(next),"second worker still owned its texture");
        Surface resume=new Surface();
        h.available(resume,WIDTH,HEIGHT);
        expect(h.current==null && !h.presented && resume.width==0,"detached or paused preview reopened");
        h.drainUi(); RENDER.step();h.drainUi();
        expect(next.releases==1 && old.releases==1 && replacement.scene.closed,"pause release was not exact");
        // Usual Android ordering: replacement is already measured before Available.
        PreviewHost other=new PreviewHost();
        Surface direct=new Surface();
        other.available(direct,WIDTH,HEIGHT); RENDER.step();other.updated(direct);other.ui.step();
        expect(other.presented,"already-measured replacement was not admitted");
        other.attached=false;other.onDetachedFromWindow();other.drainUi();
        RENDER.step();other.drainUi();
        expect(other.onSurfaceTextureDestroyed(direct),"worker had already returned before destroy");
        expect(direct.releases==0,"renderer released TextureView-owned texture");

        PreviewHost blank=new PreviewHost();
        Surface positive=new Surface();
        blank.available(positive,WIDTH,HEIGHT);RENDER.step();blank.updated(positive);blank.ui.step();
        expect(blank.presented,"control did not latch");
        expect(!blank.onSurfaceTextureDestroyed(positive),"control worker already returned");
        blank.drainUi();RENDER.step();blank.drainUi();
        blank.blankCopy=true;
        Surface wrong=new Surface();
        blank.available(wrong,WIDTH,HEIGHT);RENDER.step();blank.updated(wrong);blank.ui.step();
        expect(!blank.presented && blank.rejected,"replacement reused proof despite an invalid footprint");
        expect(!blank.onSurfaceTextureDestroyed(wrong),"rejected renderer cleanup lost lease");
        RENDER.step();blank.drainUi();
        Surface afterReject=new Surface();
        blank.available(afterReject,WIDTH,HEIGHT);
        expect(blank.current==null && afterReject.width==0 && wrong.releases==1,
                "failure reopened the terminal preview or lost release");
    }
    /* PRODUCTION */
    static void expect(boolean yes,String reason){if(!yes)throw new AssertionError(reason);}
    void oneFrame(){ui.step();RENDER.step();ui.step();}
    public static void main(String[] args){
        PreviewHost h=new PreviewHost();Window w=h.fresh();
        h.requestFrame(w);expect(h.ui.q.isEmpty(),"speculative render before admission");
        h.latch(w,new ClassicAndroidVisualProbe.Result(),3000);
        expect(h.presented && h.ui.q.size()==1,"no idle frame queued after first visible footprint");
        expect(h.image.layout.width==-1 && h.image.layout.height==-1,"preview stayed at readback size");
        w.scene.width=1080;w.scene.height=1920;w.placement=homeView(1080,1920);
        for(int i=1;i<=4;i++){
            h.requestFrame(w);expect(h.ui.q.size()==1,"duplicate work");
            h.oneFrame();expect(w.scene.swaps==i && h.ui.q.size()==1,"stationary role stopped animating");
        }
        Scene.Model model=w.scene.model;
        expect(model.view==w.placement && model.drawWidth==1080 && model.drawHeight==1920
                && model.lookWidth==1080 && model.lookHeight==1920,"render and gaze disagree with EGL");
        w.input.down(11,1,4,5,400,560);h.requestFrame(w);h.oneFrame();
        expect(w.scene.tracking,"updated gaze lost");w.input.cancel();h.oneFrame();
        expect(!w.scene.tracking && h.ui.q.size()==1,"release stopped idle");
        w.input.down(11,1,4,5,400,560);w.scene.duringDraw=w.input::cancel;
        h.oneFrame();expect(w.scene.draws==7 && w.scene.swaps==6,"stale touch pose swapped");
        w.scene.duringDraw=()->{};h.oneFrame();
        expect(!w.scene.tracking && w.scene.swaps==7,"fresh neutral input failed to resume");
        w.scene.duringDraw=()->w.placement=homeView(720,1280);
        h.oneFrame();expect(w.scene.swaps==7,"stale placement swapped during resize");
        h.ui.step();h.retire();RENDER.step();RENDER.step();h.ui.step();
        expect(w.scene.closed && w.scene.swaps==7 && h.ui.q.isEmpty(),"retired worker still drawing");
        Window replacement=h.fresh();ClassicAndroidVisualProbe.Result bad=new ClassicAndroidVisualProbe.Result();
        bad.visiblePixels=0;h.latch(replacement,bad,3000);RENDER.step();h.ui.step();
        expect(!h.presented && replacement.scene.swaps==0 && h.ui.q.isEmpty(),"failed proof animated");
        replacementLifecycle();
        PreviewHost drag=new PreviewHost(); Window stroke=drag.fresh();
        drag.latch(stroke,new ClassicAndroidVisualProbe.Result(),3000);
        stroke.input.down(17,3,2,3,400,560);
        for (int k=0;k<12;k++) {
            final float x=3+k;
            stroke.scene.duringDraw=()->stroke.input.move(17,3,x,4);
            drag.oneFrame();
        }
        expect(stroke.scene.swaps==12,"continuous same-finger MOVE suppressed ready frames: "+stroke.scene.swaps);
        stroke.scene.duringDraw=()->stroke.input.up(17,3);
        drag.oneFrame();
        expect(stroke.scene.swaps==12,"released gesture swapped");
        stroke.input.down(17,3,7,8,400,560);
        stroke.scene.duringDraw=()->{stroke.input.cancel();stroke.input.down(17,3,7,8,400,560);};
        drag.oneFrame();
        expect(stroke.scene.swaps==12,"replacement gesture with reused id/time admitted old frame");
        stroke.scene.duringDraw=()->{};drag.oneFrame();
        expect(stroke.scene.swaps==13 && stroke.scene.tracking,"replacement gesture could not resume");
        System.out.println("PASS: same-view TextureView replacement needs a fresh sized frame and lease");
    }
}
"""
