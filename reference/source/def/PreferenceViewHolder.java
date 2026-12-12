/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.biu
 * 原始类名 : PreferenceViewHolder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/biu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import def.R;

/* compiled from: PreferenceViewHolder.java */
/* loaded from: classes3.dex */
public class PreferenceViewHolder extends BaseViewHolder {
    public boolean cXh;
    public TextView cXm;
    public View cXn;
    public TextView car;
    public ImageView icon;
    public View itemView;
    public int ze;

    @Override // def.bik
    public boolean auH() {
        return false;
    }

    public biu(View view) {
        this(view, 0);
    }

    public biu(View view, int i) {
        super(view);
        this.itemView = view;
        this.ze = i;
        this.car = (TextView) view.findViewById(bic.i.title);
        this.cXm = (TextView) view.findViewById(bic.i.summary);
        this.icon = (ImageView) view.findViewById(bic.i.icon);
        this.cXn = view.findViewById(bic.i.icon_frame);
    }

    @Override // def.bik
    public boolean auG() {
        return this.ze == 0;
    }

    public boolean auU() {
        return getAdapterPosition() != 0 && (this.ze == 1 || this.cXh);
    }

    public void lG(int i) {
        this.ze = i;
    }
}
