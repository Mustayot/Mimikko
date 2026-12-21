"""Exercise actual M122 voice rows and confirmation against Android dialog-signature peers."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/org/mimikko/launcher/companion"

PEERS = {
    "android/content/Context": "package android.content; public class Context {}",
    "android/content/DialogInterface": """package android.content;
        public interface DialogInterface {
            void dismiss();
            interface OnClickListener { void onClick(DialogInterface dialog, int selection); }
        }""",
    "android/R": """package android;
        public final class R { public static final class string { public static final int ok=1, cancel=2; } }""",
    "android/view/View": """package android.view;
        public class View {
            public static final int ACCESSIBILITY_LIVE_REGION_NONE=0, ACCESSIBILITY_LIVE_REGION_POLITE=1;
            public boolean attached=true, focus=true, shown=true, enabled=true;
            public int liveRegion;
            public interface OnClickListener { void onClick(View view); }
            public OnClickListener click;
            public boolean isAttachedToWindow(){return attached;}
            public boolean hasWindowFocus(){return focus;}
            public boolean isShown(){return shown;}
            public void setEnabled(boolean enabled){this.enabled=enabled;}
            public void setAccessibilityLiveRegion(int region){liveRegion=region;}
            public void setOnClickListener(OnClickListener callback){click=callback;}
            public void performClick(){if(click!=null)click.onClick(this);}
        }""",
    "android/widget/Button": """package android.widget;
        public class Button extends android.view.View {
            public CharSequence label="OK";
            public CharSequence getText(){return label;}
            public void setText(int resource){label=""+resource;}
            public void setText(CharSequence text){label=text;}
        }""",
    "android/widget/ListView": """package android.widget;
        public class ListView extends android.view.View {
            public int checked;
            public void setItemChecked(int index, boolean value){ checked=value? index : -1; }
        }""",
    "android/app/AlertDialog": """package android.app;
        import android.content.*;
        import android.widget.*;
        public class AlertDialog implements DialogInterface {
            public static final int BUTTON_POSITIVE=-1, BUTTON_NEGATIVE=-2;
            public final ListView list=new ListView();
            public final Button positive=new Button(), negative=new Button();
            public int title, dismissals;
            public CharSequence[] labels;
            public DialogInterface.OnClickListener choose, confirm, cancel;
            boolean showing;
            public void show(){
                showing=true;
                positive.setOnClickListener(v -> { if(confirm!=null)confirm.onClick(this,BUTTON_POSITIVE); dismiss(); });
                negative.setOnClickListener(v -> { if(cancel!=null)cancel.onClick(this,BUTTON_NEGATIVE); dismiss(); });
            }
            public boolean isShowing(){return showing;}
            public void dismiss(){ if(showing){showing=false;dismissals++;} }
            public ListView getListView(){return list;}
            public Button getButton(int which){return which==BUTTON_POSITIVE?positive:negative;}
            public void click(int index){
                list.setItemChecked(index,true); // Android updates the check before the listener.
                choose.onClick(this,index);
            }
            public static class Builder {
                final AlertDialog d=new AlertDialog();
                public Builder(Context context) {}
                public Builder setTitle(int title){d.title=title;return this;}
                public Builder setSingleChoiceItems(CharSequence[] labels,int selected,DialogInterface.OnClickListener change){
                    d.labels=labels;d.list.checked=selected;d.choose=change;return this;
                }
                public Builder setPositiveButton(int res,DialogInterface.OnClickListener listener){d.confirm=listener;return this;}
                public Builder setNegativeButton(int res,DialogInterface.OnClickListener listener){d.cancel=listener;return this;}
                public AlertDialog create(){return d;}
            }
        }""",
    "com/android/launcher3/R": """package com.android.launcher3;
        public class R { public static class string {
            public static final int classic_voice_language=8, classic_voice_level=9, classic_voice_salutation=10, classic_role_preparing=11;
        } }""",
}

PROBE = """package org.mimikko.launcher.companion;
import android.app.AlertDialog;
import android.content.*;
import com.android.launcher3.R;
import java.util.*;
import org.mimikko.launcher.companion.ClassicWardrobeEntry.Row;

class ClassicReadiness {
    static class Snapshot {
        final ClassicWardrobe.Binding binding;
        Snapshot(ClassicWardrobe.Binding binding){this.binding=binding;}
        ClassicWardrobe.Binding wardrobe(){return binding;}
    }
}
class ClassicWardrobe {
    static class Voice {
        final Object profile = new Object();
        final Row row;
        Voice(Row row){this.row=row;}
        String label(Row requested){if(requested!=row)throw new AssertionError("wrong axis");return "same label";}
    }
    static class Role {}
    static class Choice {}
    static class Binding {
        final Voice current, next;
        boolean alternatives=true;
        Binding(Row row){current=new Voice(row);next=new Voice(row);}
        List<Voice> voices(Row row){
            if(row!=current.row)throw new AssertionError("wrong axis");
            return alternatives?Arrays.asList(next,current):Collections.singletonList(current);
        }
        Object voiceProfile(){return current.profile;}
        boolean canUseVoice(Voice voice){return voice==next;}
    }
}
public class ClassicVoiceChooserProbe {
    static int controls;
    static void check(boolean ok,String why){if(!ok)throw new AssertionError(why);controls++;}
    static class Home {
        static class Attachment { ClassicReadiness.Snapshot snapshot; }
        static class Workspace {int page=3;int getCurrentPage(){return page;}}
        final Attachment classic=new Attachment();
        final Workspace workspace=new Workspace();
        int wardrobeOriginPage=3;
        Object wardrobeOrigin=new Object();
        boolean owns=true, admit=false;
        AlertDialog shown;
        ClassicWardrobe.Voice selected;
        int requests;
        Context getContext(){return new Context();}
        boolean ownsWardrobeDialog(DialogInterface dialog){return owns&&dialog==shown&&shown.isShowing();}
        boolean hasClassicWardrobe(){return classic.snapshot!=null;}
        void showWardrobeDialog(AlertDialog dialog){shown=dialog;dialog.show();}
        boolean startSelection(ClassicReadiness.Snapshot base, ClassicWardrobe.Choice look, ClassicWardrobe.Role role,
                ClassicWardrobe.Voice voice){
            check(base==classic.snapshot && look==null && role==null,"voice route wrote another selection");
            requests++;selected=voice;return admit;
        }
        // HOME
    }

    static void run(Row row,int title){
        Home home=new Home();
        ClassicWardrobe.Binding bind=new ClassicWardrobe.Binding(row);
        ClassicReadiness.Snapshot old=new ClassicReadiness.Snapshot(bind);
        home.classic.snapshot=old;
        check(home.openVoices(old,bind,row),"eligible voice row did not open");
        AlertDialog dialog=home.shown;
        check(dialog.title==title && dialog.list.checked==1 && dialog.labels[0].equals(dialog.labels[1]),
                "wrong row or committed check");
        dialog.list.focus=false;
        dialog.click(0);
        check(dialog.list.checked==1 && home.requests==0,"covered list staged a new voice");
        dialog.list.focus=true;
        dialog.click(0);
        check(dialog.list.checked==0 && home.requests==0,"checking applied before OK");
        dialog.positive.focus=false;
        home.admit=true;
        dialog.positive.performClick();
        check(dialog.isShowing() && home.requests==0,"covered OK staged or dismissed");
        dialog.positive.focus=true;dialog.positive.attached=false;
        dialog.positive.performClick();
        check(dialog.isShowing() && home.requests==0,"detached OK staged or dismissed");
        dialog.positive.attached=true;
        home.workspace.page=4;
        dialog.positive.performClick();
        check(home.requests==0 && dialog.isShowing(),"stale origin page changed a voice");
        home.workspace.page=3;home.classic.snapshot=new ClassicReadiness.Snapshot(bind);
        dialog.positive.performClick();
        check(home.requests==0 && dialog.isShowing(),"obsolete profile changed a voice");
        home.classic.snapshot=old;
        home.admit=false;
        dialog.positive.performClick();
        check(home.requests==1 && dialog.isShowing() && dialog.list.checked==0,"refused trial closed or lost draft");
        home.admit=true;
        dialog.positive.performClick();
        dialog.positive.performClick();
        check(home.selected==bind.next && home.requests==2 && dialog.dismissals==1,"changed voice not offered exactly once");

        check(home.openVoices(old,bind,row),"could not reopen voice choices");
        AlertDialog back=home.shown;
        check(back.list.checked==1,"reopened reused uncommitted selection");
        back.click(0);
        back.negative.focus=false;
        back.negative.performClick();
        check(back.isShowing() && home.requests==2,"covered Cancel took the chooser");
        back.negative.focus=true;back.negative.performClick();
        check(!back.isShowing()&&home.requests==2,"Cancel applied checked preview");
        check(home.openVoices(old,bind,row),"cancel prevented returning");
        home.shown.positive.performClick();
        check(!home.shown.isShowing() && home.requests==2,"unchanged OK staged");
        bind.alternatives=false;
        check(!home.openVoices(old,bind,row),"single-profile choice created a modal");
    }

    static void preparing(){
        ClassicWardrobe.Binding binding=new ClassicWardrobe.Binding(Row.LANGUAGE);
        AlertDialog[] exact={null};
        List<ClassicVoiceChooser.Preparation> attempts=new ArrayList<>();
        check(ClassicVoiceChooser.openPreparing(new Context(),binding,Row.LANGUAGE,
                dialog->{exact[0]=dialog;dialog.show();}, dialog->dialog==exact[0], (pending,voice)->{
                    check(voice==binding.next,"pending chooser changed exact package");
                    attempts.add(pending);return true;
                }),"no native pending chooser");
        AlertDialog dialog=exact[0];
        dialog.click(0);
        dialog.positive.performClick();
        check(dialog.isShowing() && attempts.size()==1 && !dialog.positive.enabled && !dialog.list.enabled
                && dialog.negative.enabled && "11".contentEquals(dialog.positive.label)
                && dialog.positive.liveRegion==1 && attempts.get(0).canLeaveForApply(),
                "preparation hid the native chooser or failed to expose cancelable status");
        dialog.click(1);
        dialog.positive.performClick();
        check(dialog.list.checked==0 && attempts.size()==1,"late native click displaced the pending row");
        dialog.positive.shown=false;
        check(!attempts.get(0).canLeaveForApply(),"hidden exact positive control allowed handoff");
        dialog.positive.shown=true;
        dialog.positive.focus=false;
        check(!attempts.get(0).canLeaveForApply(),"covered exact positive control allowed handoff");
        attempts.get(0).retry();
        check(dialog.isShowing() && dialog.list.checked==0 && dialog.list.enabled && dialog.positive.enabled
                && dialog.positive.liveRegion==0 && "OK".contentEquals(dialog.positive.label),
                "retry did not restore the exact selected row and normal positive button");
        dialog.positive.focus=true;
        dialog.positive.performClick();
        check(attempts.size()==2 && !attempts.get(0).canLeaveForApply() && attempts.get(1).canLeaveForApply(),
                "retired native preparation displaced the retry");
        attempts.get(0).retry();
        check(!dialog.list.enabled,"retired callback enabled an unrelated retry");
        dialog.negative.performClick();
        check(dialog.dismissals==1 && !attempts.get(1).canLeaveForApply(),"Cancel left the exact control active");

        check(ClassicVoiceChooser.openPreparing(new Context(),binding,Row.LANGUAGE,
                next->{exact[0]=next;next.show();}, shown->shown==exact[0],
                (pending,voice)->false),"no synchronous refusal control");
        AlertDialog refused=exact[0];
        refused.click(0);
        refused.positive.performClick();
        check(refused.isShowing() && refused.list.enabled && refused.positive.enabled
                && refused.list.checked==0,"inline local refusal discarded the draft");
    }

    public static void main(String[] args){
        run(Row.LANGUAGE,8);run(Row.LEVEL,9);run(Row.SALUTATION,10);preparing();
        System.out.println("M122 native voice chooser: "+controls+" controls");
    }
}
"""


class ClassicVoiceChooserTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_home_voice_confirmation_and_owner(self):
        home = (SRC / "HomeCompanion.java").read_text(encoding="utf-8")
        start = home.index("    private boolean openVoices(")
        stop = home.index("\n    }", start) + len("\n    }")
        with tempfile.TemporaryDirectory() as scratch:
            stage = Path(scratch)
            files = []
            for name, contents in dict(PEERS, ClassicVoiceChooserProbe=PROBE.replace("// HOME", home[start:stop])).items():
                out = stage / (name + ".java")
                out.parent.mkdir(parents=True, exist_ok=True)
                out.write_text(contents, encoding="utf-8")
                files.append(out)
            chooser = SRC / "ClassicVoiceChooser.java"
            actual = [SRC / "ClassicWardrobeEntry.java"] + ([chooser] if chooser.is_file() else [])
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", stage, *files, *actual],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", stage, "org.mimikko.launcher.companion.ClassicVoiceChooserProbe"],
                           check=True, timeout=15)
