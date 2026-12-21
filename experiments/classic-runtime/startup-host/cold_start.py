#!/usr/bin/env python3
"""Execute exact cold-attachment Home methods against narrow owner/render callback doubles."""
import argparse
import re
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parents[3]
DEFAULT = HERE / "app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java"
cli = argparse.ArgumentParser(description=__doc__)
cli.add_argument("source", type=Path, default=DEFAULT, nargs="?")
cli.add_argument("--baseline", action="store_true", help="expect the former cold-first-frame failure")
args = cli.parse_args()
SOURCE, BEFORE = args.source.read_text(), args.baseline

def method(name, arg=None):
    match = re.search(rf"(?m)^    (?:(?:public|private) )?(?:void|boolean) {name}\(({arg or '[^)]*'})\) \{{", SOURCE)
    assert match, name
    end = SOURCE.index("\n", match.end())
    if not SOURCE[match.end():end].endswith("}"):
        end = SOURCE.index("\n    }", match.end()) + 6
    return SOURCE[match.start():end]

names = ["prepareClassic", "owns", "presented", "failAttachment"]
methods = [method(name, "AlertDialog explicitOwner" if name == "prepareClassic" else None) for name in names]
if not BEFORE:
    methods += [method(name) for name in ("resumeStartup", "suspendStartup", "cancelStartup", "presentStartup", "stopFixture", "onPreDraw")]
java = """
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.ArrayList;

final class ColdStartHomeProbe {
    private static final class AlertDialog {}
    private static final class View {
        int importance;
        void setImportantForAccessibility(int value) { importance=value; }
    }
    static final int IMPORTANT_FOR_ACCESSIBILITY_AUTO=1;
    static final int IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS=4;
    static final class SystemClock { static long now; static long elapsedRealtime(){return now;} }
    final Object context = new Object();
    static final class ClassicReadiness {
        interface Request { void cancel(); }
        static final class Snapshot {
            boolean ready = true;
            String reason = "ready";
            final Object prepared = new Object();
            Object active = "first";
            String voice = "standard";
            boolean isPreparedOriginal(){return ready;}
            Snapshot wardrobe(){return this;}
            String voiceProfile(){return voice;}
        }
        static final class Trial { Snapshot base; }
        static boolean configured = true;
        static Snapshot current = new Snapshot();
        static Consumer<Snapshot> work;
        static boolean hasOriginalSource(){return configured;}
        static Snapshot current(){return current;}
        static Request prepare(Object c, Consumer<Snapshot> callback){work=callback;return ()->{};}
        static Snapshot replacement;
        static Snapshot commit(Trial t, BooleanSupplier present){
            if (replacement==null) throw new AssertionError("startup committed wardrobe");
            return t.base==current && present.getAsBoolean() ? current=replacement : null;
        }
        static void failed(Snapshot expected){ if(expected==current){current=new Snapshot();current.ready=false;}}
    }
    static final class ClassicWardrobeStatus {
        static final long PREPARATION_TIMEOUT_MS=10_000;
        static final class Attempt {}
        Attempt start(boolean ok, Object o, boolean ready){ return ok?new Attempt():null; }
        enum Result { PREPARED, ERROR, MISSING }
        boolean finish(Attempt a, Result result){return true;}
        void markError(){test.errors++;}
    }
    static final class Session {
        boolean closed;
        boolean closed(){return closed;}
    }
    static final class Playback {
        int holds, accepts, outfits;
        void outfitApplied(ClassicReadiness.Snapshot before, ClassicReadiness.Snapshot after,
                BooleanSupplier window){
            check(accepts==1 && before!=after && after==ClassicReadiness.current && window.getAsBoolean(),
                    "outfit notification preceded acceptance or used stale snapshots");
            outfits++;
        }
        final Session session=new Session();
        void holdPresentation(){ holds++; }
        void refreshPresentation(){}
        void acceptPresentation(BooleanSupplier live){
            check(live.getAsBoolean(), "accepted dead window");
            accepts++;
        }
    }
    static final class ClassicAttachment {
        ClassicReadiness.Snapshot snapshot;
        ClassicReadiness.Trial trial;
        final Playback playback=new Playback();
        final View view=new View();
        boolean resumed;
        int releases, pauses, generation;
        Runnable startupTimeout;
        long startupBy;
        View view(){return view;}
        void resetTravel(){}
        void pause(boolean hide){resumed=false;pauses++;}
        void resume(){resumed=true;generation++;}
        BooleanSupplier renderLease() {
            int captured=generation;
            return () -> resumed && captured==generation && !playback.session.closed;
        }
        void release(){releases++;playback.session.closed=true;}
    }
    final class Figure {
        boolean visible = true, playing=true;
        Runnable onStop;
        void setActive(boolean value){
            playing=value;
            if (!value && onStop != null) {
                Runnable run=onStop;
                onStop=null;
                run.run();
            }
        }
        void setVisibility(int value){visible=value!=INVISIBLE;}
    }
    static final int INVISIBLE = 4, VISIBLE=0;
    final Figure figure=new Figure();
    static final class Voice { void refresh(){} }
    final Voice voiceControls=new Voice();
    final ClassicWardrobeStatus wardrobeStatus=new ClassicWardrobeStatus();
    final ArrayList<Runnable> queued=new ArrayList<>();
    ClassicAttachment classic,candidate,startup,created;
    AlertDialog wardrobeStatusDialog;
    ClassicWardrobeStatus.Attempt manualPreparation;
    ClassicReadiness.Request preparation,wardrobeRequest;
    Object wardrobeOwner;
    Runnable preparationDeadline;
    boolean active=true,disposed,visible=true,eligible=true,failPosting,figureEnabled=true;
    int errors,invalidations;
    Object getContext(){return context;}
    boolean canPrepareClassic(){return eligible&&!disposed;}
    boolean canPresentCharacter(){return visible&&canPrepareClassic();}
    void updateGeometryPreview() {} // Separate non-readiness path, not under this probe.
    void updateGeometryInput() {}
    boolean travel(ClassicAttachment owner){return false;} // Not in edit mode.
    boolean canPresentFixture(){return figureEnabled&&canPresentCharacter();}
    boolean post(Runnable work){queued.add(work);return true;}
    void prepareClassic(){prepareClassic(null);}
    boolean ownsWardrobeDialog(AlertDialog ignored){return true;}
    boolean acceptsPreparation(ClassicWardrobeStatus.Attempt ignored){return true;}
    void clearPreparation(ClassicWardrobeStatus.Attempt a, boolean cancel){preparation=null;}
    void cancelPreparation(ClassicWardrobeStatus.Attempt a, boolean why){}
    void preparationTimedOut(ClassicWardrobeStatus.Attempt a){}
    void refreshWardrobeStatus(){}
    void wardrobeFailed(){}
    void cancelWardrobe(){}
    void invalidate(){invalidations++;}
    boolean canDispatchClassic(View view){return active && classic.view()==view && candidate==null;}
    Object announcement;
    void announceForAccessibility(Object message){
        announcement=message;
        if(ClassicReadiness.replacement==null) throw new AssertionError("startup announced wardrobe");
    }
    void detachClassic(){classic=null;}
    void stop(){figure.setActive(false);figure.setVisibility(INVISIBLE);active=false;}
    boolean postDelayed(Runnable r,long delay){if(failPosting)return false;queued.add(r);return true;}
    void removeCallbacks(Runnable r){queued.remove(r);}
    ClassicAttachment attachClassic(Object p, ClassicReadiness.Snapshot s, ClassicReadiness.Trial trial){
        ClassicAttachment owner=created=new ClassicAttachment();
        owner.snapshot=s;owner.trial=trial;
        View view=owner.view();
$HOLD
        return owner;
    }
    static final class R { static final class string {static final int classic_wardrobe_applied=0, classic_role_changed=1, classic_voice_changed=2;} }
    static int checks;
    static void check(boolean good,String what){checks++;if(!good)throw new AssertionError(what);}
    static ColdStartHomeProbe test;
$PRODUCTION
    void prepareNow(){
        prepareClassic(null);
        ClassicReadiness.work.accept(ClassicReadiness.current());
    }
    public static void main(String... a){
        test=new ColdStartHomeProbe();
        test.prepareNow();
        check(test.classic==null && test.figure.visible && test.figure.playing,
                "prepared-but-unrendered original retired the cold fallback");
$TESTS
    }
}
""".replace("Object getContext(){return context;}", """
    static final class Context {String getString(int id){return String.valueOf(id);}}
    Context getContext(){return new Context();}
""")
after = """
        ColdStartHomeProbe home=test;
        check(home.startup==home.created && home.startup.playback.holds==1,
                "original never reserved an owned held window");
        ClassicAttachment first=home.startup;
        home.visible=false;
        home.resumeStartup();
        check(!first.resumed && first.startupTimeout==null, "off-page startup began a render deadline");
        home.visible=true;
        home.resumeStartup();
        check(first.resumed && first.startupTimeout!=null && home.figure.visible, "window wait hid fallback");
        Runnable oldTimer=first.startupTimeout;
        long initialDeadline=first.startupBy;
        home.onPreDraw();
        home.onPreDraw();
        check(first.startupTimeout==oldTimer && first.startupBy==initialDeadline,
                "normal repeated predraw restarts the cold deadline");
        home.visible=false;
        home.suspendStartup();
        oldTimer.run();
        home.presented(first, ()->true);
        check(home.classic==null && home.startup==first && first.releases==0 && home.figure.visible,
                "paused timer/receipt changed current startup");
        home.visible=true;
        home.resumeStartup();
        home.presented(first, ()->false);
        check(home.classic==null && home.figure.visible, "dead receipt hid fallback");
        home.figure.onStop=()->home.presented(first, ()->true);
        home.presented(first, ()->true);
        home.presented(first, ()->true);
        check(home.classic==first && home.startup==null && !home.figure.visible && !home.figure.playing
                && first.playback.accepts==1 && first.releases==0 && first.view.importance==1,
                "live first frame did not hand off exactly once");
        oldTimer.run();
        check(home.classic==first && first.releases==0, "older timeout retired the live original");

        ClassicAttachment newLook=new ClassicAttachment();
        newLook.trial=new ClassicReadiness.Trial();
        newLook.trial.base=first.snapshot;
        home.candidate=newLook;
        ClassicReadiness.replacement=new ClassicReadiness.Snapshot();
        home.presented(newLook, ()->true);
        home.presented(newLook, ()->true);
        check(first.releases==1 && first.playback.outfits==0 && home.classic==newLook
                && newLook.playback.outfits==1, "replacement reaction was missed or repeated");
        ClassicAttachment failed=new ClassicAttachment();
        failed.trial=new ClassicReadiness.Trial();
        failed.trial.base=newLook.snapshot;
        home.candidate=failed;
        home.presented(failed, ()->false);
        check(failed.playback.outfits==0 && home.classic==newLook
                && newLook.playback.outfits==1, "rejected replacement issued an outfit reaction");
        check("0".equals(home.announcement), "appearance announcement changed");
        ClassicAttachment speaking=new ClassicAttachment();
        speaking.trial=new ClassicReadiness.Trial();
        speaking.trial.base=newLook.snapshot;
        home.candidate=speaking;
        ClassicReadiness.replacement=new ClassicReadiness.Snapshot();
        ClassicReadiness.replacement.voice="other";
        home.presented(speaking, ()->true);
        check("2".equals(home.announcement) && home.classic==speaking, "voice change announced appearance");
        ClassicAttachment assistant=new ClassicAttachment();
        assistant.trial=new ClassicReadiness.Trial();
        assistant.trial.base=speaking.snapshot;
        home.candidate=assistant;
        ClassicReadiness.replacement=new ClassicReadiness.Snapshot();
        ClassicReadiness.replacement.active="second";
        home.presented(assistant, ()->true);
        check("1".equals(home.announcement) && home.classic==assistant, "role change announced voice");
        ClassicReadiness.replacement=null;

        ColdStartHomeProbe modal=new ColdStartHomeProbe();
        test=modal;
        modal.prepareNow();
        modal.onPreDraw();
        ClassicAttachment sealed=modal.startup;
        BooleanSupplier oldLease=sealed.renderLease();
        Runnable modalTimer=sealed.startupTimeout;
        long modalDeadline=sealed.startupBy;
        modal.visible=false; // A same-window modal owns this instant; no preDraw saw the modal.
        modal.presented(new ClassicAttachment(), ()->true);
        modal.presented(sealed, ()->false);
        check(sealed.resumed && sealed.startupTimeout==modalTimer,
                "a foreign or dead receipt parked a valid current startup");
        modal.presented(sealed, oldLease);
        check(modal.startup==sealed && !sealed.resumed && sealed.startupTimeout==null
                && !oldLease.getAsBoolean() && modal.figure.visible && modal.figure.playing && modal.errors==0,
                "the sealed receipt under the transient modal did not park its generation");
        modal.visible=true; // Modal clears before any frame/visibility observer can pause the owner.
        SystemClock.now++;
        modal.onPreDraw();
        Runnable freshTimer=sealed.startupTimeout;
        BooleanSupplier freshLease=sealed.renderLease();
        check(sealed.resumed && sealed.generation==2 && freshTimer!=null && freshTimer!=modalTimer
                && sealed.startupBy>modalDeadline && modal.classic==null && modal.figure.visible,
                "eligible preDraw did not start a fresh bounded generation after transient modal");
        modalTimer.run();
        modal.visible=false;
        modal.presented(sealed, oldLease);
        check(sealed.resumed && sealed.startupTimeout==freshTimer && modal.errors==0
                && modal.classic==null && modal.figure.visible,
                "old timer or old receipt changed the fresh owner");
        modal.visible=true;
        modal.presented(sealed, freshLease);
        modal.presented(sealed, freshLease);
        check(modal.classic==sealed && modal.startup==null && sealed.playback.accepts==1
                && !modal.figure.visible && modal.errors==0,
                "fresh live generation did not take over the visible fallback exactly once");

        test=new ColdStartHomeProbe();
        test.prepareNow();
        test.resumeStartup();
        ClassicAttachment stalled=test.startup;
        SystemClock.now=stalled.startupBy;
        test.presented(stalled, ()->true);
        check(test.classic==null && test.startup==null && stalled.releases==1 && test.figure.visible
                && test.errors==1 && !ClassicReadiness.current.ready, "late receipt did not fail closed");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test=new ColdStartHomeProbe();
        test.prepareNow();
        test.resumeStartup();
        ClassicAttachment blank=test.startup;
        test.failAttachment(blank);
        check(test.classic==null && test.startup==null && blank.releases==1 && test.figure.visible
                && test.errors==1, "blank/error retired fallback or leaked attachment");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test=new ColdStartHomeProbe();
        test.prepareNow();
        test.resumeStartup();
        ClassicAttachment dismissed=test.startup;
        test.cancelStartup();
        test.prepareNow();
        test.resumeStartup();
        ClassicAttachment replacement=test.startup;
        test.presented(dismissed, ()->true);
        test.failAttachment(dismissed);
        check(dismissed.releases==1 && test.errors==0 && test.classic==null && test.figure.visible
                && test.startup==replacement && replacement.releases==0,
                "cancel leaked or stale error mutated a new owner");
        test.presented(replacement, ()->true);
        check(test.classic==replacement && replacement.playback.accepts==1,
                "new owner could not finish after stale callbacks");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test=new ColdStartHomeProbe();
        test.prepareNow();
        test.resumeStartup();
        ClassicAttachment prior=test.startup;
        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test.presented(prior, ()->true);
        check(test.startup==null && prior.releases==1 && test.errors==0 && ClassicReadiness.current.ready
                && test.figure.visible, "stale snapshot retired a newer valid catalog or fallback");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test=new ColdStartHomeProbe();
        test.prepareNow();
        test.failPosting=true;
        test.resumeStartup();
        check(test.classic==null && test.startup==null && test.errors==1 && test.figure.visible,
                "timer registration failure did not release startup");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test=new ColdStartHomeProbe();
        test.figureEnabled=false;
        test.prepareNow();
        ClassicAttachment noFigure=test.startup;
        test.onPreDraw();
        check(noFigure.resumed && noFigure.startupTimeout!=null && !test.figure.visible,
                "absent/disabled fallback accidentally suspended valid original startup");
        test.presented(noFigure, ()->true);
        check(test.classic==noFigure && noFigure.playback.accepts==1,
                "no-fallback case never accepted valid first frame");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test=new ColdStartHomeProbe();
        test.prepareNow();
        test.resumeStartup();
        ClassicAttachment background=test.startup;
        test.visible=false; // Visibility has changed; lifecycle callback has not yet run.
        background.startupTimeout.run();
        check(test.startup==background && !background.resumed && background.startupTimeout==null
                && test.errors==0, "hidden owner timed out before getting a visible opportunity");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        test=new ColdStartHomeProbe();
        test.prepareNow();
        test.resumeStartup();
        ClassicAttachment unreturned=test.startup;
        SystemClock.now=unreturned.startupBy;
        unreturned.startupTimeout.run();
        check(test.startup==null && test.classic==null && test.figure.visible
                && unreturned.releases==1 && test.errors==1, "foreground stall did not fail closed");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        ClassicReadiness.current.ready=false;
        ClassicReadiness.current.reason="missing";
        test=new ColdStartHomeProbe();
        test.prepareNow();
        check(test.created==null && test.startup==null && test.classic==null && test.figure.visible,
                "configured provider with a missing pack activated a view");

        ClassicReadiness.current=new ClassicReadiness.Snapshot();
        ClassicReadiness.configured=false;
        test=new ColdStartHomeProbe();
        test.prepareClassic(null);
        check(test.created==null && test.startup==null && test.figure.visible,
                "default no-provider path activated a view");
        System.out.println("Cold Home controls: " + checks + " assertions passed");
"""
with tempfile.TemporaryDirectory() as root:
    source=Path(root)/"ColdStartHomeProbe.java"
    source_attach = SOURCE[SOURCE.index("    private ClassicAttachment attachClassic("):]
    hold = re.search(r"(?ms)^            (?:if \(trial != null\) \{.*?^            \}|owner\.playback\.holdPresentation\(\);\n            view\.setImportantForAccessibility\(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS\);)", source_attach)
    assert hold, "exact cold/wardrobe hold logic missing"
    source.write_text(java.replace("$PRODUCTION", "\n\n".join(methods)).replace("$HOLD", hold.group())
        .replace("$TESTS", "" if BEFORE else after))
    p=subprocess.run(["java",str(source)],text=True,capture_output=True)
    sys.stdout.write(p.stdout)
    sys.stderr.write(p.stderr)
    if BEFORE:
        assert p.returncode!=0 and "prepared-but-unrendered original retired the cold fallback" in p.stderr
    else:
        assert p.returncode==0
