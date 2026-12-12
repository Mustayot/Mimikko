/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.clo
 * 原始类名 : SkinCompatManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/clo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Application;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.AsyncTask;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.SparseArray;
import java.util.ArrayList;
import java.util.List;

/* compiled from: SkinCompatManager.java */
/* loaded from: classes3.dex */
public class SkinCompatManager extends SkinObservable {
    public static final int egg = -1;
    public static final int egh = 0;
    public static final int egi = 1;
    public static final int egj = 2;
    private static volatile clo egk;
    private final Context mAppContext;
    private final Object mLock = new Object();
    private boolean mLoading = false;
    private List<skin.support.app.e> egl = new ArrayList();
    private List<skin.support.app.e> egm = new ArrayList();
    private SparseArray<c> egn = new SparseArray<>();
    private boolean ego = true;
    private boolean egp = false;
    private boolean egq = true;

    /* compiled from: SkinCompatManager.java */
    public interface ArchTaskExecutor {
        void onFailed(String str);

        void onStart();

        void onSuccess();
    }

    /* compiled from: SkinCompatManager.java */
    public interface DefaultTaskExecutor {
        String az(Context context, String str);

        int getType();

        String h(Context context, String str, int i);

        ColorStateList i(Context context, String str, int i);

        ColorStateList j(Context context, String str, int i);

        Drawable k(Context context, String str, int i);
    }

    public static clo hN(Context context) {
        if (egk == null) {
            synchronized (clo.class) {
                if (egk == null) {
                    egk = new SkinCompatManager(context);
                }
            }
        }
        cmp.init(context);
        return egk;
    }

    public static clo bbb() {
        return egk;
    }

    public static clo g(Application application) {
        hN(application);
        skin.support.app.a.h(application);
        return egk;
    }

    private clo(Context context) {
        this.mAppContext = context.getApplicationContext();
        bbc();
    }

    private void bbc() {
        this.egn.put(-1, new SkinNoneLoader());
        this.egn.put(0, new SkinAssetsLoader());
        this.egn.put(1, new SkinBuildInLoader());
        this.egn.put(2, new SkinPrefixBuildInLoader());
    }

    public Context getContext() {
        return this.mAppContext;
    }

    public clo a(c cVar) {
        this.egn.put(cVar.getType(), cVar);
        return this;
    }

    public SparseArray<c> bbd() {
        return this.egn;
    }

    public clo a(skin.support.app.e eVar) {
        this.egl.add(eVar);
        return this;
    }

    public List<skin.support.app.e> bbe() {
        return this.egl;
    }

    public clo b(skin.support.app.e eVar) {
        this.egm.add(eVar);
        return this;
    }

    public List<skin.support.app.e> bbf() {
        return this.egm;
    }

    @Deprecated
    public String bbg() {
        return cmp.bcm().bcn();
    }

    public void aCc() {
        ag("", -1);
    }

    public clo gR(boolean z) {
        this.ego = z;
        return this;
    }

    public boolean bbh() {
        return this.ego;
    }

    public clo gS(boolean z) {
        this.egp = z;
        return this;
    }

    public boolean bbi() {
        return this.egp;
    }

    public clo gT(boolean z) {
        this.egq = z;
        return this;
    }

    public boolean bbj() {
        return this.egq;
    }

    public AsyncTask bbk() {
        String bcn = cmp.bcm().bcn();
        int bco = cmp.bcm().bco();
        if (TextUtils.isEmpty(bcn) || bco == -1) {
            return null;
        }
        return a(bcn, null, bco);
    }

    public AsyncTask a(b bVar) {
        String bcn = cmp.bcm().bcn();
        int bco = cmp.bcm().bco();
        if (TextUtils.isEmpty(bcn) || bco == -1) {
            return null;
        }
        return a(bcn, bVar, bco);
    }

    @Deprecated
    public AsyncTask pS(String str) {
        return a(str, (b) null);
    }

    @Deprecated
    public AsyncTask a(String str, b bVar) {
        return a(str, bVar, 0);
    }

    public AsyncTask ag(String str, int i) {
        return a(str, null, i);
    }

    public AsyncTask a(String str, b bVar, int i) {
        c cVar = this.egn.get(i);
        if (cVar == null) {
            return null;
        }
        return new R(bVar, cVar).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, str);
    }

    /* compiled from: SkinCompatManager.java */
    private class R extends AsyncTask<String, Void, String> {
        private final b egr;
        private final c egs;

        a(b bVar, @Nullable c cVar) {
            this.egr = bVar;
            this.egs = cVar;
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            if (this.egr != null) {
                this.egr.onStart();
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* renamed from: C, reason: merged with bridge method [inline-methods] */
        public String doInBackground(String... strArr) {
            synchronized (clo.this.mLock) {
                while (clo.this.mLoading) {
                    try {
                        clo.this.mLock.wait();
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
                clo.this.mLoading = true;
            }
            try {
                if (strArr.length == 1) {
                    if (TextUtils.isEmpty(this.egs.az(clo.this.mAppContext, strArr[0]))) {
                        clw.bbK().b(this.egs);
                    }
                    return strArr[0];
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            clw.bbK().reset();
            return null;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* renamed from: pV, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(String str) {
            synchronized (clo.this.mLock) {
                try {
                    if (str != null) {
                        cmp.bcm().qq(str).tp(this.egs.getType()).bcq();
                        clo.this.bcj();
                        if (this.egr != null) {
                            this.egr.onSuccess();
                        }
                    } else {
                        cmp.bcm().qq("").tp(-1).bcq();
                        if (this.egr != null) {
                            this.egr.onFailed("皮肤资源获取失败");
                        }
                    }
                    clo.this.mLoading = false;
                    clo.this.mLock.notifyAll();
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
    }

    public String pT(String str) {
        return this.mAppContext.getPackageManager().getPackageArchiveInfo(str, 1).packageName;
    }

    @Nullable
    public Resources pU(String str) {
        try {
            PackageInfo packageArchiveInfo = this.mAppContext.getPackageManager().getPackageArchiveInfo(str, 0);
            packageArchiveInfo.applicationInfo.sourceDir = str;
            packageArchiveInfo.applicationInfo.publicSourceDir = str;
            Resources resourcesForApplication = this.mAppContext.getPackageManager().getResourcesForApplication(packageArchiveInfo.applicationInfo);
            Resources resources = this.mAppContext.getResources();
            return new Resources(resourcesForApplication.getAssets(), resources.getDisplayMetrics(), resources.getConfiguration());
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
