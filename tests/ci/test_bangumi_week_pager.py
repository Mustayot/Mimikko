"""M145 navigation with the actual center activity over pager, view and lifecycle doubles."""
from pathlib import Path
from xml.etree import ElementTree as ET
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'app/src/main/java/org/mimikko/launcher/bangumi/BangumiCenterActivity.java'
P = 'org.mimikko.launcher.bangumi.'
A = '{http://schemas.android.com/apk/res/android}'

# The pager double delivers page selection (not physical gestures) and mounts the
# actual adapter's current page. The actual activity owns all tab/day choices.
STUBS = {
    'android.os.Bundle': '''public class Bundle extends java.util.HashMap<String,Object>{
        public void putInt(String k,int n){put(k,n);} public int getInt(String k){return (int)getOrDefault(k,0);}
        public void putBoolean(String k,boolean n){put(k,n);} public boolean getBoolean(String k){return (boolean)getOrDefault(k,false);}}''',
    'android.content.Intent': '''public class Intent {
        public Intent(Object o,Class<?> c){} public int getIntExtra(String k,int v){return v;}}''',
    'android.view.View': '''public class View { public static final int VISIBLE=0,GONE=8;
        public ViewGroup parent; public boolean selected; public Runnable click;
        public Object getParent(){return parent;} public boolean isSelected(){return selected;}
        public void setSelected(boolean v){selected=v;} public void setVisibility(int v){}
        public void post(Runnable r){r.run();} public int getWidth(){return 48;} public int getLeft(){return 0;} }''',
    'android.view.ViewGroup': '''public class ViewGroup extends View{
        final java.util.List<View> children=new java.util.ArrayList<>();
        public void addView(View v){children.add(v);v.parent=this;}
        public void addView(View v,int w,int h){addView(v);}
        public void removeView(View v){children.remove(v);v.parent=null;}
        public void removeAllViews(){for(View v:children)v.parent=null;children.clear();}
        public int getChildCount(){return children.size();} public View getChildAt(int n){return children.get(n);}}''',
    'android.view.Gravity': 'public class Gravity {public static final int CENTER=17;}',
    'android.widget.TextView': '''public class TextView extends android.view.View { public int resource;
        public TextView(Object owner){} public void setText(int id){resource=id;}
        public void setTextColor(int id){} public void setGravity(int g){} public void setPadding(int a,int b,int c,int d){} }''',
    'android.widget.HorizontalScrollView': 'public class HorizontalScrollView extends android.view.ViewGroup {public void scrollTo(int x,int y){} }',
    'android.widget.FrameLayout': 'public class FrameLayout extends android.view.ViewGroup {}',
    'android.widget.LinearLayout': 'public class LinearLayout extends android.view.ViewGroup {}',
    'android.widget.Toast': '''public class Toast {public static final int LENGTH_SHORT=0; public void show(){}
        public static Toast makeText(Object o,int n,int t){return new Toast();}}''',
    'android.support.v4.view.PagerAdapter': '''import android.view.*;
        public abstract class PagerAdapter {public abstract int getCount();
        public abstract boolean isViewFromObject(View v,Object o); public abstract Object instantiateItem(ViewGroup g,int i);
        public abstract void destroyItem(ViewGroup g,int i,Object o);}''',
    'android.support.v4.view.ViewPager': '''import android.view.*; public class ViewPager extends ViewGroup {
        public PagerAdapter adapter; public int day; public Object child; public SimpleOnPageChangeListener listener;
        public ViewPager(Object o){} public static class SimpleOnPageChangeListener{public void onPageSelected(int n){}}
        public void addOnPageChangeListener(SimpleOnPageChangeListener l){listener=l;}
        public void setAdapter(PagerAdapter a){adapter=a;}
        public void setCurrentItem(int n,boolean animate){if(n<0||n>=adapter.getCount())throw new AssertionError();
        if(child!=null)adapter.destroyItem(this,day,child);day=n;child=adapter.instantiateItem(this,n);
        if(!adapter.isViewFromObject((View)child,child)||getChildCount()!=1)throw new AssertionError();
        if(listener!=null)listener.onPageSelected(n);}}''',
    P+'BangumiShelf': '''class BangumiShelf{static boolean empty=true; BangumiShelf(Object o){} boolean noLocalFollows(){return empty;}}''',
    P+'BangumiSearchActivity': 'class BangumiSearchActivity{}',
    P+'BangumiPage': '''import android.os.Bundle;import android.view.*;import android.widget.*;import android.content.Intent;
        import com.android.launcher3.R; class BangumiPage { java.util.Map<Integer,View> views=new java.util.HashMap<>();
        protected void onCreate(Bundle b){} protected void onResume(){} protected void onSaveInstanceState(Bundle b){}
        void onBackPressed(){} void setContentView(int n){} Intent getIntent(){return new Intent(this,null);}
        public void startActivity(Intent i){} int dp(int n){return n;}int getColor(int n){return n;}
        String getString(int n){return "All";}TextView action(CharSequence s){return new TextView(this);}
        void tap(View v,Runnable r){v.click=r;} static class Resources{String[] getStringArray(int n){return new String[7];}}
        Resources getResources(){return new Resources();}
        @SuppressWarnings("unchecked") <V extends View> V findViewById(int n){return (V)views.computeIfAbsent(n,k->
        k==R.id.bangumi_days ? new LinearLayout():k==R.id.bangumi_pages ? new FrameLayout():
        k==R.id.bangumi_day_scroll ? new HorizontalScrollView(): new TextView(this));}}''',
}

PROBE = '''import android.os.Bundle;import android.widget.*;import android.support.v4.view.ViewPager;
import com.android.launcher3.R;
public class WeekProbe {
    static void check(boolean v){if(!v)throw new AssertionError();}
    static ViewPager pager(BangumiCenterActivity act){FrameLayout frame=act.findViewById(R.id.bangumi_pages);
        return (ViewPager)frame.getChildAt(0);}
    static LinearLayout strip(BangumiCenterActivity act){return act.findViewById(R.id.bangumi_days);}
    static void matches(BangumiCenterActivity act,int n,int total,int msg){
        ViewPager p=pager(act);check(p.day==n && p.adapter.getCount()==total && strip(act).getChildCount()==total);
        check(((TextView)p.child).resource==msg);
        for(int i=0;i<total;i++)check(strip(act).getChildAt(i).isSelected()==(i==n));}
    public static void main(String[] args){
        BangumiCenterActivity a=new BangumiCenterActivity();Bundle seed=new Bundle();seed.putInt("allDay",3);a.onCreate(seed);
        int offline=R.string.bangumi_catalog_offline, empty=R.string.bangumi_no_follows;
        matches(a,3,7,offline);
        ViewPager original=pager(a);original.setCurrentItem(6,true);matches(a,6,7,offline);
        android.view.View oldLabel=strip(a).getChildAt(2);oldLabel.click.run();matches(a,2,7,offline);
        a.findViewById(R.id.bangumi_follow).click.run();matches(a,0,8,empty);
        pager(a).setCurrentItem(7,true);matches(a,7,8,empty);
        original.listener.onPageSelected(5);oldLabel.click.run();matches(a,7,8,empty);
        a.findViewById(R.id.bangumi_edit).click.run();matches(a,7,8,empty);
        a.findViewById(R.id.bangumi_all).click.run();matches(a,7,8,empty);
        pager(a).setCurrentItem(6,true);a.onBackPressed();matches(a,6,8,empty);
        a.findViewById(R.id.bangumi_all).click.run();matches(a,2,7,offline);
        Bundle saved=new Bundle();a.onSaveInstanceState(saved);
        BangumiCenterActivity b=new BangumiCenterActivity();b.onCreate(saved);matches(b,2,7,offline);
        BangumiShelf.empty=false;b.findViewById(R.id.bangumi_follow).click.run();
        matches(b,6,8,R.string.bangumi_follows_unavailable);
    }
}'''


class WeekPagerTest(unittest.TestCase):
    def test_inner_page_owns_swipes_not_outer_tabs(self):
        layout = ET.parse(ROOT/'app/src/main/res/layout/bangumi_center.xml')
        host = [e for e in layout.iter() if e.get(A+'id') == '@+id/bangumi_pages']
        self.assertEqual(['FrameLayout'], [e.tag for e in host])
        self.assertEqual('1', host[0].get(A+'layout_weight'))
        self.assertFalse(any(e.tag.endswith('ViewPager') for e in layout.iter()))

    @unittest.skipUnless(shutil.which('java'), 'JDK required')
    def test_day_navigation_edit_return_and_recreation(self):
        source = SRC.read_text()
        import re
        fields = {}
        for kind, name in re.findall(r'R\.(\w+)\.(\w+)', source):
            fields.setdefault(kind, set()).add(name)
        constants = ['public class R {']
        for kind, names in fields.items():
            constants.append('public static class '+kind+'{')
            for idx, name in enumerate(sorted(names), 1):
                constants.append('public static final int '+name+'='+str(idx)+';')
            constants.append('}')
        constants.append('}')
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp)
            sources = [str(SRC)]
            for cls, data in {**STUBS, 'com.android.launcher3.R': ''.join(constants), P+'WeekProbe': PROBE}.items():
                pkg, name = cls.rsplit('.', 1)
                path = out/(name+'.java')
                path.write_text('package '+pkg+';\n'+data)
                sources.append(str(path))
            subprocess.run(['java','-m','jdk.compiler/com.sun.tools.javac.Main','-proc:none','-d',temp,*sources],check=True)
            subprocess.run(['java','-cp',temp,P+'WeekProbe'],check=True)
