/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.biy
 * 原始类名 : SkinCompatViewInflater
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/biy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.util.AttributeSet;
import android.view.View;
import com.mimikko.mimikkoui.ui_toolkit_library.skin.widget.SkinCompatMarqueeTextView;
import com.mimikko.mimikkoui.ui_toolkit_library.skin.widget.SkinCompatRecyclerView;
import com.mimikko.mimikkoui.ui_toolkit_library.skin.widget.SkinVectorCompatTextView;

/* compiled from: SkinCompatViewInflater.java */
/* loaded from: classes3.dex */
public class SkinCompatViewInflater implements skin.support.app.e {
    private static final String TAG = "SkinCompatViewInflater";
    private a cXv;

    /* compiled from: SkinCompatViewInflater.java */
    public interface R {
        View createView(@NonNull Context context, String str, @NonNull AttributeSet attributeSet);
    }

    public void a(a aVar) {
        this.cXv = aVar;
    }

    @Override // skin.support.app.e
    public View createView(@NonNull Context context, String str, @NonNull AttributeSet attributeSet) {
        char c;
        View skinCompatRecyclerView;
        int hashCode = str.hashCode();
        if (hashCode == -705345471) {
            if (str.equals("com.mimikko.mimikkoui.toolkit.widget.MarqueeTextView")) {
                c = 2;
            }
            c = 65535;
        } else if (hashCode != -703660929) {
            if (hashCode == 1990520522 && str.equals("com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView")) {
                c = 1;
            }
            c = 65535;
        } else {
            if (str.equals("android.support.v7.widget.RecyclerView")) {
                c = 0;
            }
            c = 65535;
        }
        switch (c) {
            case 0:
                skinCompatRecyclerView = new SkinCompatRecyclerView(context, attributeSet);
                break;
            case 1:
                skinCompatRecyclerView = new SkinVectorCompatTextView(context, attributeSet);
                break;
            case 2:
                skinCompatRecyclerView = new SkinCompatMarqueeTextView(context, attributeSet);
                break;
            default:
                skinCompatRecyclerView = null;
                break;
        }
        return this.cXv != null ? this.cXv.createView(context, str, attributeSet) : skinCompatRecyclerView;
    }
}
