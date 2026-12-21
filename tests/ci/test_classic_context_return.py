"""Replay the native TextureView handoff against the real render loop and EGL swap adapter."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/org/mimikko/launcher/companion"
EGL = "javax.microedition.khronos.egl"

PEERS = {
    "SurfaceTexture": "package android.graphics; public class SurfaceTexture {}",
    "GL10": "package javax.microedition.khronos.opengles; public interface GL10 {}",
    "EGL11": f"package {EGL}; public interface EGL11 extends EGL10 {{ int EGL_CONTEXT_LOST=0x300e; }}",
    **{name: f"package {EGL}; public class {name} {{}}"
       for name in ("EGLDisplay", "EGLConfig", "EGLSurface")},
    "EGLContext": f"""package {EGL};
        import javax.microedition.khronos.opengles.GL10;
        public class EGLContext {{
            public static EGL10 egl;
            public static Object getEGL() {{ return egl; }}
            public Object getGL() {{ return new GL10(){{}}; }}
        }}""",
    "EGL10": f"""package {EGL};
        public interface EGL10 {{
            Object EGL_DEFAULT_DISPLAY=new Object();
            EGLDisplay EGL_NO_DISPLAY=new EGLDisplay();
            EGLContext EGL_NO_CONTEXT=new EGLContext();
            EGLSurface EGL_NO_SURFACE=new EGLSurface();
            int EGL_SURFACE_TYPE=1,EGL_WINDOW_BIT=2,EGL_RENDERABLE_TYPE=3,EGL_RED_SIZE=4,
                EGL_GREEN_SIZE=5,EGL_BLUE_SIZE=6,EGL_ALPHA_SIZE=7,EGL_NONE=8,EGL_WIDTH=9,EGL_HEIGHT=10;
            EGLDisplay eglGetDisplay(Object target);
            boolean eglInitialize(EGLDisplay d,int[] versions);
            boolean eglChooseConfig(EGLDisplay d,int[] attrs,EGLConfig[] out,int size,int[] count);
            EGLContext eglCreateContext(EGLDisplay d,EGLConfig c,EGLContext old,int[] attrs);
            EGLSurface eglCreateWindowSurface(EGLDisplay d,EGLConfig c,Object target,int[] attrs);
            boolean eglMakeCurrent(EGLDisplay d,EGLSurface draw,EGLSurface read,EGLContext c);
            boolean eglQuerySurface(EGLDisplay d,EGLSurface target,int attribute,int[] value);
            boolean eglSwapBuffers(EGLDisplay d,EGLSurface target);
            int eglGetError();
            boolean eglDestroySurface(EGLDisplay d,EGLSurface target);
            boolean eglDestroyContext(EGLDisplay d,EGLContext target);
            boolean eglTerminate(EGLDisplay d);
        }}""",
}

PROBE = """package org.mimikko.launcher.companion;
import android.graphics.SurfaceTexture;
import java.lang.reflect.Proxy;
import java.util.*;
import java.util.function.*;
import javax.microedition.khronos.egl.*;

final class ClassicFrame {
    boolean contains(float x,float y){return true;}
    String actionAt(int gesture,float x,float y){return "tap_face";}
}
final class ClassicHitAreas { static final int TAP=1; }
final class ClassicPerformer {
    // PRESENTATION
}
final class SystemClock { static long now=1000; static long elapsedRealtime(){return now;} }
final class ClassicSurfaceContextProbe {
    int nextSwapError, errors, opens, closes, cancellations, cueStops, inputRevocations;
    final ArrayDeque<Runnable> gl = new ArrayDeque<>(), frames = new ArrayDeque<>(), ui = new ArrayDeque<>();
    final ClassicRenderLoop loop=new ClassicRenderLoop(new ClassicRenderLoop.Queue(){
        public void post(Runnable work){gl.add(work);}
        public long nowMillis(){return SystemClock.now;}
        public void nextFrame(Runnable work,long delay){frames.add(work);}
    },ui::add);
    final List<Scene> scenes = new ArrayList<>();
    boolean released, holdPresentation, attached=true;
    boolean contextRetried;
    int width=128,height=256;
    SurfaceTexture texture=new SurfaceTexture(), nativeTexture=texture;
    Scene trackingScene;
    ClassicPerformer.Presentation target;
    final ClassicMotionState motion=new ClassicMotionState();
    final Consumer<BooleanSupplier> failed = exact -> { if(exact.getAsBoolean()) errors++; };
    final Consumer<BooleanSupplier> workspaceWindow = lease -> { if(lease==null) inputRevocations++; };
    ViewPosition position;
    final ClassicHomePlayback playback=new ClassicHomePlayback();
    static class ViewPosition { void start(){} void stop(){} }
    final class ClassicHomePlayback { void stopActivities(){cueStops++;} }
    final class Graphics { static ClassicRenderLoop LOOP; }
    boolean isAttachedToWindow(){return attached;}
    boolean isAvailable(){return attached && nativeTexture!=null;}
    SurfaceTexture getSurfaceTexture(){return nativeTexture;}
    boolean isShown(){return attached;}
    void cancelGesture(){cancellations++;}
    // LIFECYCLE

    final class Scene implements ClassicRenderLoop.Scene {
        final SurfaceTexture surface;
        final ClassicGlWindow egl=new ClassicGlWindow();
        final List<String> motion=new ArrayList<>();
        Scene(SurfaceTexture surface,int width,int height){this.surface=surface;scenes.add(this);}
        public void open(){opens++;egl.open(surface);}
        public ClassicFrame draw(){egl.swap();return new ClassicFrame();}
        public void close(){closes++;egl.close();}
        public void idle(){}
        public void body(String key,int fadeIn,int fadeOut,long start){motion.add("body:"+key+":"+start);}
        public void lip(String key,long start){motion.add("lip:"+key+":"+start);}
    }

    ClassicSurfaceContextProbe() {
        Graphics.LOOP=loop;
        EGLContext.egl=(EGL10)Proxy.newProxyInstance(EGL10.class.getClassLoader(),new Class[]{EGL10.class},
                (proxy,method,args) -> {
                    switch(method.getName()){
                        case "eglGetDisplay": return new EGLDisplay();
                        case "eglChooseConfig":
                            ((EGLConfig[])args[2])[0]=new EGLConfig(); ((int[])args[4])[0]=1; return true;
                        case "eglCreateContext":return new EGLContext();
                        case "eglCreateWindowSurface":
                            check(args[2]==nativeTexture, "opened a different native texture");return new EGLSurface();
                        case "eglSwapBuffers":return nextSwapError==0;
                        case "eglGetError":int result=nextSwapError;nextSwapError=0;return result;
                        default:return true;
                    }
                });
    }
    void deliver(ArrayDeque<Runnable> tasks){while(!tasks.isEmpty())tasks.remove().run();}
    void start(Consumer<Boolean> windows){
        resume(new ClassicPerformer.Presentation((source,available) -> windows.accept(available)));
        deliver(gl);deliver(ui);
    }
    void next(int error){
        nextSwapError=error;
        frames.remove().run(); // exactly one later draw
    }
    void recover() {
        List<Boolean> windows = new ArrayList<>();
        start(windows::add);
        BooleanSupplier old=target.lease();
        check(old.getAsBoolean()&&loop.inputWindow(target)!=null,"initial exact window missing");
        body("tap",300,300,1000,1000);lip("speech",1000,1000);deliver(gl);
        SystemClock.now=1250;
        next(EGL11.EGL_CONTEXT_LOST);
        check(!old.getAsBoolean()&&loop.inputWindow(target)==null&&opens==1,"failed swap kept present lease");
        deliver(ui);
        check(errors==0 && scenes.size()==2 && windows.equals(Arrays.asList(true,false))
                && inputRevocations==1 && cancellations==1 && cueStops==1 && closes==1,
                "recoverable swap was treated as a fatal backend failure");
        deliver(gl);
        check(!target.lease().getAsBoolean(),"producer swap alone reopened UI input");
        deliver(ui);
        check(opens==2 && target.lease().getAsBoolean() && !old.getAsBoolean()
                && loop.inputWindow(target)!=null && windows.equals(Arrays.asList(true,false,true)),
                "new context did not get a distinct live window");
        check(scenes.get(1).motion.equals(Arrays.asList("lip:speech:1000","body:tap:1000")),
                "same owned action lost original body or lip start");
        next(EGL11.EGL_CONTEXT_LOST);
        deliver(ui);deliver(gl);
        check(errors==1 && opens==2 && closes==2 && !target.lease().getAsBoolean(),"context retry spun");
    }
    void refusal(int error,boolean held,boolean changedNative) {
        List<Boolean> windows=new ArrayList<>();
        holdPresentation=held;
        if(held) nextSwapError=error;
        start(windows::add);
        if(!held) {
            next(error);
            if(changedNative) nativeTexture=new SurfaceTexture();
            deliver(ui);
        }
        deliver(gl);
        check(opens==1 && errors==1 && !target.lease().getAsBoolean(),
                "fatal, held or foreign context acquired a second trial");
    }

    void replayDoesNotReachRetiredSurface() {
        List<Boolean> windows = new ArrayList<>();
        start(windows::add);
        next(EGL11.EGL_CONTEXT_LOST);
        loop.stop(target); // SurfaceTexture destruction won the UI race.
        deliver(ui);deliver(gl);
        check(errors==0 && opens==1 && closes==1 && scenes.size()==1
                && windows.equals(Arrays.asList(true,false)), "retired error affected Home or started a retry");
    }
    void reentrantAttachmentSurvives() {
        List<Boolean> windows = new ArrayList<>();
        start(up -> {
            windows.add(up);
            if (!up) resume(new ClassicPerformer.Presentation((source, ready) -> windows.add(ready)));
        });
        ClassicPerformer.Presentation retired = target;
        next(EGL11.EGL_CONTEXT_LOST);
        deliver(ui);deliver(gl);deliver(ui);
        check(target!=retired && target.lease().getAsBoolean() && errors==0 && opens==2
                && windows.equals(Arrays.asList(true,false,true)),
                "failed lease's callback affected a newly attached owner");
    }

    static int checks;
    static void check(boolean valid,String why){if(!valid)throw new AssertionError(why);checks++;}
    public static void main(String[] args){
        new ClassicSurfaceContextProbe().recover();
        new ClassicSurfaceContextProbe().refusal(0x300d,false,false); // EGL_BAD_SURFACE
        new ClassicSurfaceContextProbe().refusal(EGL11.EGL_CONTEXT_LOST,false,true);
        new ClassicSurfaceContextProbe().refusal(EGL11.EGL_CONTEXT_LOST,true,false);
        new ClassicSurfaceContextProbe().replayDoesNotReachRetiredSurface();
        new ClassicSurfaceContextProbe().reentrantAttachmentSurvives();
        System.out.println("M128/Home EGL context return: "+checks+" controls");
    }
}
"""


def block(source, signature):
    first = source.index(signature)
    opening = source.index("{", first)
    for match in re.finditer(r"[{}]", source[opening:]):
        if match.group() == "{":
            if match.start() == 0:
                depth = 0
            depth += 1
        else:
            depth -= 1
            if depth == 0:
                return source[first:opening + match.end()]
    raise AssertionError(signature)


class ClassicContextReturnTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_current_texture_rebuild_from_native_swap_error(self):
        base = (SRC / "ClassicSurface.java").read_text()
        performer = (SRC / "ClassicPerformer.java").read_text()
        signatures = ("private void open()", "public void resume(", "public void body(",
                      "public void lip(", "private boolean recoverContext(", "private boolean ownsFailedScene(")
        adapter = "\n".join(block(base, signature) for signature in signatures if signature in base)
        probe = (PROBE.replace("// PRESENTATION", block(performer, "static final class Presentation"))
                 .replace("// LIFECYCLE", adapter))
        with tempfile.TemporaryDirectory() as out:
            paths = []
            for name, java in dict(PEERS, ClassicSurfaceContextProbe=probe).items():
                p = Path(out) / (name + ".java")
                p.write_text(java, encoding="utf-8")
                paths.append(p)
            paths.extend(SRC / (name + ".java") for name in
                         ("ClassicRenderLoop", "ClassicMotionState", "ClassicGlWindow"))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", out, *paths],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", out, "org.mimikko.launcher.companion.ClassicSurfaceContextProbe"],
                           check=True, timeout=15)
