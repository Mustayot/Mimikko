/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ami
 * 原始类名 : ChannelReaderUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ami.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.util.Log;
import java.io.File;
import java.nio.ByteBuffer;
import java.util.Map;

/* compiled from: ChannelReaderUtil.java */
/* loaded from: classes3.dex */
public class ChannelReaderUtil {
    private static final String TAG = "ChannelReaderUtil";
    private static String buJ;

    public static String getChannel(Context context) {
        if (buJ == null) {
            String bx = bx(context);
            if (bx == null) {
                bx = by(context);
            }
            buJ = bx;
        }
        return buJ;
    }

    public static String bx(Context context) {
        String I = amk.I(new File(bA(context)));
        Log.i(TAG, "getChannelByV2 , channel = " + I);
        return I;
    }

    public static String by(Context context) {
        String J = amk.J(new File(bA(context)));
        Log.i(TAG, "getChannelByV1 , channel = " + J);
        return J;
    }

    public static String l(Context context, int i) {
        String a = aml.a(new File(bA(context)), i);
        Log.i(TAG, "id = " + i + " , value = " + a);
        return a;
    }

    public static byte[] m(Context context, int i) {
        return aml.b(new File(bA(context)), i);
    }

    public static Map<Integer, ByteBuffer> bz(Context context) {
        return aml.K(new File(bA(context)));
    }

    private static String bA(Context context) {
        try {
            ApplicationInfo applicationInfo = context.getApplicationInfo();
            if (applicationInfo == null) {
                return null;
            }
            return applicationInfo.sourceDir;
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }
}
