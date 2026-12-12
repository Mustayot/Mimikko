/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhi
 * 原始类名 : RegexUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.regex.Pattern;

/* compiled from: RegexUtils.java */
/* loaded from: classes3.dex */
public class RegexUtils {
    private static final String cTk = "[a-zA-Z0-9\\_一-龥]*";
    private static final String cTl = "[a-zA-Z0-9\\_]*";
    private static final String cTm = "^((13[0-9])|(14[5,7])|(15[0-3,5-9])|(16[6])|(17[0,1,3,5-8])|(18[0-9])|(19[8,9]))\\d{8}$";
    private static final String cTn = "^\\w+([-+.]\\w+)*@\\w+([-.]\\w+)*\\.\\w+([-.]\\w+)*$";
    public static final String cTo = "^[1]\\d{10}$";

    public static boolean ip(String str) {
        return Pattern.compile(cTk).matcher(str).matches();
    }

    public static boolean iq(String str) {
        return Pattern.compile(cTl).matcher(str).matches();
    }

    public static boolean ir(String str) {
        return d(cTm, str) || d(cTo, str);
    }

    public static boolean is(String str) {
        return d(cTn, str);
    }

    public static boolean d(String str, CharSequence charSequence) {
        return charSequence != null && charSequence.length() > 0 && Pattern.matches(str, charSequence);
    }
}
