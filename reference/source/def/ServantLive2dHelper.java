/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkw
 * 原始类名 : ServantLive2dHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import java.io.InputStream;

/* compiled from: ServantLive2dHelper.java */
/* loaded from: classes3.dex */
public class ServantLive2dHelper implements ILive2dHelper {
    private static final String TAG = "ServantLive2dHelper";
    private Context mContext;

    @Override // def.aua
    public String eR(String str) {
        return null;
    }

    public bkw(Context context) {
        this.mContext = context.getApplicationContext();
    }

    @Override // def.aua
    public Context getAppContext() {
        return this.mContext;
    }

    @Override // def.aua
    public InputStream D(InputStream inputStream) {
        return com.mimikko.common.utils.a.v(inputStream);
    }

    @Override // def.aua
    public void c(@NonNull Context context, String str, boolean z) {
        com.mimikko.mimikkoui.servant_library.utils.b.c(context, str, z);
    }

    @Override // def.aua
    public void d(@NonNull Context context, long j) {
        com.mimikko.servant.utils.g.d(context, j);
    }

    @Override // def.aua
    public String eQ(String str) {
        char c;
        bgl.d(TAG, "getDefaultModelFile: key=" + str);
        int hashCode = str.hashCode();
        if (hashCode == -586095033) {
            if (str.equals(auk.bPV)) {
                c = 0;
            }
            c = 65535;
        } else if (hashCode != 104069929) {
            if (hashCode == 1998847450 && str.equals(auk.bPU)) {
                c = 1;
            }
            c = 65535;
        } else {
            if (str.equals("model")) {
                c = 2;
            }
            c = 65535;
        }
        switch (c) {
            case 2:
                bgl.e(TAG, "can not found mode file");
                break;
        }
        return null;
    }
}
