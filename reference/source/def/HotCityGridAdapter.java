/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.boi
 * 原始类名 : HotCityGridAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/boi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.zaaach.citypicker.b;
import java.util.ArrayList;
import java.util.List;

/* compiled from: HotCityGridAdapter.java */
/* loaded from: classes3.dex */
public class HotCityGridAdapter extends BaseAdapter {
    private List<String> dCi = new ArrayList();
    private Context mContext;

    /* compiled from: HotCityGridAdapter.java */
    public static class R {
        TextView dCr;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public boi(Context context) {
        this.mContext = context;
        this.dCi.add("北京");
        this.dCi.add("上海");
        this.dCi.add("广州");
        this.dCi.add("深圳");
        this.dCi.add("杭州");
        this.dCi.add("南京");
        this.dCi.add("天津");
        this.dCi.add("武汉");
        this.dCi.add("重庆");
    }

    @Override // android.widget.Adapter
    public int getCount() {
        if (this.dCi == null) {
            return 0;
        }
        return this.dCi.size();
    }

    @Override // android.widget.Adapter
    /* renamed from: qE, reason: merged with bridge method [inline-methods] */
    public String getItem(int i) {
        if (this.dCi == null) {
            return null;
        }
        return this.dCi.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        a aVar;
        if (view == null) {
            view = LayoutInflater.from(this.mContext).inflate(b.i.cp_item_hot_city_gridview, viewGroup, false);
            aVar = new R();
            aVar.dCr = (TextView) view.findViewById(b.g.tv_hot_city_name);
            view.setTag(aVar);
        } else {
            aVar = (a) view.getTag();
        }
        aVar.dCr.setText(this.dCi.get(i));
        return view;
    }
}
