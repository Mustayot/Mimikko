/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bog
 * 原始类名 : LoadingDialog
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bog.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Dialog;
import android.content.Context;
import android.widget.TextView;
import com.yanzhenjie.loading.LoadingView;
import com.yanzhenjie.loading.f;

/* compiled from: LoadingDialog.java */
/* loaded from: classes3.dex */
public class LoadingDialog extends Dialog {
    private LoadingView mLoadingView;
    private TextView mTvMessage;

    public bog(Context context) {
        super(context, f.d.loadingDialog_Loading);
        setCancelable(false);
        setCanceledOnTouchOutside(false);
        setContentView(f.b.loading_wait_dialog);
        this.mLoadingView = (LoadingView) findViewById(f.a.loading_view);
        this.mTvMessage = (TextView) findViewById(f.a.loading_tv_message);
    }

    public void setCircleColors(int i, int i2, int i3) {
        this.mLoadingView.setCircleColors(i, i2, i3);
    }

    public void qC(int i) {
        this.mTvMessage.setText(i);
    }

    public void setMessage(String str) {
        this.mTvMessage.setText(str);
    }
}
