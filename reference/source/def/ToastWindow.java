/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avj
 * 原始类名 : ToastWindow
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.view.View;
import android.widget.Toast;

/* compiled from: ToastWindow.java */
/* loaded from: classes3.dex */
public class ToastWindow {
    protected Toast bUj;
    protected Context context;

    public avj(Context context, View view, int i) {
        this.context = context;
        this.bUj = new Toast(context);
        this.bUj.setView(view);
        this.bUj.setDuration(i);
    }

    public avj p(int i, int i2, int i3) {
        this.bUj.setGravity(i, i2, i3);
        return this;
    }

    public void u(long j, long j2) {
        avx.abH().b(new Runnable() { // from class: def.avj.1
            @Override // java.lang.Runnable
            public void run() {
                avj.this.bUj.show();
            }
        }, j2);
        avx.abH().b(new Runnable() { // from class: def.avj.2
            @Override // java.lang.Runnable
            public void run() {
                avj.this.bUj.cancel();
            }
        }, j);
    }

    public void release() {
        if (this.bUj != null) {
            this.bUj.cancel();
        }
    }
}
