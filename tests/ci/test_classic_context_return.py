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
    int readiness, resumes, stops;
    boolean idleDue;
    long pendingDrawOrder;
    Presentation presentation=new Presentation(this::windowChanged);
    Speech currentVoice, continuingVoice;
    Runnable continuingEnd;
    OutfitReturn outfitReturn;
    void seedNavigation() {
        OutfitReturn intent=new OutfitReturn(presentation,()->{throw new AssertionError("old navigation ran");});
        intent.ticket=new ReturnTicket(intent,true);
        outfitReturn=intent;
    }
    boolean hasNavigation(){return outfitReturn!=null;}
    final Consumer<BooleanSupplier> onWindowPresented = lease -> {
        ClassicSurfaceContextProbe.check(lease.getAsBoolean(),"readiness got a retired lease");
        readiness++;
    };
    final LongSupplier time=SystemClock::elapsedRealtime;
    final PeerClock clock=new PeerClock();
    final class PeerClock {
        Runnable scheduledCutoff;
        int cancelledCutoffs;
        long now(){return time.getAsLong();}
        void cancel(Runnable callback){
            ClassicSurfaceContextProbe.check(callback==scheduledCutoff,"cancelled a different speech cutoff");
            scheduledCutoff=null;
            cancelledCutoffs++;
        }
    }
    final Speaker speaker=new Speaker();
    final class Speaker {
        void stop(){stops++;}
        void play(Speech line, BooleanSupplier lease){
            ClassicSurfaceContextProbe.check(lease.getAsBoolean(),"speech got a retired lease");
            resumes++;
        }
    }
    static final class Session {
        Object completionOrder;
        Runnable completion;
        int retiredCompletions;
        void cancelCompletion(){
            if(completion!=null) retiredCompletions++;
            completionOrder=null;
            completion=null;
        }
        void release(){throw new AssertionError("unexpected playback failure");}
    }
    final Session session=new Session();
    enum VoiceSource { TOUCH }
    boolean canDispatch(){return presentation.visible();}
    boolean allowsVoice(VoiceSource source){return true;}
    void cancelIdle(){}
    void scheduleIdle(){throw new AssertionError("test is an existing speech order");}
    // PRESENTATION
    // WINDOW_CALLBACKS
}
final class SystemClock { static long now=1000; static long elapsedRealtime(){return now;} }
final class ClassicSurfaceContextProbe {
    int nextSwapError, errors, opens, closes, cancellations, cueStops, inputRevocations, motionResumes;
    final ArrayDeque<Runnable> gl = new ArrayDeque<>(), frames = new ArrayDeque<>(), ui = new ArrayDeque<>();
    final ClassicRenderLoop loop=new ClassicRenderLoop(new ClassicRenderLoop.Queue(){
        public void post(Runnable work){gl.add(work);}
        public long nowMillis(){return SystemClock.now;}
        public void nextFrame(Runnable work,long delay){frames.add(work);}
    },ui::add);
    final List<Scene> scenes = new ArrayList<>();
    boolean released, holdPresentation, attached=true, missingPose;
    boolean contextRetried;
    Object faceAccessibilityOffer;
    BooleanSupplier faceAccessibilityWindow;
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
    ClassicGaze.Drawn gazeHistory;
    interface Model {
        final class HairHistory {}
        interface SettledMotion { default boolean fullySettled(){return false;} }
        final class MotionHistory { SettledMotion shown; }
    }
    static final class VisualIdentity { final Object paintIdentity=new Object(); }
    static final class NativePack { final VisualIdentity visual=new VisualIdentity(); }
    final NativePack pack = new NativePack();
    // FOREGROUND_BASIS_FIELDS
    static final class ResizedLook {}
    Model.HairHistory hairHistory;
    Model.MotionHistory settledMotionHistory;
    PausedPaint pausedPaint;
    Model.MotionHistory resumedPaint;
    boolean foregroundPage = true;
    // The EGL-only peer has no admitted shared-original page draw-order policy.
    boolean drawOrders = false;
    long viewportVersion;
    Runnable duringSwap;
    final class ClassicHomePlayback {
        void nativeViewResumed(){motionResumes++;}
        void stopActivities(){cueStops++;}
        boolean isForegroundPage(){return foregroundPage;}
        boolean usesL3Activities(){return !foregroundPage;}
        boolean canCarryForegroundBasis(){return false;}
    }
    final class Graphics { static ClassicRenderLoop LOOP; }
    boolean isAttachedToWindow(){return attached;}
    boolean isAvailable(){return attached && nativeTexture!=null;}
    SurfaceTexture getSurfaceTexture(){return nativeTexture;}
    boolean isShown(){return attached;}
    void cancelGesture(){cancellations++;}
    // LIFECYCLE

    final class Scene implements ClassicRenderLoop.Scene {
        final SurfaceTexture surface;
        ResizedLook resizedLook;
        final ClassicGaze.Drawn gaze = gazeHistory;
        final Model.HairHistory hair = hairHistory;
        final Model.MotionHistory settledMotion = settledMotionHistory;
        Model.MotionHistory continuedPaint;
        Model.SettledMotion foregroundBasis;
        final ClassicGlWindow egl=new ClassicGlWindow();
        final List<String> motion=new ArrayList<>();
        Scene(SurfaceTexture surface,int width,int height, ClassicShake.Roll resizedRoll,
                ClassicPose.Drawn resizedPose){
            check(resizedRoll==null && resizedPose==null,"unpainted EGL peer received a snapshot");
            this.surface=surface;scenes.add(this);
        }
        ClassicShake.Roll rollForReplacement(){return null;} // No sensor paint in this EGL peer.
        ClassicPose.Drawn poseForReplacement(){return null;} // Covered by the staged authored model.
        public void open(){opens++;egl.open(surface);}
        public ClassicFrame draw(){egl.swap();return missingPose ? null : new ClassicFrame();}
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
                        case "eglSwapBuffers":
                            if (duringSwap != null) duringSwap.run();
                            return nextSwapError==0;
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
        check(motionResumes==1,"initial native resume did not arm page motion");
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
        check(scenes.get(0).gaze != null && scenes.get(1).gaze == scenes.get(0).gaze,
                "same-presentation EGL recovery abandoned the displayed-look holder");
        check(scenes.get(0).hair != null && scenes.get(1).hair == scenes.get(0).hair,
                "same-presentation EGL recovery abandoned the hair history");
        check(scenes.get(1).settledMotion != null && scenes.get(1).settledMotion == scenes.get(0).settledMotion,
                "same-presentation EGL recovery abandoned the settled motion holder");
        check(motionResumes==1,"same-presentation EGL recovery rearmed the motion deadline");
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
        check(scenes.get(1).gaze != null && scenes.get(1).gaze != scenes.get(0).gaze,
                "the synchronized replacement acquired an earlier presentation's gaze");
        check(scenes.get(1).hair != null && scenes.get(1).hair != scenes.get(0).hair,
                "the synchronized replacement acquired an earlier presentation's hair history");
    }

    void pauseDoesNotCarryTheGazeIntoANewPresentation() {
        start(ignored -> {});
        ClassicGaze.Drawn before = gazeHistory;
        Model.HairHistory hair = hairHistory;
        Model.MotionHistory settled = settledMotionHistory;
        pause();
        check(before != null && gazeHistory == null && target == null,
                "actual pause kept a stale displayed-look holder or presentation");
        check(hair != null && hairHistory == null, "actual pause kept a stale hair history");
        check(settled != null && settledMotionHistory == null && pausedPaint == null,
                "foreground pause kept stale settled motion or a Home paint");
        deliver(gl);
        start(ignored -> {});
        check(gazeHistory != null && gazeHistory != before && trackingScene.gaze == gazeHistory,
                "newly resumed view borrowed a paused role's displayed look");
        check(settledMotionHistory != null && settledMotionHistory != settled
                && trackingScene.settledMotion == settledMotionHistory && trackingScene.continuedPaint == null,
                "a new foreground presentation inherited the retired motion holder");
        check(hairHistory != null && hairHistory != hair && trackingScene.hair == hairHistory,
                "newly resumed view borrowed a paused role's hair history");
    }

    void proveReplacementPose(int end) {
        ClassicPerformer player=new ClassicPerformer();
        resume(player.presentation);
        deliver(gl); deliver(ui);
        check(player.readiness==1,"did not initialize ordinary presentation");
        player.currentVoice=new ClassicPerformer.Speech("line",SystemClock.now,1000,ClassicPerformer.VoiceSource.TOUCH);
        player.seedNavigation();
        player.session.completionOrder=new Object();
        player.session.completion=() -> {throw new AssertionError("retired navigation ran");};
        BooleanSupplier old=target.lease();
        next(EGL11.EGL_CONTEXT_LOST);
        deliver(ui);
        check(player.session.completionOrder==null && player.session.completion==null
                && player.session.retiredCompletions==1 && !player.hasNavigation(),
                "old window lost without retiring its pending dress-up completion");
        missingPose=true;
        deliver(gl); deliver(ui);
        BooleanSupplier beforeProof=target.lease();
        check(!target.visible() && !beforeProof.getAsBoolean() && !old.getAsBoolean()
                && loop.inputWindow(target)==null && player.readiness==1 && player.resumes==0 && player.stops==1,
                "null recovered swap published readiness or resumed interrupted speech");
        next(0);deliver(ui);
        check(player.readiness==1 && player.resumes==0,"repeated null produced a window callback");
        if (end==1) {
            missingPose=false;
            next(0); // A valid draw whose UI receipt is retired before delivery.
            loop.stop(target);
            deliver(ui);deliver(gl);
            check(errors==0 && !target.visible() && player.readiness==1 && player.resumes==0,
                    "a queued recovered swap outlived its exact owner");
        } else if (end==2) {
            next(EGL11.EGL_CONTEXT_LOST);
            deliver(ui);deliver(gl);
            check(errors==1 && !target.visible() && opens==2 && player.readiness==1 && player.resumes==0,
                    "second loss activated an unproved recovery");
        } else {
            missingPose=false;next(0);
            missingPose=true;next(0);deliver(ui);
            check(!target.visible() && player.readiness==1 && player.resumes==0,
                    "coalesced null promoted an older non-null geometry");
            missingPose=false;next(0);deliver(ui);
            check(target.visible() && !beforeProof.getAsBoolean() && player.readiness==2 && player.resumes==1,
                    "a valid replacement did not resume its exact role once");
            missingPose=true;next(0);deliver(ui);
            check(target.visible() && loop.inputWindow(target)==null && player.readiness==2 && player.resumes==1,
                    "after admission, ordinary null handling must not repeat a callback");
        }
        check(player.session.completionOrder==null && player.session.completion==null
                && player.session.retiredCompletions==1,
                "recovered or retired native window borrowed the old navigation completion");
    }

    void carriedVoiceDoesNotFollowTheTexture() {
        ClassicPerformer player=new ClassicPerformer();
        resume(player.presentation);
        deliver(gl);deliver(ui);
        player.continuingVoice=new ClassicPerformer.Speech(
                "older",SystemClock.now,1000,ClassicPerformer.VoiceSource.TOUCH);
        Runnable cutoff=() -> { throw new AssertionError("retired cutoff ran"); };
        player.continuingEnd=cutoff;
        player.clock.scheduledCutoff=cutoff;
        BooleanSupplier original=target.lease();
        next(EGL11.EGL_CONTEXT_LOST);
        deliver(ui);
        check(!original.getAsBoolean() && player.continuingVoice==null && player.continuingEnd==null
                && player.clock.scheduledCutoff==null && player.clock.cancelledCutoffs==1 && player.stops==1,
                "original window loss did not retire the carried voice and its own cutoff");
        deliver(gl);deliver(ui);
        check(target.visible() && player.readiness==2 && player.resumes==0 && player.stops==1
                && player.clock.cancelledCutoffs==1,
                "the superseded recording followed the replacement texture");
    }

    void normalNullStillPublishes(boolean held) {
        ClassicPerformer player=new ClassicPerformer();
        holdPresentation=held;
        missingPose=true;
        resume(player.presentation);
        deliver(gl);deliver(ui);
        BooleanSupplier lease=target.lease();
        check(lease.getAsBoolean() && player.readiness==1 && loop.inputWindow(target)==null,
                "normal or held first-frame admission changed");
        if (held) check(loop.accept(target,lease),"existing held acceptance was blocked");
    }

    void passiveNativeRetirement() {
        List<Boolean> windows = new ArrayList<>();
        start(windows::add);
        ClassicPerformer.Presentation old = target;
        BooleanSupplier oldFrame = old.lease();
        check(oldFrame.getAsBoolean() && loop.inputWindow(old) != null, "passive test has no trusted native frame");
        duringSwap = () -> check(retireForPassiveBackdrop() == null && oldFrame.getAsBoolean(),
                "an actual acquired EGL swap was not refused");
        next(0);
        duringSwap = null;
        deliver(ui);
        loop.command(old, scene -> check(retireForPassiveBackdrop() == null && oldFrame.getAsBoolean(),
                "an already admitted native command was not refused"));
        deliver(gl);
        BooleanSupplier passive = retireForPassiveBackdrop();
        check(passive != null && !oldFrame.getAsBoolean() && loop.inputWindow(old) == null
                && windows.equals(List.of(true, false)), "passive paint kept a live run or input lease");
        pause();
        deliver(gl);
        check(passive.getAsBoolean() && closes == 1, "passive layer retained native work instead of only identity");
        int frameCount = frames.size();
        while (!frames.isEmpty()) frames.remove().run();
        check(frameCount > 0 && frames.isEmpty() && closes == 1 && opens == 1,
                "old queued frames requested more native rendering while passive");
        viewportVersion++; // Same wrapper but a native size/lifetime callback invalidates old paint.
        check(!passive.getAsBoolean(), "the last passive image survived a native change");
        nativeTexture = new SurfaceTexture();
        check(!passive.getAsBoolean(), "passive image was granted to a new native window");
    }

    void passiveRequiresUnmaskedCurrentRole() {
        start(ignored -> {});
        foregroundPage = false;
        check(retireForPassiveBackdrop() == null, "ordinary Home could keep an unrelated backdrop");
        foregroundPage = true;
        nativeTexture = new SurfaceTexture();
        check(retireForPassiveBackdrop() == null, "changed native texture received backdrop authority");

        ClassicSurfaceContextProbe held = new ClassicSurfaceContextProbe();
        held.holdPresentation = true;
        held.start(ignored -> {});
        check(held.retireForPassiveBackdrop() == null, "previous held swap supplied passive pixels");
        ClassicSurfaceContextProbe missing = new ClassicSurfaceContextProbe();
        missing.missingPose = true;
        missing.start(ignored -> {});
        check(missing.retireForPassiveBackdrop() == null, "unproved pose supplied passive pixels");
    }

    static int checks;
    static void check(boolean valid,String why){if(!valid)throw new AssertionError(why);checks++;}
    public static void main(String[] args){
        new ClassicSurfaceContextProbe().recover();
        for(int end=0; end<3; end++) new ClassicSurfaceContextProbe().proveReplacementPose(end);
        new ClassicSurfaceContextProbe().carriedVoiceDoesNotFollowTheTexture();
        new ClassicSurfaceContextProbe().normalNullStillPublishes(false);
        new ClassicSurfaceContextProbe().normalNullStillPublishes(true);
        new ClassicSurfaceContextProbe().refusal(0x300d,false,false); // EGL_BAD_SURFACE
        new ClassicSurfaceContextProbe().refusal(EGL11.EGL_CONTEXT_LOST,false,true);
        new ClassicSurfaceContextProbe().refusal(EGL11.EGL_CONTEXT_LOST,true,false);
        new ClassicSurfaceContextProbe().replayDoesNotReachRetiredSurface();
        new ClassicSurfaceContextProbe().reentrantAttachmentSurvives();
        new ClassicSurfaceContextProbe().pauseDoesNotCarryTheGazeIntoANewPresentation();
        new ClassicSurfaceContextProbe().passiveNativeRetirement();
        new ClassicSurfaceContextProbe().passiveRequiresUnmaskedCurrentRole();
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
        signatures = ("private void open()",
                      "private void open(boolean replacement, ClassicShake.Roll resizedRoll,",
                      "public void resume(", "public void body(",
                      "public void lip(", "private boolean recoverContext(", "private boolean ownsFailedScene(",
                      "private void stop()", "private void stopInputs()", "public void pause()",
                      "private static final class PausedPaint", "private boolean sameNativePaint(",
                      "private static final class ForegroundBasis",
                      "private PausedPaint paintForPause(", "private Model.MotionHistory takePausedPaint(",
                      "public BooleanSupplier retireForPassiveBackdrop()")
        adapter = "\n".join(block(base, signature) for signature in signatures if signature in base)
        callbacks = "\n".join(block(performer, signature) for signature in
                              ("interface OrderFrame", "static final class Speech", "private static final class OutfitReturn",
                               "private static final class ReturnTicket", "private boolean ownsOutfitReturn(", "private void windowChanged(",
                               "private void clearContinuingVoice(", "private void speak(",
                               "private boolean ownsSpeech("))
        probe = (PROBE.replace("// PRESENTATION", block(performer, "static final class Presentation"))
                 .replace("// WINDOW_CALLBACKS", callbacks).replace("// LIFECYCLE", adapter)
                 .replace("// FOREGROUND_BASIS_FIELDS",
                          "ForegroundBasis retiredForegroundBasis; Model.SettledMotion offeredForegroundBasis; "
                          "long foregroundBasisDetachEpoch;"
                          if "private static final class ForegroundBasis" in base else ""))
        with tempfile.TemporaryDirectory() as out:
            paths = []
            for name, java in dict(PEERS, ClassicSurfaceContextProbe=probe).items():
                p = Path(out) / (name + ".java")
                p.write_text(java, encoding="utf-8")
                paths.append(p)
            paths.extend(SRC / (name + ".java") for name in
                         ("ClassicRenderLoop", "ClassicMotionState", "ClassicGlWindow"))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main",
                            "-sourcepath", str(ROOT / "app/src/main/java"), "-d", out, *paths],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", out, "org.mimikko.launcher.companion.ClassicSurfaceContextProbe"],
                           check=True, timeout=15)
