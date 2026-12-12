/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahf
 * 原始类名 : Path
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collections;
import java.util.LinkedList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: Path.java */
/* loaded from: classes3.dex */
public class Path {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    static Pattern bpc = Pattern.compile("(....|\\.\\.)(\\[(.*)\\])?");

    private ahf() {
    }

    public static String c(sv svVar) {
        return a(svVar, "");
    }

    private static String a(sv svVar, String str) {
        tb BV = svVar.BV();
        int i = 0;
        for (sv svVar2 : BV.Ch()) {
            if (svVar2.getType().equals(svVar.getType())) {
                if (svVar2 == svVar) {
                    break;
                }
                i++;
            }
        }
        String str2 = String.valueOf(String.format("/%s[%d]", svVar.getType(), Integer.valueOf(i))) + str;
        return BV instanceof Box ? a((sv) BV, str2) : str2;
    }

    public static <T extends Box> T b(sv svVar, String str) {
        List a = a(svVar, str, true);
        if (a.isEmpty()) {
            return null;
        }
        return (T) a.get(0);
    }

    public static <T extends Box> T a(tb tbVar, String str) {
        List a = a(tbVar, str, true);
        if (a.isEmpty()) {
            return null;
        }
        return (T) a.get(0);
    }

    public static <T extends Box> T a(aam aamVar, String str) {
        List a = a(aamVar, str, true);
        if (a.isEmpty()) {
            return null;
        }
        return (T) a.get(0);
    }

    public static <T extends Box> List<T> c(sv svVar, String str) {
        return a(svVar, str, false);
    }

    public static <T extends Box> List<T> b(tb tbVar, String str) {
        return a(tbVar, str, false);
    }

    private static <T extends Box> List<T> a(aam aamVar, String str, boolean z) {
        return a((Object) aamVar, str, z);
    }

    private static <T extends Box> List<T> a(tb tbVar, String str, boolean z) {
        return a((Object) tbVar, str, z);
    }

    private static <T extends Box> List<T> a(sv svVar, String str, boolean z) {
        return a((Object) svVar, str, z);
    }

    private static <T extends Box> List<T> a(Object obj, String str, boolean z) {
        String str2;
        if (str.startsWith(atp.bKk)) {
            String substring = str.substring(1);
            while (obj instanceof Box) {
                obj = ((sv) obj).BV();
            }
            str = substring;
        }
        if (str.length() == 0) {
            if (obj instanceof Box) {
                return Collections.singletonList((sv) obj);
            }
            throw new RuntimeException("Result of path expression seems to be the root container. This is not allowed!");
        }
        int i = 0;
        if (str.contains(atp.bKk)) {
            str2 = str.substring(str.indexOf(47) + 1);
            str = str.substring(0, str.indexOf(47));
        } else {
            str2 = "";
        }
        Matcher matcher = bpc.matcher(str);
        if (matcher.matches()) {
            String group = matcher.group(1);
            if ("..".equals(group)) {
                if (obj instanceof Box) {
                    return a(((sv) obj).BV(), str2, z);
                }
                return Collections.emptyList();
            }
            if (obj instanceof Container) {
                int parseInt = matcher.group(2) != null ? Integer.parseInt(matcher.group(3)) : -1;
                LinkedList linkedList = new LinkedList();
                for (sv svVar : ((tb) obj).Ch()) {
                    if (svVar.getType().matches(group)) {
                        if (parseInt == -1 || parseInt == i) {
                            linkedList.addAll(a(svVar, str2, z));
                        }
                        i++;
                    }
                    if (z || parseInt >= 0) {
                        if (!linkedList.isEmpty()) {
                            return linkedList;
                        }
                    }
                }
                return linkedList;
            }
            return Collections.emptyList();
        }
        throw new RuntimeException(String.valueOf(str) + " is invalid path.");
    }

    public static boolean d(sv svVar, String str) {
        return c(svVar, str).contains(svVar);
    }
}
