/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ga
 * 原始类名 : ARouter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ga.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Application;
import android.content.Context;
import android.net.Uri;
import java.util.concurrent.ThreadPoolExecutor;

/* compiled from: ARouter.java */
/* loaded from: classes.dex */
public final class ARouter {
    public static final String mS = "NTeRQWvye18AkPd6G";
    public static final String mT = "wmHzgD4lOj5o4241";
    private static volatile ga mU = null;
    private static volatile boolean mV = false;
    public static ft mW;

    private ga() {
    }

    public static void b(Application application) {
        if (mV) {
            return;
        }
        mW = gb.mW;
        gb.mW.n("ARouter::", "ARouter init start.");
        mV = gb.c(application);
        if (mV) {
            gb.fo();
        }
        gb.mW.n("ARouter::", "ARouter init over.");
    }

    public static ga ff() {
        if (!mV) {
            throw new InitException("ARouter::Init::Invoke init(context) first!");
        }
        if (mU == null) {
            synchronized (ga.class) {
                if (mU == null) {
                    mU = new ARouter();
                }
            }
        }
        return mU;
    }

    public static synchronized void fg() {
        synchronized (ga.class) {
            gb.fg();
        }
    }

    public static boolean fh() {
        return gb.fh();
    }

    public static synchronized void fi() {
        synchronized (ga.class) {
            gb.fi();
        }
    }

    public static synchronized void printStackTrace() {
        synchronized (ga.class) {
            gb.printStackTrace();
        }
    }

    public static synchronized void a(ThreadPoolExecutor threadPoolExecutor) {
        synchronized (ga.class) {
            gb.a(threadPoolExecutor);
        }
    }

    public synchronized void destroy() {
        gb.destroy();
        mV = false;
    }

    @Deprecated
    public static synchronized void fj() {
        synchronized (ga.class) {
            gb.fj();
        }
    }

    public static boolean fk() {
        return gb.fk();
    }

    @Deprecated
    public static void fl() {
        gb.fl();
    }

    public static synchronized void fm() {
        synchronized (ga.class) {
            gb.fm();
        }
    }

    public static boolean fd() {
        return gb.fd();
    }

    public static void a(ft ftVar) {
        gb.a(ftVar);
    }

    public void inject(Object obj) {
        gb.inject(obj);
    }

    public fb R(String str) {
        return gb.fn().R(str);
    }

    @Deprecated
    public fb q(String str, String str2) {
        return gb.fn().q(str, str2);
    }

    public fb d(Uri uri) {
        return gb.fn().d(uri);
    }

    public <T> T n(Class<? extends T> cls) {
        return (T) gb.fn().n(cls);
    }

    public Object a(Context context, fb fbVar, int i, fi fiVar) {
        return gb.fn().a(context, fbVar, i, fiVar);
    }
}
