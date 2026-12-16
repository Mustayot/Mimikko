"""Drive the actual Classic attachment and Home pre-draw loop with a synthetic Workspace."""
from pathlib import Path
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[3]
SOURCE = (ROOT / "app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java").read_text()


def block(declaration):
    start = SOURCE.index("    " + declaration)
    return SOURCE[start:SOURCE.index("\n    }", start) + 6]


HOST = """
public class TravelHome {
    final static int VISIBLE = 0, INVISIBLE = 4;
    static class SystemClock {
        static long time;
        static long uptimeMillis(){return time;}
    }
    static class Workspace {
        enum State { NORMAL, OVERVIEW, SPRING_LOADED, NORMAL_HIDDEN, OVERVIEW_HIDDEN }
        State mode = State.NORMAL;
        boolean animated, settled = true;
        State getState(){return mode;}
        boolean isSwitchingState(){return animated;}
        boolean isCompanionPageSettled(){return settled && mode == State.NORMAL;}
    }
    static class Animator {
        long duration;
        float target;
        Runnable end;
        int started;
        Animator translationY(float value){target=value; return this;}
        Animator setDuration(long ms){duration=ms; return this;}
        Animator withEndAction(Runnable action){end=action; return this;}
        void start(){started++;}
        void cancel(){end=null;}
    }
    static class View {
        int visibility = INVISIBLE, height=1680;
        float y;
        final Animator animator = new Animator();
        Animator animate(){return animator;}
        void setActive(boolean b){}
        void setVisibility(int i){visibility=i;}
        void setTranslationY(float value){y=value;}
        int getHeight(){return height;}
        View getRootView(){return this;}
        void finish(){
            y=animator.target;
            Runnable next=animator.end;
            animator.end=null;
            next.run();
        }
    }
    static class ClassicReadiness {
        static class Snapshot { boolean isPreparedOriginal(){return true;} }
        static class Trial {}
        static Snapshot selected;
        static Snapshot current(){return selected;}
    }
    static class Session {
        int resumed, paused;
        boolean closed;
        void resume(){resumed++;}
        void pause(){paused++;}
        boolean closed(){return closed;}
        void release(){closed=true;}
    }
    static class ClassicHomePlayback {
        final Session session = new Session();
        final View view = new View();
        boolean original = true;
        boolean usesL3Activities(){return original;}
        void refreshPresentation(){}
    }

    final Workspace workspace = new Workspace();
    final TravelHome launcher = this;
    boolean resumed = true, active = true, disposed, visible = true, focus = true, show = true;
    boolean locked, drag, modal;
    boolean showCharacter(){return show;}
    boolean hasWindowFocus(){return focus;}
    boolean isAttachedToWindow(){return visible;}
    boolean isShown(){return visible;}
    int getWindowVisibility(){return visible ? VISIBLE : INVISIBLE;}
    boolean isWorkspaceLocked(){return locked;}
    TravelHome getDragController(){return this;}
    TravelHome getAccessibilityDelegate(){return this;}
    boolean isDragging(){return drag;}
    boolean isInAccessibleDrag(){return false;}
    static class AbstractFloatingView {
        static Object getTopOpenView(TravelHome l){return l.modal ? l : null;}
    }

    ClassicAttachment startup, candidate, classic;
    boolean canPresentCharacter(){return show && canPresent();}
    void removeView(View v){}
    void revokeInput(ClassicAttachment owner){revocations++;}
    int revocations;
    long due;
    void postInvalidateDelayed(long delay){due=SystemClock.time+delay;}
    void invalidate(){}
    void post(Runnable r){}
    void failAttachment(ClassicAttachment a){}
    void prepareClassic(){}
    void resumeStartup(){throw new AssertionError();}
    void suspendStartup(){}
    boolean canPresentFixture(){return false;}
    final View figure=new View(){};
    void stopFixture(){}
    // PRODUCTION

    void start(){
        classic = new ClassicAttachment(ClassicReadiness.selected=new ClassicReadiness.Snapshot(),null);
        classic.playback = new ClassicHomePlayback();
        classic.resume();
        active=true;
    }
    static int count;
    static void check(boolean b){count++; if (!b) throw new AssertionError("check "+count);}
    void mode(Workspace.State state, boolean animate){
        workspace.mode=state;
        workspace.animated=animate;
        workspace.settled=!animate;
        drag=state==Workspace.State.SPRING_LOADED;
        onPreDraw();
    }
    void trip(Workspace.State edit, boolean animate){
        start();
        View v=classic.view();
        Session s=classic.playback.session;
        check(canDispatchClassic(v));
        mode(edit,animate);
        check(!active && s.paused==1 && !canDispatchClassic(v) && revocations>0);
        if (animate){
            check(v.visibility==VISIBLE && v.animator.started==1
                    && v.animator.duration==300 && v.animator.target==1680);
            onPreDraw();
            check(v.animator.started==1 && s.paused==1);
            v.finish();
        }
        check(v.visibility==INVISIBLE && v.y==1680);
        SystemClock.time=1500;
        mode(Workspace.State.NORMAL,animate);
        check(!active && due==2000);
        workspace.animated=false;
        workspace.settled=true;
        SystemClock.time=1999;
        onPreDraw();
        check(!canDispatchClassic(v) && s.resumed==1);
        SystemClock.time=2000;
        onPreDraw();
        check(v.visibility==VISIBLE && s.resumed==2);
        if(animate){
            check(v.animator.started==2 && v.animator.duration==300 && v.animator.target==0);
            check(!canDispatchClassic(v));
            v.finish();
        }
        onPreDraw();
        check(canDispatchClassic(v) && v.y==0 && s.resumed==2);
    }

    public static void main(String... args) {
        for(Workspace.State edit : new Workspace.State[]{Workspace.State.OVERVIEW, Workspace.State.SPRING_LOADED}) {
            for(boolean animate : new boolean[]{false,true}) new TravelHome().trip(edit,animate);
        }
        TravelHome h=new TravelHome();
        h.start();
        View v=h.classic.view();
        h.mode(Workspace.State.OVERVIEW,true);
        Runnable stale=v.animator.end;
        h.mode(Workspace.State.NORMAL,true);
        long delay=h.due;
        SystemClock.time+=300; v.finish();
        SystemClock.time+=199;
        h.mode(Workspace.State.SPRING_LOADED,true);
        SystemClock.time=delay+50;
        h.onPreDraw();
        check(!h.active && v.visibility==INVISIBLE);
        h.mode(Workspace.State.NORMAL,true);
        SystemClock.time+=500;
        h.onPreDraw(); // Still switching: timer alone cannot re-arm the old surface.
        check(!h.active);
        h.mode(Workspace.State.NORMAL,false);
        check(h.active && !h.canDispatchClassic(v));
        Runnable oldReturn=v.animator.end;
        stale.run();
        check(v.visibility==VISIBLE && !h.canDispatchClassic(v));
        h.mode(Workspace.State.OVERVIEW,true);
        oldReturn.run();
        check(!h.active && !h.canDispatchClassic(v));
        h.focus=false;
        h.onPreDraw();
        check(v.visibility==INVISIBLE && v.y==0 && v.animator.end==null);
        h.focus=true;
        h.mode(Workspace.State.NORMAL,false);
        check(h.canDispatchClassic(v) && v.y==0);
        for(int i=0;i<10;i++){
            h=new TravelHome(); h.start(); v=h.classic.view();
            h.mode(Workspace.State.OVERVIEW,true);
            Runnable obsolete=v.animator.end;
            if(i==0) h.visible=false;
            if(i==1) h.disposed=true;
            if(i==2) h.resumed=false;
            if(i==3) h.show=false;
            if(i==4) h.modal=true;
            if(i==5) h.locked=true;
            if(i==6) h.classic.playback.session.closed=true;
            if(i==7) ClassicReadiness.selected=null;
            if(i==8) h.workspace.mode=Workspace.State.NORMAL_HIDDEN;
            if(i==9) h.workspace.mode=Workspace.State.OVERVIEW_HIDDEN;
            h.onPreDraw();
            check(!h.active && v.visibility==INVISIBLE && v.y==0);
            obsolete.run();
            check(v.y==0 && !h.active && h.classic.playback.session.resumed==1);
        }
        h=new TravelHome(); h.start(); v=h.classic.view();
        h.classic.playback.original=false;
        h.mode(Workspace.State.OVERVIEW,true);
        check(v.visibility==INVISIBLE && v.animator.started==0);
        h=new TravelHome(); h.start(); v=h.classic.view();
        h.workspace.settled=false;
        h.onPreDraw();
        h.mode(Workspace.State.NORMAL,false);
        check(v.animator.started==0 && h.canDispatchClassic(v));
        // A replacement on the same launcher cannot inherit a hidden or displaced view.
        h.mode(Workspace.State.OVERVIEW,true);
        Runnable retired=v.animator.end;
        h.classic.release();
        h.workspace.mode=Workspace.State.NORMAL;
        h.workspace.settled=true; h.workspace.animated=false; h.drag=false;
        h.start();
        retired.run();
        check(v.y==0 && v.animator.end==null && h.canDispatchClassic(h.classic.view()));
        h.mode(Workspace.State.SPRING_LOADED,true);
        h.classic.view().finish();
        h.mode(Workspace.State.NORMAL,true);
        SystemClock.time+=550;
        h.mode(Workspace.State.NORMAL,false);
        v=h.classic.view();
        Runnable crossing=v.animator.end;
        h.candidate=h.new ClassicAttachment(null,new ClassicReadiness.Trial());
        h.candidate.playback=new ClassicHomePlayback();
        h.onPreDraw();
        crossing.run();
        check(!h.active && !h.classic.resumed && h.candidate.resumed && !h.canDispatchClassic(v));
        check(v.y==0 && v.animator.end==null);
        h.candidate=null;
        h.onPreDraw();
        check(h.canDispatchClassic(v));
        System.out.println("Home edit and return: "+count+" checks passed");
    }
}
"""
names = ["private final class ClassicAttachment", "private void stop()", "public boolean onPreDraw()",
         "private boolean canPresent()", "boolean canDispatchClassic("]
names.append("private boolean travel(")
code = HOST.replace("// PRODUCTION", "\n".join(map(block, names)))
with tempfile.TemporaryDirectory() as temp:
    path = Path(temp) / "TravelHome.java"
    path.write_text(code)
    subprocess.run(["java", str(path)], check=True)
