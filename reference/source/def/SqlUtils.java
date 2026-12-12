/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cin
 * 原始类名 : SqlUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cin.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: SqlUtils.java */
/* loaded from: classes3.dex */
public class SqlUtils {
    private static final char[] edu = "0123456789ABCDEF".toCharArray();

    public static StringBuilder a(StringBuilder sb, String str, chy chyVar) {
        if (str != null) {
            sb.append(str);
            sb.append('.');
        }
        sb.append(kotlin.text.aa.dRP);
        sb.append(chyVar.ecy);
        sb.append(kotlin.text.aa.dRP);
        return sb;
    }

    public static StringBuilder d(StringBuilder sb, String str) {
        sb.append(kotlin.text.aa.dRP);
        sb.append(str);
        sb.append(kotlin.text.aa.dRP);
        return sb;
    }

    public static StringBuilder a(StringBuilder sb, String str, String str2) {
        sb.append(str);
        sb.append(".\"");
        sb.append(str2);
        sb.append(kotlin.text.aa.dRP);
        return sb;
    }

    public static StringBuilder a(StringBuilder sb, String str, String[] strArr) {
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            a(sb, str, strArr[i]);
            if (i < length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }

    public static StringBuilder b(StringBuilder sb, String[] strArr) {
        int length = strArr.length;
        for (int i = 0; i < length; i++) {
            sb.append(kotlin.text.aa.dRP);
            sb.append(strArr[i]);
            sb.append(kotlin.text.aa.dRP);
            if (i < length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }

    public static StringBuilder c(StringBuilder sb, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            if (i2 < i - 1) {
                sb.append("?,");
            } else {
                sb.append('?');
            }
        }
        return sb;
    }

    public static StringBuilder c(StringBuilder sb, String[] strArr) {
        for (int i = 0; i < strArr.length; i++) {
            d(sb, strArr[i]).append("=?");
            if (i < strArr.length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }

    public static StringBuilder b(StringBuilder sb, String str, String[] strArr) {
        for (int i = 0; i < strArr.length; i++) {
            a(sb, str, strArr[i]).append("=?");
            if (i < strArr.length - 1) {
                sb.append(',');
            }
        }
        return sb;
    }

    public static String b(String str, String str2, String[] strArr) {
        StringBuilder sb = new StringBuilder(str);
        sb.append(kotlin.text.aa.dRP);
        sb.append(str2);
        sb.append(kotlin.text.aa.dRP);
        sb.append(" (");
        b(sb, strArr);
        sb.append(") VALUES (");
        c(sb, strArr.length);
        sb.append(')');
        return sb.toString();
    }

    public static String a(String str, String str2, String[] strArr, boolean z) {
        if (str2 == null || str2.length() < 0) {
            throw new DaoException("Table alias required");
        }
        StringBuilder sb = new StringBuilder(z ? "SELECT DISTINCT " : "SELECT ");
        a(sb, str2, strArr).append(" FROM ");
        sb.append(kotlin.text.aa.dRP);
        sb.append(str);
        sb.append(kotlin.text.aa.dRP);
        sb.append(' ');
        sb.append(str2);
        sb.append(' ');
        return sb.toString();
    }

    public static String aW(String str, String str2) {
        StringBuilder sb = new StringBuilder("SELECT COUNT(*) FROM ");
        sb.append(kotlin.text.aa.dRP);
        sb.append(str);
        sb.append(kotlin.text.aa.dRP);
        sb.append(' ');
        if (str2 != null) {
            sb.append(str2);
            sb.append(' ');
        }
        return sb.toString();
    }

    public static String f(String str, String[] strArr) {
        String str2 = kotlin.text.aa.dRP + str + kotlin.text.aa.dRP;
        StringBuilder sb = new StringBuilder("DELETE FROM ");
        sb.append(str2);
        if (strArr != null && strArr.length > 0) {
            sb.append(" WHERE ");
            b(sb, str2, strArr);
        }
        return sb.toString();
    }

    public static String a(String str, String[] strArr, String[] strArr2) {
        String str2 = kotlin.text.aa.dRP + str + kotlin.text.aa.dRP;
        StringBuilder sb = new StringBuilder("UPDATE ");
        sb.append(str2);
        sb.append(" SET ");
        c(sb, strArr);
        sb.append(" WHERE ");
        b(sb, str2, strArr2);
        return sb.toString();
    }

    public static String pB(String str) {
        return "SELECT COUNT(*) FROM \"" + str + kotlin.text.aa.dRP;
    }

    public static String bl(byte[] bArr) {
        return "X'" + bm(bArr) + '\'';
    }

    public static String bm(byte[] bArr) {
        char[] cArr = new char[bArr.length * 2];
        for (int i = 0; i < bArr.length; i++) {
            int i2 = bArr[i] & com.liulishuo.filedownloader.model.b.bAr;
            int i3 = i * 2;
            cArr[i3] = edu[i2 >>> 4];
            cArr[i3 + 1] = edu[i2 & 15];
        }
        return new String(cArr);
    }
}
