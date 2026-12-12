/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avh
 * 原始类名 : GuideViewBuilder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.desktopresolver.d;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: GuideViewBuilder.java */
/* loaded from: classes3.dex */
public class GuideViewBuilder {
    private LayoutInflater bUh;
    private LinearLayout bUi;
    private Context context;

    public avh(Context context) {
        this.context = context;
        this.bUh = (LayoutInflater) this.context.getSystemService("layout_inflater");
        this.bUi = (LinearLayout) this.bUh.inflate(d.C0040d.set_defdsk_guide_container_layout, (ViewGroup) null);
    }

    public void s(ArrayList<avg> arrayList) {
        if (arrayList == null || arrayList.size() == 0) {
            return;
        }
        Iterator<avg> it = arrayList.iterator();
        while (it.hasNext()) {
            this.bUi.addView(a(it.next()));
        }
    }

    public View aaz() {
        return this.bUi;
    }

    private View a(avg avgVar) {
        View inflate = this.bUh.inflate(d.C0040d.set_defdsk_guide_item_layout, (ViewGroup) null);
        TextView textView = (TextView) inflate.findViewById(d.c.set_defdsk_step_tip);
        TextView textView2 = (TextView) inflate.findViewById(d.c.set_defdsk_step_des);
        if (avgVar.aav() > 0) {
            textView.setCompoundDrawablesWithIntrinsicBounds(jT(avgVar.aav()), (Drawable) null, (Drawable) null, (Drawable) null);
        }
        if (avgVar.aaw() > 0) {
            textView.setText(avgVar.aaw());
        }
        if (avgVar.aax() > 0) {
            textView2.setCompoundDrawablesWithIntrinsicBounds(jT(avgVar.aax()), (Drawable) null, (Drawable) null, (Drawable) null);
        }
        if (avgVar.aay() > 0) {
            textView2.setText(avgVar.aay());
        }
        return inflate;
    }

    private Drawable jT(int i) {
        try {
            return this.context.getResources().getDrawable(i);
        } catch (Exception e) {
            Log.e("HongLi", "getDrawable error==" + Log.getStackTraceString(e));
            return null;
        }
    }
}
