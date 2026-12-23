#!/usr/bin/env python3
"""Drive the ordinary P9 XML root's production dispatch callback with host Android doubles."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
LAYOUT = ROOT / "app/src/main/res/layout/home_services.xml"
owner = ET.parse(LAYOUT).getroot()
assert owner.tag == "org.mimikko.launcher.assistant.ServiceScroll"
key = "{http://schemas.android.com/apk/res/android}"
assert owner.get(key+"overScrollMode") == "never"
assert any(v.get(key+"id") == "@+id/service_grid" for v in owner.iter())
stubs = {
"android/content/Context": "public class Context {}",
"android/util/AttributeSet": "public interface AttributeSet {}",
"android/view/animation/DecelerateInterpolator": "public class DecelerateInterpolator { public final float factor; public DecelerateInterpolator(float f){factor=f;} }",

"android/view/ViewConfiguration": """public class ViewConfiguration {public static ViewConfiguration get(android.content.Context c)
 {return new ViewConfiguration();} public int getScaledTouchSlop(){return 4;} }""",
"android/view/MotionEvent": """public class MotionEvent {
 public static final int ACTION_DOWN=0,ACTION_UP=1,ACTION_MOVE=2,ACTION_CANCEL=3,ACTION_POINTER_DOWN=5;
 int a;float x,y; public MotionEvent(int a,float x,float y){this.a=a;this.x=x;this.y=y;}
 public static MotionEvent obtain(MotionEvent e){return new MotionEvent(e.a,e.x,e.y);}
 public void setAction(int a){this.a=a;}public void recycle(){}public int getActionMasked(){return a;}
 public float getX(){return x;} public float getY(){return y;}
}""",
"android/view/ViewParent": "public interface ViewParent {void requestDisallowInterceptTouchEvent(boolean b);}",
"android/view/ViewPropertyAnimator": """public class ViewPropertyAnimator {
 public int starts,cancels; public float target,factor;public long duration;
 public ViewPropertyAnimator setInterpolator(android.view.animation.DecelerateInterpolator i){factor=i.factor;return this;} public ViewPropertyAnimator translationY(float y){target=y;return this;}
 public ViewPropertyAnimator setDuration(long d){duration=d;return this;}public void start(){starts++;}public void cancel(){cancels++;}
}""",
"android/view/View": """public class View {
 float translation; final ViewPropertyAnimator animator=new ViewPropertyAnimator();
 public ViewPropertyAnimator animate(){return animator;} public void setTranslationY(float f){translation=f;}
 public float getTranslationY(){return translation;} }""",
"android/widget/ScrollView": """import android.view.*;public class ScrollView extends View {
 public final View child=new View();public boolean up,down,blocked;
 public int nDown,nUp,nMove,nCancel;
 public int lastRowClick=-1,clickCount,touchRow=-1;
 public int rowAt(float y){float local=y-child.getTranslationY();return local>=0 && local<96 ? (int)local/48 : -1;}
 public void finishAnimation(){child.setTranslationY(child.animate().target);}
 public ScrollView(android.content.Context c,android.util.AttributeSet a){}
 public View getChildAt(int i){return i==0?child:null;}
 public ViewParent getParent(){return b->blocked=b;}
 public int getHeight(){return 200;}
 public boolean canScrollVertically(int dir){return dir<0?up:down;}
 public boolean dispatchTouchEvent(MotionEvent e){switch(e.getActionMasked()){
 case 0:nDown++;touchRow=rowAt(e.getY());break;
 case 1:nUp++;if(touchRow>=0 && rowAt(e.getY())==touchRow){lastRowClick=touchRow;clickCount++;}touchRow=-1;break;
 case 2:nMove++;break;case 3:nCancel++;touchRow=-1;break;}return true;}
 public void onWindowFocusChanged(boolean b){} protected void onDetachedFromWindow(){}
}""",
}
with TemporaryDirectory(prefix="service-pull-") as d:
    out=Path(d)
    sources=[]
    for name,body in stubs.items():
        path=out/(name+".java"); path.parent.mkdir(parents=True,exist_ok=True)
        path.write_text("package "+name.rsplit("/",1)[0].replace("/",".")+";"+body)
        sources.append(str(path))
    probe=out/"ServiceEdgePullProbe.java"
    probe.write_text(Path(__file__).with_name("ServiceEdgePullProbe.java.in").read_text())
    src=ROOT/"app/src/main/java"/(owner.tag.replace(".","/")+".java")
    subprocess.run(["java","-m","jdk.compiler/com.sun.tools.javac.Main","-d",d,*sources,str(src),str(probe)],check=True)
    subprocess.run(["java","-cp",d,"org.mimikko.launcher.assistant.ServiceEdgePullProbe"],check=True)
