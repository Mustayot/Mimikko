/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ev
 * 原始类名 : InterceptorServiceImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ev.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import com.mimikko.servant.utils.ResumeUtils;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/* compiled from: InterceptorServiceImpl.java */
@ff(path = "/arouter/service/interceptor")
/* loaded from: classes3.dex */
public class InterceptorServiceImpl implements InterceptorService {
    private static boolean mn;
    private static final Object mo = new Object();

    @Override // def.fo
    public void a(final fb fbVar, final fg fgVar) {
        if (ex.interceptors != null && ex.interceptors.size() > 0) {
            eI();
            if (!mn) {
                fgVar.j(new HandlerException("Interceptors initialization takes too much time."));
                return;
            } else {
                ew.mu.execute(new Runnable() { // from class: def.ev.1
                    @Override // java.lang.Runnable
                    public void run() {
                        gc gcVar = new CancelableCountDownLatch(ex.interceptors.size());
                        try {
                            ev.a(0, gcVar, fbVar);
                            gcVar.await(fbVar.getTimeout(), TimeUnit.SECONDS);
                            if (gcVar.getCount() > 0) {
                                fgVar.j(new HandlerException("The interceptor processing timed out."));
                            } else if (fbVar.getTag() != null) {
                                fgVar.j(new HandlerException(fbVar.getTag().toString()));
                            } else {
                                fgVar.a(fbVar);
                            }
                        } catch (Exception e) {
                            fgVar.j(e);
                        }
                    }
                });
                return;
            }
        }
        fgVar.a(fbVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void a(final int i, final gc gcVar, final fb fbVar) {
        if (i < ex.interceptors.size()) {
            ex.interceptors.get(i).b(fbVar, new InterceptorCallback() { // from class: def.ev.2
                @Override // def.fg
                public void a(fb fbVar2) {
                    gc.this.countDown();
                    ev.a(i + 1, gc.this, fbVar2);
                }

                @Override // def.fg
                public void j(Throwable th) {
                    fbVar.m(th == null ? new HandlerException("No message.") : th.getMessage());
                    gc.this.cancel();
                }
            });
        }
    }

    @Override // def.fv
    public void init(final Context context) {
        ew.mu.execute(new Runnable() { // from class: def.ev.3
            @Override // java.lang.Runnable
            public void run() {
                if (gi.d(ex.mC)) {
                    Iterator<Map.Entry<Integer, Class<? extends IInterceptor>>> it = ex.mC.entrySet().iterator();
                    while (it.hasNext()) {
                        Class<? extends IInterceptor> value = it.next().getValue();
                        try {
                            fr newInstance = value.getConstructor(new Class[0]).newInstance(new Object[0]);
                            newInstance.init(context);
                            ex.interceptors.add(newInstance);
                        } catch (Exception e) {
                            throw new HandlerException("ARouter::ARouter init interceptor error! name = [" + value.getName() + "], reason = [" + e.getMessage() + "]");
                        }
                    }
                    boolean unused = ev.mn = true;
                    ga.mW.n("ARouter::", "ARouter interceptors init over.");
                    synchronized (ev.mo) {
                        ev.mo.notifyAll();
                    }
                }
            }
        });
    }

    private static void eI() {
        synchronized (mo) {
            while (!mn) {
                try {
                    mo.wait(ResumeUtils.dka);
                } catch (InterruptedException e) {
                    throw new HandlerException("ARouter::Interceptor init cost too much time error! reason = [" + e.getMessage() + "]");
                }
            }
        }
    }
}
