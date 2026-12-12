/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bec
 * 原始类名 : ClippingManger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bec.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Intent;
import android.os.Environment;
import android.support.annotation.NonNull;
import com.mimikko.mimikkoui.photo_process.durban.Controller;
import java.io.File;
import java.util.ArrayList;

/* compiled from: ClippingManger.java */
/* loaded from: classes3.dex */
public class ClippingManger {
    private static final String bJD = "mimikko/temp";

    public static void a(Activity activity, String str, int i, int i2, int i3, int i4) {
        com.mimikko.mimikkoui.photo_process.durban.a.Y(activity).i(str).hE(e(asm(), "mimikko/temp")).bI(i, i2).E(i3, i4).mZ(1).na(100).mY(3).a(Controller.ark().es(false).et(true).eu(true).ev(true).ew(true).arp()).nb(200).start();
    }

    public static void a(Activity activity, String str, String str2, int i, int i2, int i3, int i4) {
        com.mimikko.mimikkoui.photo_process.durban.a.Y(activity).i(str).hE(str2).bI(i, i2).E(i3, i4).mZ(1).na(100).mY(3).a(Controller.ark().es(false).et(true).eu(true).ev(true).ew(true).arp()).nb(200).start();
    }

    public static String p(@NonNull Intent intent) {
        ArrayList<String> n = com.mimikko.mimikkoui.photo_process.durban.a.n(intent);
        return n.size() > 0 ? n.get(0) : "";
    }

    private static String e(String... strArr) {
        if (strArr == null || strArr.length == 0) {
            return null;
        }
        File file = new File(strArr[0]);
        int i = 1;
        while (i < strArr.length) {
            File file2 = new File(file, strArr[i]);
            i++;
            file = file2;
        }
        return file.getAbsolutePath();
    }

    private static String asm() {
        if (Environment.getExternalStorageState().equals("mounted")) {
            return Environment.getExternalStorageDirectory().toString();
        }
        return Environment.getDownloadCacheDirectory().toString();
    }
}
