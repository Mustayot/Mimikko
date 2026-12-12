/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmb
 * 原始类名 : VerifyUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.widget.TextView;
import com.mimikko.user.b;

/* compiled from: VerifyUtils.java */
/* loaded from: classes3.dex */
public class VerifyUtils {
    public static final String dvL = "count_down_verify";
    public static final int dvM = 60;

    public static void aDb() {
        bls.I(dvL, 60);
    }

    public static long aDc() {
        return bls.lx(dvL);
    }

    public static void t(TextView textView) {
        if (textView != null) {
            textView.setText(textView.getResources().getString(b.q.left_verify_seconds, Long.valueOf(aDc())));
        }
    }
}
