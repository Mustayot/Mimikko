/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gb
 * 原始类名 : _ARouter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.Application;
import android.app.Fragment;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.support.v4.app.ActivityCompat;
import android.util.Log;
import android.widget.Toast;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.concurrent.ThreadPoolExecutor;

/* compiled from: _ARouter.java */
/* loaded from: classes3.dex */
final class _ARouter {
    private static Context mContext;
    private static fo nd;
    static ft mW = new DefaultLogger("ARouter::");
    private static volatile boolean mZ = false;
    private static volatile boolean na = false;
    private static volatile boolean nb = false;
    private static volatile gb nc = null;
    private static volatile boolean mV = false;
    private static volatile ThreadPoolExecutor mu = gd.fp();

    private gb() {
    }

    protected static synchronized boolean c(Application application) {
        synchronized (gb.class) {
            mContext = application;
            ew.a(mContext, mu);
            mW.n("ARouter::", "ARouter init success!");
            mV = true;
        }
        return true;
    }

    static synchronized void destroy() {
        synchronized (gb.class) {
            if (fh()) {
                mV = false;
                ew.suspend();
                mW.n("ARouter::", "ARouter destroy success!");
            } else {
                mW.p("ARouter::", "Destroy can be used in debug mode only!");
            }
        }
    }

    protected static gb fn() {
        if (!mV) {
            throw new InitException("ARouterCore::Init::Invoke init(context) first!");
        }
        if (nc == null) {
            synchronized (gb.class) {
                if (nc == null) {
                    nc = new _ARouter();
                }
            }
        }
        return nc;
    }

    static synchronized void fg() {
        synchronized (gb.class) {
            na = true;
            mW.n("ARouter::", "ARouter openDebug");
        }
    }

    static synchronized void fi() {
        synchronized (gb.class) {
            mW.x(true);
            mW.n("ARouter::", "ARouter openLog");
        }
    }

    @Deprecated
    static synchronized void fj() {
        synchronized (gb.class) {
            nb = true;
        }
    }

    @Deprecated
    static boolean fk() {
        return nb;
    }

    @Deprecated
    static void fl() {
        Log.i("ARouter::", "ARouter start attachBaseContext");
        try {
            Class<?> cls = Class.forName("android.app.ActivityThread");
            Method declaredMethod = cls.getDeclaredMethod("currentActivityThread", new Class[0]);
            declaredMethod.setAccessible(true);
            Object invoke = declaredMethod.invoke(null, new Object[0]);
            Field declaredField = cls.getDeclaredField("mInstrumentation");
            declaredField.setAccessible(true);
            declaredField.set(invoke, new InstrumentationHook());
            Log.i("ARouter::", "ARouter hook instrumentation success!");
        } catch (Exception e) {
            Log.e("ARouter::", "ARouter hook instrumentation failed! [" + e.getMessage() + "]");
        }
    }

    static synchronized void printStackTrace() {
        synchronized (gb.class) {
            mW.y(true);
            mW.n("ARouter::", "ARouter printStackTrace");
        }
    }

    static synchronized void a(ThreadPoolExecutor threadPoolExecutor) {
        synchronized (gb.class) {
            mu = threadPoolExecutor;
        }
    }

    static synchronized void fm() {
        synchronized (gb.class) {
            mZ = true;
            mW.n("ARouter::", "ARouter monitorMode on");
        }
    }

    static boolean fd() {
        return mZ;
    }

    static boolean fh() {
        return na;
    }

    static void a(ft ftVar) {
        if (ftVar != null) {
            mW = ftVar;
        }
    }

    static void inject(Object obj) {
        fl flVar = (fl) ga.ff().R("/arouter/service/autowired").eQ();
        if (flVar != null) {
            flVar.l(obj);
        }
    }

    protected fb R(String str) {
        if (gk.isEmpty(str)) {
            throw new HandlerException("ARouter::Parameter is invalid!");
        }
        fp fpVar = (fp) ga.ff().n(fp.class);
        if (fpVar != null) {
            str = fpVar.P(str);
        }
        return q(str, S(str));
    }

    protected fb d(Uri uri) {
        if (uri == null || gk.isEmpty(uri.toString())) {
            throw new HandlerException("ARouter::Parameter invalid!");
        }
        fp fpVar = (fp) ga.ff().n(fp.class);
        if (fpVar != null) {
            uri = fpVar.c(uri);
        }
        return new Postcard(uri.getPath(), S(uri.getPath()), uri, null);
    }

    protected fb q(String str, String str2) {
        if (gk.isEmpty(str) || gk.isEmpty(str2)) {
            throw new HandlerException("ARouter::Parameter is invalid!");
        }
        fp fpVar = (fp) ga.ff().n(fp.class);
        if (fpVar != null) {
            str = fpVar.P(str);
        }
        return new Postcard(str, str2);
    }

    private String S(String str) {
        if (gk.isEmpty(str) || !str.startsWith(atp.bKk)) {
            throw new HandlerException("ARouter::Extract the default group failed, the path must be start with '/' and contain more than 2 '/'!");
        }
        try {
            String substring = str.substring(1, str.indexOf(atp.bKk, 1));
            if (gk.isEmpty(substring)) {
                throw new HandlerException("ARouter::Extract the default group failed! There's nothing between 2 '/'!");
            }
            return substring;
        } catch (Exception e) {
            mW.o("ARouter::", "Failed to extract default group! " + e.getMessage());
            return null;
        }
    }

    static void fo() {
        nd = (fo) ga.ff().R("/arouter/service/interceptor").eQ();
    }

    protected <T> T n(Class<? extends T> cls) {
        try {
            fb M = ew.M(cls.getName());
            if (M == null) {
                M = ew.M(cls.getSimpleName());
            }
            ew.b(M);
            return (T) M.eO();
        } catch (fa e) {
            mW.o("ARouter::", e.getMessage());
            return null;
        }
    }

    protected Object a(final Context context, final fb fbVar, final int i, final fi fiVar) {
        try {
            ew.b(fbVar);
            if (fiVar != null) {
                fiVar.c(fbVar);
            }
            if (!fbVar.eP()) {
                nd.a(fbVar, new InterceptorCallback() { // from class: def.gb.1
                    @Override // def.fg
                    public void a(fb fbVar2) {
                        gb.this.b(context, fbVar2, i, fiVar);
                    }

                    @Override // def.fg
                    public void j(Throwable th) {
                        if (fiVar != null) {
                            fiVar.f(fbVar);
                        }
                        gb.mW.n("ARouter::", "Navigation failed, termination by interceptor : " + th.getMessage());
                    }
                });
                return null;
            }
            return b(context, fbVar, i, fiVar);
        } catch (fa e) {
            mW.o("ARouter::", e.getMessage());
            if (fh()) {
                Toast.makeText(mContext, "There's no route matched!\n Path = [" + fbVar.getPath() + "]\n Group = [" + fbVar.getGroup() + "]", 1).show();
            }
            if (fiVar != null) {
                fiVar.d(fbVar);
            } else {
                fn fnVar = (fn) ga.ff().n(fn.class);
                if (fnVar != null) {
                    fnVar.a(context, fbVar);
                }
            }
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object b(Context context, final fb fbVar, final int i, final fi fiVar) {
        if (context == null) {
            context = mContext;
        }
        final Context context2 = context;
        switch (fbVar.eY()) {
            case ACTIVITY:
                final Intent intent = new Intent(context2, fbVar.eZ());
                intent.putExtras(fbVar.getExtras());
                int flags = fbVar.getFlags();
                if (-1 != flags) {
                    intent.setFlags(flags);
                } else if (!(context2 instanceof Activity)) {
                    intent.setFlags(CommonNetImpl.FLAG_AUTH);
                }
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: def.gb.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (i > 0) {
                            ActivityCompat.startActivityForResult((Activity) context2, intent, i, fbVar.eL());
                        } else {
                            ActivityCompat.startActivity(context2, intent, fbVar.eL());
                        }
                        if ((fbVar.eM() != 0 || fbVar.eN() != 0) && (context2 instanceof Activity)) {
                            ((Activity) context2).overridePendingTransition(fbVar.eM(), fbVar.eN());
                        }
                        if (fiVar != null) {
                            fiVar.e(fbVar);
                        }
                    }
                });
                return null;
            case PROVIDER:
                return fbVar.eO();
            case BOARDCAST:
            case CONTENT_PROVIDER:
            case FRAGMENT:
                try {
                    Object newInstance = fbVar.eZ().getConstructor(new Class[0]).newInstance(new Object[0]);
                    if (newInstance instanceof Fragment) {
                        ((Fragment) newInstance).setArguments(fbVar.getExtras());
                    } else if (newInstance instanceof android.support.v4.app.Fragment) {
                        ((android.support.v4.app.Fragment) newInstance).setArguments(fbVar.getExtras());
                    }
                    return newInstance;
                } catch (Exception e) {
                    mW.p("ARouter::", "Fetch fragment instance error, " + gk.a(e.getStackTrace()));
                }
            default:
                return null;
        }
    }
}
