/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjw
 * 原始类名 : UserResolver
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bjw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import com.mimikko.mimikkoui.user_library.models.SignRecordInfo;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: UserResolver.java */
/* loaded from: classes3.dex */
public class UserResolver {
    public static Uri CONTENT_URI = null;
    public static final String EZ = "value";
    public static final String cZm = "get_user_name";
    public static final String cZn = "get_user_id";
    public static final String cZo = "record_sign_time";
    public static final String cZp = "get_record_sign_info";
    public static final String cZq = "get_user_avatar";
    public static final String cZr = "get_title_list";
    private static Context sContext;

    public static void init(Context context) {
        if (context == null) {
            Log.e("UserResolver", "init context is null");
            return;
        }
        sContext = context.getApplicationContext();
        CONTENT_URI = Uri.parse("content://" + context.getPackageName() + "");
    }

    private static Bundle call(String str, String str2, Bundle bundle) {
        if (sContext == null) {
            return null;
        }
        try {
            return sContext.getContentResolver().call(CONTENT_URI, str, str2, bundle);
        } catch (Exception unused) {
            return null;
        }
    }

    private static Bundle c(String str, Bundle bundle) {
        return call(str, null, bundle);
    }

    private static Bundle ep(String str) {
        return c(str, null);
    }

    public static boolean w(long j, long j2) {
        Bundle bundle = new Bundle();
        bundle.putParcelable("value", new SignRecordInfo(j, j2));
        Bundle c = c(cZo, bundle);
        return c != null && c.getBoolean("value");
    }

    public static List<SignRecordInfo> x(long j, long j2) {
        Bundle bundle = new Bundle();
        bundle.putParcelable("value", new SignRecordInfo(j, j2));
        Bundle c = c(cZp, bundle);
        if (c == null) {
            return null;
        }
        c.setClassLoader(SignRecordInfo.class.getClassLoader());
        return c.getParcelableArrayList("value");
    }

    public static String getUserName() {
        Bundle ep = ep(cZm);
        if (ep != null) {
            return ep.getString("value");
        }
        return null;
    }

    public static String getUserId() {
        Bundle ep = ep(cZn);
        if (ep != null) {
            return ep.getString("value");
        }
        return null;
    }

    public static List<String> getTitleList() {
        Bundle ep = ep(cZr);
        ArrayList<String> stringArrayList = ep != null ? ep.getStringArrayList("value") : null;
        return stringArrayList == null ? Collections.EMPTY_LIST : stringArrayList;
    }

    public static String avA() {
        Bundle ep = ep(cZq);
        if (ep != null) {
            return ep.getString("value");
        }
        return null;
    }
}
