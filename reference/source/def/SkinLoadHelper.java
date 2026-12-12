/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.biz
 * 原始类名 : SkinLoadHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/biz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import def.SkinCompatManager;
import DoubleSupplier.reactivex.annotations.SchedulerSupport;
import java.util.concurrent.Executor;
import java.util.concurrent.ThreadPoolExecutor;

/* compiled from: SkinLoadHelper.java */
/* loaded from: classes3.dex */
public class SkinLoadHelper implements ISkinLoad {
    private static final String TAG = "SkinLoadHelper";
    private static biz cXw;
    private static bjb cXx;
    private static bjc cXy;

    private biz() {
        cXx = bjb.avj();
        cXy = bjc.avk();
    }

    public static biz auV() {
        if (cXw == null) {
            synchronized (biz.class) {
                if (cXw == null) {
                    cXw = new SkinLoadHelper();
                }
            }
        }
        return cXw;
    }

    @Override // def.bjd
    public void gz(Context context) {
        if (!cXx.avd()) {
            clo.bbb().aCc();
        } else if (cXx.avg()) {
            cXy.gF(context);
            clo.bbb().aCc();
        }
    }

    @Override // def.bjd
    public void a(Context context, String str, bji bjiVar) {
        a(context, str, 0, bjiVar);
    }

    @Override // def.bjd
    public void b(Context context, String str, bji bjiVar) {
        a(context, str, 2, bjiVar);
    }

    @Override // def.bjd
    public void c(Context context, String str, bji bjiVar) {
        a(context, str, 100, bjiVar);
    }

    @Override // def.bjd
    public void a(final Context context, int i, int i2, int i3, String str, final bji bjiVar) {
        if (cXx.b(i, i3, i2, 5, str)) {
            cXx.a(context, new SkinImageLoaderListener() { // from class: def.biz.1
                @Override // def.bjh
                public void H(Bitmap bitmap) {
                    biz.cXy.gF(context);
                    biz.this.c(context, SchedulerSupport.CUSTOM, bjiVar);
                }

                @Override // def.bjh
                public void iA(String str2) {
                    biz.this.gz(context);
                }
            });
        }
    }

    @Override // def.bjd
    public void a(Context context, int i, int i2, int i3, String str, Bitmap bitmap, bji bjiVar) {
        if (cXx.b(i, i3, i2, 5, str)) {
            cXx.I(cXx.a(context, i2, bitmap));
            cXy.gF(context);
            c(context, SchedulerSupport.CUSTOM, bjiVar);
        }
    }

    private void a(final Context context, String str, int i, final bji bjiVar) {
        ad(clo.bbb().a(str, new SkinCompatManager.b() { // from class: def.biz.2
            @Override // def.clo.b
            public void onStart() {
                if (bjiVar != null) {
                    bjiVar.onStart();
                }
            }

            @Override // def.clo.b
            public void onSuccess() {
                boolean gC = biz.cXx.gC(context);
                bjm.d(biz.TAG, " it is success " + gC);
                if (!gC) {
                    onFailed("未找到本地数据");
                } else if (bjiVar != null) {
                    bjiVar.onSuccess();
                }
            }

            @Override // def.clo.b
            public void onFailed(String str2) {
                bjm.d(biz.TAG, " on skin failed " + str2);
                biz.this.gz(context);
                if (bjiVar != null) {
                    bjiVar.onFailed(str2);
                }
            }
        }, i).getClass());
    }

    private void ad(Class<?> cls) {
        try {
            Object obj = cls.getField("THREAD_POOL_EXECUTOR").get(null);
            if (obj instanceof ThreadPoolExecutor) {
                ((ThreadPoolExecutor) obj).setRejectedExecutionHandler(new ThreadPoolExecutor.DiscardOldestPolicy());
            }
            cls.getMethod("setDefaultExecutor", Executor.class).invoke(cls, obj);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
