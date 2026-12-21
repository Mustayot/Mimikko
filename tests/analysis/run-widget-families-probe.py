"""Run the real pinned Widgets adapter, row, comparator and diff with host View doubles.

Pass the root of the already-patched Launcher3 checkout. --baseline compiles
the same files from its unmodified Git HEAD for the discriminating control.
"""
from pathlib import Path
import argparse
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"
APP = ROOT / "app/src/main/java"
PACKAGE = "com/android/launcher3"
W = PACKAGE + "/widget/"
M = PACKAGE + "/model/"

JAVA = {
    "android/content/Context.java": """
        package android.content; public class Context {
            public String getPackageName() {return "local";}
            public android.content.res.Resources getResources() {return new android.content.res.Resources();}
            public CharSequence getText(int id) {return "Mimikko Weather";}
        }""",
    "android/content/res/Resources.java": """
        package android.content.res; public class Resources {
            public int getDimensionPixelSize(int id) {return 16;}
        }""",
    "android/content/ComponentName.java": """
        package android.content; public final class ComponentName {
            final String pkg, name;
            public ComponentName(Context c, Class<?> t){this(c.getPackageName(),t.getName());}
            public ComponentName(String p,String n){pkg=p;name=n;}
            public boolean equals(Object o){return o instanceof ComponentName
                && pkg.equals(((ComponentName)o).pkg) && name.equals(((ComponentName)o).name);}
            public int hashCode(){return 31*pkg.hashCode()+name.hashCode();}
        }""",
    "android/os/UserHandle.java": "package android.os; public final class UserHandle {}",
    "android/os/Process.java": """
        package android.os; public final class Process {
            private static final UserHandle SELF=new UserHandle();
            public static UserHandle myUserHandle(){return SELF;}
        }""",
    "android/util/Log.java": """
        package android.util; public class Log {
            public static int d(String t,String m) {return 0;}
            public static int v(String t,String m) {return 0;}
        }""",
    "android/view/View.java": """
        package android.view; public class View {
            public static final int VISIBLE=0,GONE=8;
            public interface OnClickListener {void onClick(View v);}
            public interface OnLongClickListener {boolean onLongClick(View v);}
            protected Object tag;
            public OnClickListener click;
            public OnLongClickListener hold;
            public int visibility;
            final java.util.Map<Integer,View> ids=new java.util.HashMap<>();
            public Object getTag(){return tag;}
            public void setTag(Object t){tag=t;}
            public void setVisibility(int state){visibility=state;}
            public void setOnClickListener(OnClickListener v){click=v;}
            public void setOnLongClickListener(OnLongClickListener v){hold=v;}
            public void setPaddingRelative(int a,int b,int c,int d){}
            public void put(int id,View v){ids.put(id,v);}
            @SuppressWarnings("unchecked") public <T extends View>T findViewById(int id){
                return (T) ids.get(id);
            }
        }""",
    "android/view/ViewGroup.java": """
        package android.view; public class ViewGroup extends View {
            final java.util.ArrayList<View> children=new java.util.ArrayList<>();
            public int getChildCount(){return children.size();}
            public View getChildAt(int i){return children.get(i);}
            public void addView(View v){children.add(v);}
        }""",
    "android/view/LayoutInflater.java": """
        package android.view; import com.android.launcher3.*;
        import com.android.launcher3.widget.WidgetCell;
        public class LayoutInflater {
            public View inflate(int res,ViewGroup parent){return inflate(res,parent,true);}
            public View inflate(int res,ViewGroup parent,boolean attach) {
                View v;
                if(res==R.layout.widget_cell) v=new WidgetCell();
                else if(res==R.layout.widget_list_divider) v=new View();
                else {
                    v=new ViewGroup();
                    v.put(R.id.widgets_cell_list,new ViewGroup());
                    v.put(R.id.section,new BubbleTextView());
                }
                if(attach) parent.addView(v);
                return v;
            }
        }""",
    "android/support/v7/widget/RecyclerView.java": """
        package android.support.v7.widget; import android.view.*;
        public class RecyclerView {
            public static class ViewHolder { public ViewHolder(View v){} }
            public static abstract class Adapter<T> {
                public final java.util.List<String> events=new java.util.ArrayList<>();
                public void notifyDataSetChanged(){events.add("all");}
                public void notifyItemChanged(int p){events.add("change:"+p);}
                public void notifyItemInserted(int p){events.add("insert:"+p);}
                public void notifyItemRemoved(int p){events.add("remove:"+p);}
                public abstract int getItemCount();
                public abstract void onBindViewHolder(T h,int p);
                public abstract T onCreateViewHolder(ViewGroup parent,int type);
                public void onViewRecycled(T h){}
                public long getItemId(int p){return p;}
            }
        }""",
    PACKAGE + "/R.java": """
        package com.android.launcher3; public class R {
            public static class string {public static final int classic_widget_weather_family=1;}
            public static class layout {
                public static final int widget_cell=1,widget_list_divider=2,widgets_list_row_view=3;
            }
            public static class id {public static final int widgets_cell_list=1,section=2;}
            public static class dimen {public static final int widget_section_indent=1;}
        }""",
    PACKAGE + "/ItemInfo.java": """
        package com.android.launcher3; public class ItemInfo {
            public CharSequence title,contentDescription;
            public android.os.UserHandle user;
        }""",
    PACKAGE + "/ItemInfoWithIcon.java": """
        package com.android.launcher3; public class ItemInfoWithIcon extends ItemInfo {
            public Object iconBitmap;
            public boolean usingLowResIcon;
            protected String dumpProperties(){return "";}
        }""",
    PACKAGE + "/IconCache.java": """
        package com.android.launcher3; public class IconCache {
            public boolean isDefaultIcon(Object b, android.os.UserHandle u){return false;}
        }""",
    PACKAGE + "/WidgetPreviewLoader.java": """
        package com.android.launcher3; public class WidgetPreviewLoader {}""",
    PACKAGE + "/BubbleTextView.java": """
        package com.android.launcher3; import com.android.launcher3.model.PackageItemInfo;
        public class BubbleTextView extends android.view.View {
            public void applyFromPackageItemInfo(PackageItemInfo i){setTag(i);}
        }""",
    PACKAGE + "/compat/AlphabeticIndexCompat.java": """
        package com.android.launcher3.compat; public class AlphabeticIndexCompat {
            public String computeSectionName(CharSequence s){return s.subSequence(0,1).toString();}
        }""",
    PACKAGE + "/util/LabelComparator.java": """
        package com.android.launcher3.util; public class LabelComparator
                implements java.util.Comparator<String> {
            public int compare(String a,String b){return a.compareTo(b);}
        }""",
    PACKAGE + "/util/PackageUserKey.java": """
        package com.android.launcher3.util; import android.os.UserHandle;
        public final class PackageUserKey {public final String mPackageName;
            public final UserHandle mUser; public PackageUserKey(String p,UserHandle u){
                mPackageName=p;mUser=u;
            }
        }""",
    M + "WidgetItem.java": """
        package com.android.launcher3.model;
        import android.content.ComponentName; import android.os.UserHandle;
        public class WidgetItem {
            public static final class Info {
                public final ComponentName provider;
                Info(ComponentName p){provider=p;}
            }
            public final Info widgetInfo;
            public final UserHandle user;
            public final String label;
            public final ComponentName component;
            public final int spanX,spanY;
            public WidgetItem(ComponentName c, UserHandle u, String l,int x,int y,boolean widget){
                component=c;widgetInfo=widget?new Info(c):null;user=u;label=l;spanX=x;spanY=y;
            }
            public boolean equals(Object o){return o instanceof WidgetItem
                && component.equals(((WidgetItem)o).component) && user==((WidgetItem)o).user;}
            public int hashCode(){return component.hashCode();}
        }""",
    W + "WidgetCell.java": """
        package com.android.launcher3.widget;
        import com.android.launcher3.WidgetPreviewLoader;
        import com.android.launcher3.model.WidgetItem;
        public class WidgetCell extends android.view.View {
            int cancelled,previews;
            WidgetItem painting;
            void applyFromCellItem(WidgetItem i,WidgetPreviewLoader loader){setTag(i);}
            void clear(){cancelled++;painting=null;}
            void ensurePreview(){previews++;if(painting==null)painting=(WidgetItem)getTag();}
        }""",
}

NATIVE = [W + name + ".java" for name in (
    "WidgetListRowEntry", "WidgetItemComparator", "WidgetsDiffReporter",
    "WidgetsListAdapter", "WidgetsRowViewHolder",
)] + [M + "PackageItemInfo.java", PACKAGE + "/util/MultiHashMap.java"]

PROBE = """
package com.android.launcher3.widget;

import android.content.*;
import android.os.Process;
import android.os.UserHandle;
import android.view.*;
import com.android.launcher3.*;
import com.android.launcher3.compat.AlphabeticIndexCompat;
import com.android.launcher3.model.*;
import com.android.launcher3.util.*;
import org.mimikko.launcher.assistant.*;
import java.util.*;

public final class NativeFamilyProbe {
    static final Context C=new Context();
    static final UserHandle SELF=Process.myUserHandle(), WORK=new UserHandle();
    static final ViewGroup ROOT=new ViewGroup();
    static final Object ICON=new Object();
    static WidgetItem chosen;
    static int clicks;

    static WidgetsListAdapter adapter() {
        WidgetsListAdapter a=new WidgetsListAdapter(C,new LayoutInflater(),new WidgetPreviewLoader(),
            new AlphabeticIndexCompat(),v -> clicks++,v -> {chosen=(WidgetItem)v.getTag();return true;},
            new WidgetsDiffReporter(new IconCache()));
        a.setNotifyListener();
        return a;
    }

    static WidgetItem builtIn(Class<?> receiver,String label,int x,int y,UserHandle user) {
        return new WidgetItem(new ComponentName(C,receiver),user,label,x,y,true);
    }

    static WidgetItem item(String p,String n,String label,UserHandle user,boolean widget) {
        return new WidgetItem(new ComponentName(p,n),user,label,1,1,widget);
    }

    static PackageItemInfo header(String pkg,String title) {
        PackageItemInfo p=new PackageItemInfo(pkg);
        p.title=title;p.user=SELF;p.iconBitmap=ICON;p.usingLowResIcon=true;return p;
    }

    static MultiHashMap<PackageItemInfo,WidgetItem> map(PackageItemInfo p,WidgetItem... items) {
        MultiHashMap<PackageItemInfo,WidgetItem> map=new MultiHashMap<>();
        for (WidgetItem w:items) map.addToList(p,w);
        return map;
    }

    static WidgetCell cell(WidgetsRowViewHolder holder,int i) {
        return (WidgetCell)holder.cellContainer.getChildAt(2*i);
    }

    static PackageItemInfo boundHeader(WidgetsRowViewHolder holder) {
        return (PackageItemInfo)holder.title.getTag();
    }

    static void check(boolean ok,String s) {if(!ok)throw new AssertionError(s);}

    public static void main(String[] args) {
        WidgetsListAdapter a=adapter();
        PackageItemInfo ours=header("local","Mimikko"), zed=header("zed","Zed"),
            early=header("ahead","A first");
        WidgetItem tall=builtIn(TallWeatherClock.class,"Zulu",1,3,SELF);
        WidgetItem wide=builtIn(WeatherClock.class,"Alpha",4,1,SELF);
        WidgetItem inside=builtIn(BottleInWeather.class,"M",2,3,SELF);
        WidgetItem outside=builtIn(BottleOutWeather.class,"M",1,3,SELF);
        WidgetItem work=builtIn(WeatherClock.class,"Work",4,1,WORK);
        WidgetItem shortcut=item("local","owned.shortcut","S",SELF,false);
        WidgetItem foreign=item("ahead",WeatherClock.class.getName(),"A",SELF,true);
        WidgetItem thirdParty=item("zed","provider","Z",SELF,true);
        MultiHashMap<PackageItemInfo,WidgetItem> snapshot=map(ours,outside,shortcut,work,wide,inside,tall);
        snapshot.addToList(zed,thirdParty);
        snapshot.addToList(early,foreign);
        a.setWidgets(snapshot);
        check(a.getItemCount()==5,"native shelf did not prepend two built-in groups");
        check(a.events.equals(List.of("all")),"initial publication");
        check(a.getSectionName(0).equals("M") && a.getSectionName(1).equals("M")
              && a.getSectionName(2).equals("A"),"donor group rail and external section");

        WidgetsRowViewHolder time=a.onCreateViewHolder(ROOT,0);
        WidgetsRowViewHolder bottles=a.onCreateViewHolder(ROOT,0);
        a.onBindViewHolder(time,0);a.onBindViewHolder(bottles,1);
        check(boundHeader(time)!=ours && boundHeader(time).iconBitmap==ICON
              && boundHeader(time).title.equals("Mimikko Weather")
              && !boundHeader(time).usingLowResIcon
              && boundHeader(bottles).title.equals(boundHeader(time).title)
              && ours.title.equals("Mimikko"),"group headers do not mutate or async-reload app header");
        check(cell(time,0).painting==tall && cell(time,1).painting==wide &&
              cell(bottles,0).painting==inside && cell(bottles,1).painting==outside,
              "family member order and exact preview items");
        cell(bottles,0).click.onClick(cell(bottles,0));
        check(cell(bottles,1).hold.onLongClick(cell(bottles,1)) && clicks==1 && chosen==outside,
              "native click/hold callbacks see exact selected provider");

        WidgetsRowViewHolder stock=a.onCreateViewHolder(ROOT,0);
        a.onBindViewHolder(stock,2);
        check(cell(stock,0).painting==foreign && boundHeader(stock)==early,"external lead untouched");
        a.onViewRecycled(stock);a.onBindViewHolder(stock,3);
        check(boundHeader(stock)==ours && cell(stock,0).painting==shortcut
              && cell(stock,1).painting==work,"ordinary package shortcut/profile remain");
        a.onViewRecycled(stock);a.onBindViewHolder(stock,4);
        check(cell(stock,0).painting==thirdParty,"sorted external row retained");
        check(snapshot.get(ours).get(0)==outside,"model input order untouched");
        PackageUserKey personal=new PackageUserKey("local",SELF), managed=new PackageUserKey("local",WORK);
        List<WidgetItem> popup=a.copyWidgetsForPackageUser(personal);
        check(popup.size()==5 && popup.get(0)==wide && popup.containsAll(List.of(tall,wide,inside,outside,shortcut))
              && a.copyWidgetsForPackageUser(managed).equals(List.of(work)),
              "package popup retains raw, exact profile and native ordering");
        popup.clear();check(a.copyWidgetsForPackageUser(personal).size()==5,"popup gets separate copy");

        WidgetItem revised=builtIn(WeatherClock.class,"Alpha",4,1,SELF);
        check(revised.equals(wide) && revised!=wide,"same component refresh independently visible");
        a.events.clear();
        MultiHashMap<PackageItemInfo,WidgetItem> changed=map(ours,revised,outside,work,shortcut);
        changed.addToList(early,foreign);changed.addToList(zed,thirdParty);
        a.setWidgets(changed);
        check(a.events.equals(List.of("change:0","change:1")) && a.getItemCount()==5,
              "native diff matches two same-title families by distinct identity");
        a.onBindViewHolder(time,0);a.onBindViewHolder(bottles,1);
        check(cell(time,0).painting==revised && cell(time,0).cancelled==1
              && cell(time,1).getTag()==null && cell(time,1).visibility==View.GONE
              && cell(bottles,0).painting==outside && cell(bottles,1).getTag()==null,
              "same holder transitions retire previous preview and placement tag");
        check(a.copyWidgetsForPackageUser(personal).get(0)==revised,"fresh package popup");

        a.events.clear();
        a.setWidgets(new MultiHashMap<>());
        check(a.getItemCount()==0 && a.events.equals(List.of("remove:0","remove:0","remove:0","remove:0","remove:0"))
              && a.copyWidgetsForPackageUser(personal)==null,"empty refresh retires all rows and popup");
        a.setWidgets(new MultiHashMap<>());
        a.setWidgets(map(ours,inside));
        check(a.getItemCount()==1,"reopen with missing family omits empty rows");
        a.onBindViewHolder(time,0);
        check(cell(time,0).painting==inside && cell(time,1).getTag()==null,"reopen no old time member");
        a.setWidgets(map(ours,tall));
        check(a.getItemCount()==1,"only eligible group remains after refresh");
        a.onBindViewHolder(time,0);
        check(cell(time,0).painting==tall && cell(time,1).getTag()==null,"family switch refresh");
        System.out.println("P8 exact adapter: 20 grouping, binding, profile, diff and reopen controls PASS");
    }
}
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pinned_launcher3", type=Path)
    parser.add_argument("--baseline", action="store_true")
    args = parser.parse_args()
    revision = subprocess.check_output(
        ["git", "-C", str(args.pinned_launcher3), "rev-parse", "HEAD"], text=True).strip()
    if revision != PIN:
        parser.error(f"Launcher3 HEAD must be {PIN}, got {revision}")

    with tempfile.TemporaryDirectory() as temp:
        directory = Path(temp)
        all_sources = dict(JAVA)
        all_sources[W + "NativeFamilyProbe.java"] = PROBE
        for default in ("TallWeatherClock", "WeatherClock", "BottleInWeather", "BottleOutWeather"):
            all_sources[f"org/mimikko/launcher/assistant/{default}.java"] = (
                f"package org.mimikko.launcher.assistant; public class {default} {{}}"
            )
        for path in NATIVE:
            rel = "src/" + path
            if args.baseline:
                all_sources[path] = subprocess.check_output(
                    ["git", "-C", str(args.pinned_launcher3), "show", "HEAD:" + rel], text=True)
            else:
                all_sources[path] = (args.pinned_launcher3 / rel).read_text(encoding="utf-8")
        for path, value in all_sources.items():
            writable = directory / path
            writable.parent.mkdir(parents=True, exist_ok=True)
            writable.write_text(value, encoding="utf-8")
        classes = directory / "classes"
        classes.mkdir()
        subprocess.run(
            ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", str(classes),
             str(APP / W / "ClassicWidgetFamilies.java"),
             *map(str, directory.rglob("*.java"))], check=True)
        subprocess.run(["java", "-cp", str(classes), "com.android.launcher3.widget.NativeFamilyProbe"],
                       check=True)


if __name__ == "__main__":
    main()
