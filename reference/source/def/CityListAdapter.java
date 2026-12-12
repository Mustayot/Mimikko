/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.boh
 * 原始类名 : CityListAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/boh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.ListAdapter;
import android.widget.TextView;
import com.zaaach.citypicker.b;
import com.zaaach.citypicker.view.WrapHeightGridView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* compiled from: CityListAdapter.java */
/* loaded from: classes3.dex */
public class CityListAdapter extends BaseAdapter {
    private static final int dCh = 3;
    private LayoutInflater bUh;
    private List<bol> dCi;
    private HashMap<String, Integer> dCj;
    private b dCk;
    private int dCl = 111;
    private String dCm;
    private String[] em;
    private Context mContext;

    /* compiled from: CityListAdapter.java */
    public static class R {
        TextView dCq;
        TextView dCr;
    }

    /* compiled from: CityListAdapter.java */
    public interface ArchTaskExecutor {
        void ZT();

        void fc(String str);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public int getItemViewType(int i) {
        if (i < 2) {
            return i;
        }
        return 2;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public int getViewTypeCount() {
        return 3;
    }

    public boh(Context context, List<bol> list) {
        this.mContext = context;
        this.dCi = list;
        this.bUh = LayoutInflater.from(context);
        list = list == null ? new ArrayList<>() : list;
        int i = 0;
        list.add(0, new City("定位", "0"));
        list.add(1, new City("热门", "1"));
        int size = list.size();
        this.dCj = new HashMap<>();
        this.em = new String[size];
        while (i < size) {
            String mk = bon.mk(list.get(i).aFx());
            if (!TextUtils.equals(mk, i >= 1 ? bon.mk(list.get(i - 1).aFx()) : "")) {
                this.dCj.put(mk, Integer.valueOf(i));
                this.em[i] = mk;
            }
            i++;
        }
    }

    public void B(int i, String str) {
        this.dCl = i;
        this.dCm = str;
        notifyDataSetChanged();
    }

    public int mh(String str) {
        Integer num = this.dCj.get(str);
        if (num == null) {
            return -1;
        }
        return num.intValue();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        if (this.dCi == null) {
            return 0;
        }
        return this.dCi.size();
    }

    @Override // android.widget.Adapter
    /* renamed from: qD, reason: merged with bridge method [inline-methods] */
    public bol getItem(int i) {
        if (this.dCi == null) {
            return null;
        }
        return this.dCi.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        a aVar;
        switch (getItemViewType(i)) {
            case 0:
                View inflate = this.bUh.inflate(b.i.cp_view_locate_city, viewGroup, false);
                ViewGroup viewGroup2 = (ViewGroup) inflate.findViewById(b.g.layout_locate);
                TextView textView = (TextView) inflate.findViewById(b.g.tv_located_city);
                int i2 = this.dCl;
                if (i2 == 111) {
                    textView.setText(this.mContext.getString(b.k.cp_locating));
                } else if (i2 == 666) {
                    textView.setText(b.k.cp_located_failed);
                } else if (i2 == 888) {
                    textView.setText(this.dCm);
                }
                viewGroup2.setOnClickListener(new View.OnClickListener() { // from class: def.boh.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (boh.this.dCl == 666) {
                            if (boh.this.dCk != null) {
                                boh.this.dCk.ZT();
                            }
                        } else {
                            if (boh.this.dCl != 888 || boh.this.dCk == null) {
                                return;
                            }
                            boh.this.dCk.fc(boh.this.dCm);
                        }
                    }
                });
                return inflate;
            case 1:
                View inflate2 = this.bUh.inflate(b.i.cp_view_hot_city, viewGroup, false);
                WrapHeightGridView wrapHeightGridView = (WrapHeightGridView) inflate2.findViewById(b.g.gridview_hot_city);
                final boi boiVar = new HotCityGridAdapter(this.mContext);
                wrapHeightGridView.setAdapter((ListAdapter) boiVar);
                wrapHeightGridView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: def.boh.2
                    @Override // android.widget.AdapterView.OnItemClickListener
                    public void onItemClick(AdapterView<?> adapterView, View view2, int i3, long j) {
                        if (boh.this.dCk != null) {
                            boh.this.dCk.fc(boiVar.getItem(i3));
                        }
                    }
                });
                return inflate2;
            case 2:
                if (view == null) {
                    view = this.bUh.inflate(b.i.cp_item_city_listview, viewGroup, false);
                    aVar = new R();
                    aVar.dCq = (TextView) view.findViewById(b.g.tv_item_city_listview_letter);
                    aVar.dCr = (TextView) view.findViewById(b.g.tv_item_city_listview_name);
                    view.setTag(aVar);
                } else {
                    aVar = (a) view.getTag();
                }
                if (i < 1) {
                    return view;
                }
                final String name = this.dCi.get(i).getName();
                aVar.dCr.setText(name);
                String mk = bon.mk(this.dCi.get(i).aFx());
                if (!TextUtils.equals(mk, i >= 1 ? bon.mk(this.dCi.get(i - 1).aFx()) : "")) {
                    aVar.dCq.setVisibility(0);
                    aVar.dCq.setText(mk);
                } else {
                    aVar.dCq.setVisibility(8);
                }
                aVar.dCr.setOnClickListener(new View.OnClickListener() { // from class: def.boh.3
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        if (boh.this.dCk != null) {
                            boh.this.dCk.fc(name);
                        }
                    }
                });
                return view;
            default:
                return view;
        }
    }

    public void a(b bVar) {
        this.dCk = bVar;
    }
}
