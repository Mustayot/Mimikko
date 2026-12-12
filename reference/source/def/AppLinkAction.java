/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atp
 * 原始类名 : AppLinkAction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.util.LruCache;
import android.widget.Toast;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.util.ArrayList;
import java.util.List;

/* compiled from: AppLinkAction.java */
/* loaded from: classes3.dex */
public class AppLinkAction implements IAction {
    public static final String bKk = "/";
    public static final String bKl = "://";
    public static final int bKm = 66;
    public static final String nA = "$$MRouter$$Autowired";
    private Context mContext;
    private String bKn = com.alipay.sdk.cons.b.a;
    private String mHost = "mimikko.cn";
    private LruCache<String, atw> ml = new LruCache<>(66);
    private List<String> mm = new ArrayList();
    private boolean bmv = false;

    @Override // def.atq
    public void fi() {
    }

    @Override // def.atq
    public void b(@NonNull Application application) {
        this.mContext = application;
    }

    @Override // def.atq
    public void fg() {
        this.bmv = true;
    }

    @Override // def.atq
    public void e(@NonNull att attVar) {
        String str;
        Context context = attVar.mContext != null ? attVar.mContext : this.mContext;
        if (attVar.mPath.startsWith(bKk)) {
            str = this.bKn + bKl + this.mHost + attVar.mPath;
        } else {
            str = attVar.mPath;
        }
        ats atsVar = attVar.bKr;
        Intent ab = bhj.ab(context, str);
        if (atsVar != null) {
            atsVar.a(attVar);
        }
        boolean z = true;
        if (ab != null) {
            try {
                ab.putExtras(attVar.mBundle);
                if (context instanceof Activity) {
                    ((Activity) context).startActivityForResult(ab, attVar.mRequestCode);
                    if (attVar.mEnterAnim != 0 || attVar.bKt != 0) {
                        ((Activity) context).overridePendingTransition(attVar.mEnterAnim, attVar.bKt);
                    }
                } else {
                    ab.addFlags(CommonNetImpl.FLAG_AUTH);
                    context.startActivity(ab);
                }
                if (atsVar != null) {
                    atsVar.c(attVar);
                }
            } catch (Exception unused) {
            }
            if (!z && atsVar != null) {
                atsVar.b(attVar);
            }
            if (z && this.bmv) {
                Toast.makeText(context, "目标路径" + attVar.mPath + "不存在", 0).show();
                return;
            }
        }
        z = false;
        if (!z) {
            atsVar.b(attVar);
        }
        if (z) {
        }
    }

    @Override // def.atq
    public void inject(Object obj) {
        String name = obj.getClass().getName();
        if (this.mm.contains(name)) {
            return;
        }
        try {
            atw atwVar = this.ml.get(name);
            if (atwVar == null) {
                atwVar = (atw) Class.forName(obj.getClass().getName() + nA).getConstructor(new Class[0]).newInstance(new Object[0]);
            }
            atwVar.inject(obj);
            this.ml.put(name, atwVar);
        } catch (Exception unused) {
            this.mm.add(name);
        }
    }
}
