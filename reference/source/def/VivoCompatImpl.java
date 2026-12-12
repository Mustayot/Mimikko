/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.eo
 * 原始类名 : VivoCompatImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/eo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.os.Build;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.FloatingPermissionCompat;

/* compiled from: VivoCompatImpl.java */
/* loaded from: classes3.dex */
public class VivoCompatImpl implements FloatingPermissionCompat.a {
    private ee.a mj;

    @Override // def.ee.a
    public boolean ez() {
        return true;
    }

    public eo() {
        if (Build.VERSION.SDK_INT < 23) {
            this.mj = new BelowApi23CompatImpl() { // from class: def.eo.1
                @Override // def.ee.a
                public boolean ez() {
                    return eo.this.ez();
                }

                @Override // def.ee.a
                public boolean v(Context context) {
                    return eo.this.v(context);
                }
            };
        } else {
            this.mj = new Api23CompatImpl();
        }
    }

    @Override // def.ee.a
    public boolean check(Context context) {
        return this.mj.check(context);
    }

    @Override // def.ee.a
    public boolean v(Context context) {
        boolean v = Build.VERSION.SDK_INT > 23 ? this.mj.v(context) : false;
        if (v) {
            return v;
        }
        try {
            Intent intent = new Intent("com.iqoo.secure");
            intent.setClassName("com.iqoo.secure", "com.iqoo.secure.MainActivity");
            intent.addFlags(CommonNetImpl.FLAG_AUTH);
            context.startActivity(intent);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }
}
