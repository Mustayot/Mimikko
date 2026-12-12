/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ew
 * 原始类名 : LogisticsCenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ew.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.net.Uri;
import com.alibaba.android.arouter.facade.enums.TypeKind;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ThreadPoolExecutor;

/* compiled from: LogisticsCenter.java */
/* loaded from: classes3.dex */
public class LogisticsCenter {
    private static Context mContext;
    static ThreadPoolExecutor mu;
    private static boolean mv;

    private static void eJ() {
        mv = false;
    }

    private static void L(String str) {
        if (gk.isEmpty(str)) {
            return;
        }
        try {
            Object newInstance = Class.forName(str).getConstructor(new Class[0]).newInstance(new Object[0]);
            if (newInstance instanceof IRouteRoot) {
                a((fy) newInstance);
            } else if (newInstance instanceof IProviderGroup) {
                a((fw) newInstance);
            } else if (newInstance instanceof IInterceptorGroup) {
                a((fs) newInstance);
            } else {
                ga.mW.n("ARouter::", "register failed, class name: " + str + " should implements one of IRouteRoot/IProviderGroup/IInterceptorGroup.");
            }
        } catch (Exception unused) {
            ga.mW.p("ARouter::", "register class error:" + str);
        }
    }

    private static void a(fy fyVar) {
        eK();
        if (fyVar != null) {
            fyVar.loadInto(ex.mx);
        }
    }

    private static void a(fs fsVar) {
        eK();
        if (fsVar != null) {
            fsVar.loadInto(ex.mC);
        }
    }

    private static void a(fw fwVar) {
        eK();
        if (fwVar != null) {
            fwVar.loadInto(ex.mB);
        }
    }

    private static void eK() {
        if (mv) {
            return;
        }
        mv = true;
    }

    /* JADX WARN: Removed duplicated region for block: B:28:0x00b5 A[Catch: Exception -> 0x0197, all -> 0x01b8, TryCatch #1 {Exception -> 0x0197, blocks: (B:6:0x0007, B:8:0x0013, B:9:0x0121, B:11:0x014c, B:12:0x0155, B:14:0x015b, B:19:0x001e, B:21:0x0024, B:24:0x002b, B:25:0x0078, B:26:0x00af, B:28:0x00b5, B:45:0x00c3, B:31:0x00dd, B:42:0x00e5, B:34:0x00ff, B:37:0x0107, B:48:0x004b, B:50:0x0062, B:51:0x0075), top: B:5:0x0007, outer: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static synchronized void a(Context context, ThreadPoolExecutor threadPoolExecutor) throws HandlerException {
        Set<String> p;
        synchronized (ew.class) {
            mContext = context;
            mu = threadPoolExecutor;
            try {
                long currentTimeMillis = System.currentTimeMillis();
                eJ();
                if (mv) {
                    ga.mW.n("ARouter::", "Load router map by arouter-auto-register plugin.");
                } else {
                    if (!ga.fh() && !gj.E(context)) {
                        ga.mW.n("ARouter::", "Load router map from cache.");
                        p = new HashSet<>(context.getSharedPreferences(gg.nD, 0).getStringSet(gg.nE, new HashSet()));
                        ga.mW.n("ARouter::", "Find router map finished, map size = " + p.size() + ", cost " + (System.currentTimeMillis() - currentTimeMillis) + " ms.");
                        currentTimeMillis = System.currentTimeMillis();
                        for (String str : p) {
                            if (str.startsWith("com.alibaba.android.arouter.routes.ARouter$$Root")) {
                                ((fy) Class.forName(str).getConstructor(new Class[0]).newInstance(new Object[0])).loadInto(ex.mx);
                            } else if (str.startsWith("com.alibaba.android.arouter.routes.ARouter$$Interceptors")) {
                                ((fs) Class.forName(str).getConstructor(new Class[0]).newInstance(new Object[0])).loadInto(ex.mC);
                            } else if (str.startsWith("com.alibaba.android.arouter.routes.ARouter$$Providers")) {
                                ((fw) Class.forName(str).getConstructor(new Class[0]).newInstance(new Object[0])).loadInto(ex.mB);
                            }
                        }
                    }
                    ga.mW.n("ARouter::", "Run with debug mode or new install, rebuild router map.");
                    p = gf.p(mContext, gg.nC);
                    if (!p.isEmpty()) {
                        context.getSharedPreferences(gg.nD, 0).edit().putStringSet(gg.nE, p).apply();
                    }
                    gj.F(context);
                    ga.mW.n("ARouter::", "Find router map finished, map size = " + p.size() + ", cost " + (System.currentTimeMillis() - currentTimeMillis) + " ms.");
                    currentTimeMillis = System.currentTimeMillis();
                    while (r9.hasNext()) {
                    }
                }
                ga.mW.n("ARouter::", "Load root element finished, cost " + (System.currentTimeMillis() - currentTimeMillis) + " ms.");
                if (ex.mx.size() == 0) {
                    ga.mW.p("ARouter::", "No mapping files were found, check your configuration please!");
                }
                if (ga.fh()) {
                    ga.mW.m("ARouter::", String.format(Locale.getDefault(), "LogisticsCenter has already been loaded, GroupIndex[%d], InterceptorIndex[%d], ProviderIndex[%d]", Integer.valueOf(ex.mx.size()), Integer.valueOf(ex.mC.size()), Integer.valueOf(ex.mB.size())));
                }
            } catch (Exception e) {
                throw new HandlerException("ARouter::ARouter init logistics center exception! [" + e.getMessage() + "]");
            }
        }
    }

    public static fb M(String str) {
        fj fjVar = ex.mB.get(str);
        if (fjVar == null) {
            return null;
        }
        return new Postcard(fjVar.getPath(), fjVar.getGroup());
    }

    public static synchronized void b(fb fbVar) {
        synchronized (ew.class) {
            if (fbVar == null) {
                throw new NoRouteFoundException("ARouter::No postcard!");
            }
            fj fjVar = ex.my.get(fbVar.getPath());
            if (fjVar == null) {
                Class<? extends IRouteGroup> cls = ex.mx.get(fbVar.getGroup());
                if (cls == null) {
                    throw new NoRouteFoundException("ARouter::There is no route match the path [" + fbVar.getPath() + "], in group [" + fbVar.getGroup() + "]");
                }
                try {
                    if (ga.fh()) {
                        ga.mW.m("ARouter::", String.format(Locale.getDefault(), "The group [%s] starts loading, trigger by [%s]", fbVar.getGroup(), fbVar.getPath()));
                    }
                    cls.getConstructor(new Class[0]).newInstance(new Object[0]).loadInto(ex.my);
                    ex.mx.remove(fbVar.getGroup());
                    if (ga.fh()) {
                        ga.mW.m("ARouter::", String.format(Locale.getDefault(), "The group [%s] has already been loaded, trigger by [%s]", fbVar.getGroup(), fbVar.getPath()));
                    }
                    b(fbVar);
                } catch (Exception e) {
                    throw new HandlerException("ARouter::Fatal exception when loading group meta. [" + e.getMessage() + "]");
                }
            } else {
                fbVar.m(fjVar.eZ());
                fbVar.a(fjVar.eY());
                fbVar.A(fjVar.getPriority());
                fbVar.B(fjVar.fa());
                Uri uri = fbVar.getUri();
                if (uri != null) {
                    Map<String, String> e2 = gk.e(uri);
                    Map<String, Integer> eW = fjVar.eW();
                    if (gi.d(eW)) {
                        for (Map.Entry<String, Integer> entry : eW.entrySet()) {
                            a(fbVar, entry.getValue(), entry.getKey(), e2.get(entry.getKey()));
                        }
                        fbVar.getExtras().putStringArray(ga.mT, (String[]) eW.keySet().toArray(new String[0]));
                    }
                    fbVar.l(ga.mS, uri.toString());
                }
                switch (fjVar.eY()) {
                    case PROVIDER:
                        Class<?> eZ = fjVar.eZ();
                        fv fvVar = ex.mz.get(eZ);
                        if (fvVar == null) {
                            try {
                                fvVar = (fv) eZ.getConstructor(new Class[0]).newInstance(new Object[0]);
                                fvVar.init(mContext);
                                ex.mz.put(eZ, fvVar);
                            } catch (Exception e3) {
                                throw new HandlerException("Init provider failed! " + e3.getMessage());
                            }
                        }
                        fbVar.a(fvVar);
                        fbVar.eR();
                        break;
                    case FRAGMENT:
                        fbVar.eR();
                        break;
                }
            }
        }
    }

    private static void a(fb fbVar, Integer num, String str, String str2) {
        if (gk.isEmpty(str) || gk.isEmpty(str2)) {
            return;
        }
        try {
            if (num != null) {
                if (num.intValue() == TypeKind.BOOLEAN.ordinal()) {
                    fbVar.c(str, Boolean.parseBoolean(str2));
                } else if (num.intValue() == TypeKind.BYTE.ordinal()) {
                    fbVar.a(str, Byte.valueOf(str2).byteValue());
                } else if (num.intValue() == TypeKind.SHORT.ordinal()) {
                    fbVar.a(str, Short.valueOf(str2).shortValue());
                } else if (num.intValue() == TypeKind.INT.ordinal()) {
                    fbVar.i(str, Integer.valueOf(str2).intValue());
                } else if (num.intValue() == TypeKind.LONG.ordinal()) {
                    fbVar.a(str, Long.valueOf(str2).longValue());
                } else if (num.intValue() == TypeKind.FLOAT.ordinal()) {
                    fbVar.b(str, Float.valueOf(str2).floatValue());
                } else if (num.intValue() == TypeKind.DOUBLE.ordinal()) {
                    fbVar.a(str, Double.valueOf(str2).doubleValue());
                } else if (num.intValue() == TypeKind.STRING.ordinal()) {
                    fbVar.l(str, str2);
                } else if (num.intValue() != TypeKind.PARCELABLE.ordinal()) {
                    if (num.intValue() == TypeKind.OBJECT.ordinal()) {
                        fbVar.l(str, str2);
                    } else {
                        fbVar.l(str, str2);
                    }
                }
            } else {
                fbVar.l(str, str2);
            }
        } catch (Throwable th) {
            ga.mW.o("ARouter::", "LogisticsCenter setValue failed! " + th.getMessage());
        }
    }

    public static void suspend() {
        ex.clear();
    }
}
