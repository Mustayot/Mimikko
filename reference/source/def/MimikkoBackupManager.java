/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axn
 * 原始类名 : MimikkoBackupManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.net.Uri;
import android.os.AsyncTask;
import android.support.v4.content.FileProvider;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/* compiled from: MimikkoBackupManager.java */
/* loaded from: classes3.dex */
public class MimikkoBackupManager {
    public static final String MIME_TYPE = "application/vnd.mimikko.backup";
    private static final String TAG = "MimikkoBackupManagerJav";
    public static final String ceJ = "shed";
    public static final String[] ceK = {aux.bSe};
    static final String ceL = "mimikko_note.db";
    static final String ceM = "mimikko_sp_note.xml";
    public axl ceN;

    public axn(Context context, Uri uri) {
        this.ceN = new BackupImpl(context, uri);
        agr();
        ags();
        agt();
        agu();
    }

    private void agr() {
        this.ceN.fO("schedule");
        this.ceN.fO(com.android.launcher3.ai.Cw);
        this.ceN.fO(com.mimikko.mimikkoui.weather_widget_feature.c.cZI);
    }

    private void ags() {
        this.ceN.fP("mimikko_sp.xml");
        this.ceN.fP("mimikko_user_sp.xml");
        this.ceN.fP("mimikko_launcher_setting_sp.xml");
    }

    private void agt() {
        this.ceN.fQ("mimikko_wallpaper.xml");
    }

    private void agu() {
        this.ceN.fR("mimikko_note.db");
        this.ceN.fR(ceM);
    }

    public axl agv() {
        return this.ceN;
    }

    public Boolean b(String str, Uri uri, int i) {
        return Boolean.valueOf(this.ceN.a(str, uri, i));
    }

    public Boolean kL(int i) {
        return Boolean.valueOf(this.ceN.kK(i));
    }

    public axm agw() {
        return this.ceN.ceB;
    }

    public Uri agx() {
        return this.ceN.getUri();
    }

    public boolean dM(Context context) {
        Uri agx = agx();
        if (agx == null) {
            return false;
        }
        return h(context, agx);
    }

    private boolean h(Context context, Uri uri) {
        try {
            if (bgv.A(uri)) {
                context.getContentResolver().delete(uri, null, null);
                return true;
            }
            File file = new File(bgv.k(context, uri));
            if (file.exists() && file.isFile()) {
                return file.delete();
            }
            return false;
        } catch (Exception e) {
            bgl.e(TAG, "deleteUri " + e);
            return false;
        }
    }

    public static File agy() {
        File file = new File(bgw.asm(), ati.bJF);
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    public static List<axn> dN(Context context) {
        ArrayList arrayList = new ArrayList();
        for (File file : agy().listFiles()) {
            if (ceJ.equals(bgw.hv(file.getName()))) {
                arrayList.add(i(context, FileProvider.getUriForFile(context, bgp.V(context, ayc.APPLICATION_ID) + ".provider", file)));
            }
        }
        return arrayList;
    }

    public static axn i(Context context, Uri uri) {
        return new MimikkoBackupManager(context, uri);
    }

    public static axn F(Context context, String str) {
        return new MimikkoBackupManager(context, Uri.parse(str));
    }

    /* compiled from: MimikkoBackupManager.java */
    public static class R {
        axm ceB;
        axn ceO;
        InterfaceC0140a ceP;

        /* compiled from: MimikkoBackupManager.java */
        /* renamed from: def.axn$a$a, reason: collision with other inner class name */
        public interface InterfaceC0140a {
            void adT();
        }

        public axm ago() {
            return this.ceB;
        }

        public InterfaceC0140a agz() {
            return this.ceP;
        }

        public void a(InterfaceC0140a interfaceC0140a) {
            this.ceP = interfaceC0140a;
        }

        public a(axn axnVar) {
            this.ceO = axnVar;
        }

        public void aeY() {
            new ArchTaskExecutor().execute(new Void[0]);
        }

        /* compiled from: MimikkoBackupManager.java */
        class ArchTaskExecutor extends AsyncTask<Void, Void, axm> {
            b() {
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.os.AsyncTask
            /* renamed from: d, reason: merged with bridge method [inline-methods] */
            public axm doInBackground(Void... voidArr) {
                return a.this.ceO.ceN.ago();
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.os.AsyncTask
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onPostExecute(axm axmVar) {
                a.this.ceB = axmVar;
                if (a.this.ceP != null) {
                    a.this.ceP.adT();
                }
            }
        }
    }
}
