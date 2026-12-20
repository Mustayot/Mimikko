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
                            for name in ("latch", "requestFrame", "retire", "active", "reject"))
        render = (ROOT / "experiments/classic-runtime/android-visual/ClassicAndroidVisualProbe.java").read_text()
        pose = re.search(r"(?ms)^        void drawPose\(.*?^        }", render).group()
        with tempfile.TemporaryDirectory() as work:
            path = Path(work) / "PreviewHost.java"
            path.write_text(HOST.replace("/* PRODUCTION */", methods).replace("/* POSE */", pose))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                            "-d", work, str(path)], check=True)
            subprocess.run(["java", "-cp", work, "PreviewHost"], check=True)


HOST = r"""
import java.util.ArrayDeque;
import java.util.function.BooleanSupplier;
import java.io.IOException;
class PreviewHost {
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
    final class Image extends View {
        Surface texture;
        Surface getSurfaceTexture(){return texture;}
        boolean isAvailable(){return texture!=null;}
        void setVisibility(int state){}
    }
    static class Surface {long getTimestamp(){return 1;}void release(){}}
    static class VisualSurfaceLease {static int COPY_START_A=1,COPY_START_B=2;
        boolean inspectable(boolean available,long stamp){return available && stamp>0;}
        static int copiedVisible(int[] a,int[] b){return 1;}boolean returnedOnUi(){return false;}}
    static class HistoricalGeometryFootprint {static boolean positive(int[] p,int a,int b){return a==b;}}
    static class ClassicAndroidVisualProbe {static class Result{int visiblePixels=1;}}
    static class HistoricalGeometryInput {
        static class Point{float x,y;} Point p;Point point(){return p;} void cancel(){p=null;}
    }
    static class Scene {
        int swaps,draws,width=400,height=560;boolean tracking,closed;
        Runnable duringDraw=()->{};
        final class Model {
            void look(boolean t,float x,float y,int w,int h){tracking=t;}
            void draw(int w,int h){if(closed)throw new AssertionError("draw after close");draws++;duringDraw.run();}
        }
        final class Graphics {void swap(){swaps++;}}
        final Model model=new Model();final Graphics window=new Graphics();
        /* POSE */
        void close(){closed=true;}
    }
    static class Window {Surface surface=new Surface();boolean retired,framePending;
        Scene scene=new Scene();VisualSurfaceLease lease=new VisualSurfaceLease();
        HistoricalGeometryInput input=new HistoricalGeometryInput();}
    final Image image=new Image(),label=new Image();
    static int VISIBLE=1,INVISIBLE=0,FRAME_MS=33,WIDTH=400,HEIGHT=560;
    Window current;boolean presented;boolean isAttachedToWindow(){return true;}
    Object getParent(){return null;}int[] copy(Bitmap b,int sentinel)throws IOException{return new int[1];}
    Window fresh(){current=new Window();image.texture=current.surface;return current;}
    /* PRODUCTION */
    static void expect(boolean yes,String reason){if(!yes)throw new AssertionError(reason);}
    void oneFrame(){ui.step();RENDER.step();ui.step();}
    public static void main(String[] args){
        PreviewHost h=new PreviewHost();Window w=h.fresh();
        h.requestFrame(w);expect(h.ui.q.isEmpty(),"speculative render before admission");
        h.latch(w,new ClassicAndroidVisualProbe.Result(),3000);
        expect(h.presented && h.ui.q.size()==1,"no idle frame queued after first visible footprint");
        for(int i=1;i<=4;i++){
            h.requestFrame(w);expect(h.ui.q.size()==1,"duplicate work");
            h.oneFrame();expect(w.scene.swaps==i && h.ui.q.size()==1,"stationary role stopped animating");
        }
        w.input.p=new HistoricalGeometryInput.Point();h.requestFrame(w);h.oneFrame();
        expect(w.scene.tracking,"updated gaze lost");w.input.cancel();h.oneFrame();
        expect(!w.scene.tracking && h.ui.q.size()==1,"release stopped idle");
        w.input.p=new HistoricalGeometryInput.Point();w.scene.duringDraw=w.input::cancel;
        h.oneFrame();expect(w.scene.draws==7 && w.scene.swaps==6,"stale touch pose swapped");
        w.scene.duringDraw=()->{};h.oneFrame();
        expect(!w.scene.tracking && w.scene.swaps==7,"fresh neutral input failed to resume");
        h.ui.step();h.retire();RENDER.step();RENDER.step();h.ui.step();
        expect(w.scene.closed && w.scene.swaps==7 && h.ui.q.isEmpty(),"retired worker still drawing");
        Window replacement=h.fresh();ClassicAndroidVisualProbe.Result bad=new ClassicAndroidVisualProbe.Result();
        bad.visiblePixels=0;h.latch(replacement,bad,3000);RENDER.step();h.ui.step();
        expect(!h.presented && replacement.scene.swaps==0 && h.ui.q.isEmpty(),"failed proof animated");
    }
}
"""
