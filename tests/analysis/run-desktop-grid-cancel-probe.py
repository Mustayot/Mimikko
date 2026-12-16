"""Run the unchanged production grid chooser and confirm callbacks through small view doubles."""
from pathlib import Path
import subprocess
import tempfile
root=Path(__file__).resolve().parents[2]
directory=root/"app/src/main/java/com/android/launcher3"
src=(directory/"DesktopSizingSettings.java").read_text()
start=src.index("    private void chooseGrid()")
end=src.index("    private void addSlider",start)
checks=r'''
package com.android.launcher3;
import java.util.List;
public final class GridDialogCancelProbe {
    final App app=new App();
    final Context context=new Context();
    final Layout layout=new Layout();
    void updateGridRow(){}
    __METHODS__
    public static void main(String[] args) {
        GridDialogCancelProbe screen=new GridDialogCancelProbe();
        screen.chooseGrid();
        AlertDialog shown=AlertDialog.shown;
        shown.cancel();
        require(screen.app.change.count==0,"canceling chooser invoked apply");
        screen.chooseGrid(); AlertDialog.shown.choose(0);
        require(AlertDialog.shown.positive!=null,"different size did not ask for confirmation");
        AlertDialog.shown.cancel();
        require(screen.app.change.count==0 && screen.layout.enabled,"Cancel wrote profile or locked row");
        screen.chooseGrid(); AlertDialog.shown.choose(0); AlertDialog.shown.confirm();
        require(screen.app.change.count==1,"explicit confirmation did not invoke apply");
        System.out.println("chooser Cancel; confirmation Cancel; explicit confirmation PASS");
    }
    static void require(boolean b,String m){if(!b)throw new AssertionError(m);}
    static final class App {
        final Change change=new Change();
        Change desktopGridChange(){return change;}
        InvariantDeviceProfile getInvariantDeviceProfile(){return new InvariantDeviceProfile();}
    }
    static final class InvariantDeviceProfile { final int numRows=5,numColumns=4; }
    static final class Change {
        int count;
        boolean canChoose(){return true;}
        List<ClassicGridProfile> options(){return java.util.Arrays.asList(
                ClassicGridProfile.R4C4,ClassicGridProfile.R5C4);}
        void apply(ClassicGridProfile p,java.util.function.Consumer<DesktopGridStore.Result> cb) {
            if(p!=ClassicGridProfile.R4C4) throw new AssertionError("wrong profile");
            count++; cb.accept(DesktopGridStore.Result.APPLIED);
        }
    }
    static final class DesktopGridStore { enum Result { APPLIED, BLOCKED, STALE } }
    static final class android { static final class R { static final class string {static final int cancel=1,ok=2;} } }
    static final class R {
        static final class string {
            static final int desktop_grid_dimensions=1,desktop_grid_title=2,desktop_sizing_grid=3,
                    desktop_grid_confirmation=4,desktop_grid_unchanged=5;
        }
    }
    static final class Context {
        boolean isFinishing(){return false;} boolean isDestroyed(){return false;}
        String getString(int id, Object...args){return "fixture";}
    }
    static final class Layout { boolean enabled=true; void setEnabled(boolean v){enabled=v;} }
    static final class Toast {
        static final int LENGTH_LONG=1;
        static Toast makeText(Context c,int i,int v){throw new AssertionError("unexpected warning");}
        void show(){}
    }
    static final class AlertDialog {
        static AlertDialog shown;
        interface Listener {void onClick(AlertDialog view,int which);}
        Listener choice,positive,negative;
        void dismiss(){}
        void choose(int index){choice.onClick(this,index);}
        void confirm(){positive.onClick(this,1);}
        void cancel(){if(negative!=null)negative.onClick(this,0);}
        static final class Builder {
            final AlertDialog dialog=new AlertDialog();
            Builder(Context c){}
            Builder setTitle(int id){return this;}
            Builder setTitle(String s){return this;}
            Builder setMessage(int id){return this;}
            Builder setSingleChoiceItems(CharSequence[] s,int checked,Listener l){dialog.choice=l;return this;}
            Builder setNegativeButton(int id,Listener l){dialog.negative=l;return this;}
            Builder setPositiveButton(int id,Listener l){dialog.positive=l;return this;}
            void show(){shown=dialog;}
        }
    }
}
'''
with tempfile.TemporaryDirectory(prefix="desktop-grid-cancel-") as name:
    path=Path(name)
    (path/"GridDialogCancelProbe.java").write_text(checks.replace("__METHODS__",src[start:end]))
    subprocess.run(["java","-m","jdk.compiler/com.sun.tools.javac.Main","-source","8","-target","8",
                    "-Xlint:-options","-d",str(path),str(path/"GridDialogCancelProbe.java"),
                    str(directory/"ClassicGridProfile.java")],check=True)
    subprocess.run(["java","-cp",str(path),"com.android.launcher3.GridDialogCancelProbe"],check=True)
