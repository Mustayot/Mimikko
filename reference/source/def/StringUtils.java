/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhl
 * 原始类名 : StringUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.StringRes;
import android.text.TextUtils;
import android.widget.TextView;
import android.widget.Toast;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;

/* compiled from: StringUtils.java */
/* loaded from: classes3.dex */
public class StringUtils {
    private static int cTr = 4;
    private static int cTs = 12;

    public static boolean ac(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            Toast.makeText(context, "ID长度过短", 0).show();
            return false;
        }
        if (!bhi.ip(str)) {
            Toast.makeText(context, "ID只能包含数字、大小写字母、下划线以及汉字", 0).show();
            return false;
        }
        int i = 0;
        for (char c : str.toCharArray()) {
            StringBuilder sb = new StringBuilder();
            sb.append(c);
            sb.append("");
            i = bhi.iq(sb.toString()) ? i + 1 : i + 2;
        }
        if (i < cTr) {
            Toast.makeText(context, "ID长度过短", 0).show();
            return false;
        }
        if (i <= cTs) {
            return true;
        }
        Toast.makeText(context, "ID长度过长", 0).show();
        return false;
    }

    public static String it(String str) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        try {
            return URLEncoder.encode(new String(stringBuffer.toString().getBytes("UTF-8")), "UTF-8");
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
            return "";
        }
    }

    public static String o(TextView textView) {
        return textView.getText().toString().trim();
    }

    public static boolean ij(String str) {
        return str == null || str.length() == 0;
    }

    public static String J(Context context, @StringRes int i) {
        return context.getResources().getString(i);
    }
}
