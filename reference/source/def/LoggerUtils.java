/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hd
 * 原始类名 : LoggerUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.ArrayMap;
import android.util.SparseArray;
import android.view.View;
import com.android.launcher3.ButtonDropTarget;
import com.android.launcher3.DeleteDropTarget;
import com.android.launcher3.InfoDropTarget;
import com.android.launcher3.UninstallDropTarget;
import def.LauncherLogExtensions;
import def.LauncherLogProto;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;

/* compiled from: LoggerUtils.java */
/* loaded from: classes3.dex */
public class LoggerUtils {
    private static final String UNKNOWN = "UNKNOWN";
    private static final ArrayMap<Class, SparseArray<String>> acu = new ArrayMap<>();

    public static String a(int i, Class cls) {
        SparseArray<String> sparseArray;
        synchronized (acu) {
            sparseArray = acu.get(cls);
            if (sparseArray == null) {
                sparseArray = new SparseArray<>();
                for (Field field : cls.getDeclaredFields()) {
                    if (field.getType() == Integer.TYPE && Modifier.isStatic(field.getModifiers())) {
                        try {
                            field.setAccessible(true);
                            sparseArray.put(field.getInt(null), field.getName());
                        } catch (IllegalAccessException unused) {
                        }
                    }
                }
                acu.put(cls, sparseArray);
            }
        }
        String str = sparseArray.get(i);
        return str != null ? str : UNKNOWN;
    }

    public static String a(hl.a aVar) {
        int i = aVar.type;
        if (i != 0) {
            return i != 2 ? UNKNOWN : a(aVar.akH, hl.a.InterfaceC0147a.class);
        }
        String str = "" + a(aVar.akF, hl.a.c.class);
        if (aVar.akF != 3) {
            return str;
        }
        return str + " direction=" + a(aVar.akG, hl.a.b.class);
    }

    public static String a(hl.f fVar) {
        if (fVar == null) {
            return "";
        }
        switch (fVar.type) {
            case 1:
                return b(fVar);
            case 2:
                return a(fVar.controlType, hl.c.class);
            case 3:
                String a = a(fVar.containerType, hl.b.class);
                if (fVar.containerType == 1) {
                    return a + " id=" + fVar.alG;
                }
                if (fVar.containerType != 3) {
                    return a;
                }
                return a + " grid(" + fVar.afm + "," + fVar.afn + ")";
            default:
                return "UNKNOWN TARGET TYPE";
        }
    }

    private static String b(hl.f fVar) {
        String a = a(fVar.ze, hl.d.class);
        if (fVar.alI != 0) {
            a = a + ", packageHash=" + fVar.alI + ", predictiveRank=" + fVar.alL;
        }
        if (fVar.alJ != 0) {
            a = a + ", componentHash=" + fVar.alJ + ", predictiveRank=" + fVar.alL;
        }
        if (fVar.alK != 0) {
            a = a + ", intentHash=" + fVar.alK + ", predictiveRank=" + fVar.alL;
        }
        return a + ", grid(" + fVar.afm + "," + fVar.afn + "), span(" + fVar.spanX + "," + fVar.spanY + "), pageIdx=" + fVar.alG;
    }

    public static hl.f O(View view) {
        if (view.getTag() instanceof com.android.launcher3.aa) {
            return k((com.android.launcher3.aa) view.getTag());
        }
        return bo(1);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static hl.f k(com.android.launcher3.aa aaVar) {
        hl.f bo = bo(1);
        int i = aaVar.ze;
        if (i == 4) {
            bo.ze = 3;
        } else if (i != 6) {
            switch (i) {
                case 0:
                    bo.ze = 1;
                    bo.alL = -100;
                    break;
                case 1:
                    bo.ze = 2;
                    break;
                case 2:
                    bo.ze = 4;
                    break;
            }
        } else {
            bo.ze = 5;
        }
        return bo;
    }

    public static hl.f P(View view) {
        if (!(view instanceof ButtonDropTarget)) {
            return bo(3);
        }
        hl.f bo = bo(2);
        if (view instanceof InfoDropTarget) {
            bo.controlType = 7;
        } else if (view instanceof UninstallDropTarget) {
            bo.controlType = 6;
        } else if (view instanceof DeleteDropTarget) {
            bo.controlType = 5;
        }
        return bo;
    }

    public static hl.f a(int i, hk.b bVar) {
        hl.f fVar = new LauncherLogProto.f();
        fVar.type = i;
        fVar.alM = bVar;
        return fVar;
    }

    public static hl.f bo(int i) {
        hl.f fVar = new LauncherLogProto.f();
        fVar.type = i;
        return fVar;
    }

    public static hl.f bp(int i) {
        hl.f bo = bo(3);
        bo.containerType = i;
        return bo;
    }

    public static hl.a bq(int i) {
        hl.a aVar = new LauncherLogProto.a();
        aVar.type = i;
        return aVar;
    }

    public static hl.a br(int i) {
        hl.a bq = bq(2);
        bq.akH = i;
        return bq;
    }

    public static hl.a bs(int i) {
        hl.a bq = bq(0);
        bq.akF = i;
        return bq;
    }

    public static hl.e a(hl.a aVar, hl.f... fVarArr) {
        hl.e eVar = new LauncherLogProto.e();
        eVar.alx = fVarArr;
        eVar.alw = aVar;
        return eVar;
    }
}
