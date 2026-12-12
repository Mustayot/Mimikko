/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bel
 * 原始类名 : ServantTeaseReceiverManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bel.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.servant_service.IServantService;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.mimikko.mimikkoui.servant_service.ServantRecord;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* compiled from: ServantTeaseReceiverManager.java */
/* loaded from: classes.dex */
public class ServantTeaseReceiverManager {
    private static bel cKU;
    private Set<bek> cKV = new HashSet();
    private boolean cKW = false;
    private IServantService cKX;
    private Context mContext;

    public static bel ft(Context context) {
        if (cKU == null) {
            synchronized (bel.class) {
                if (cKU == null) {
                    cKU = new ServantTeaseReceiverManager(context);
                }
            }
        }
        return cKU;
    }

    private bel(Context context) {
        this.mContext = context.getApplicationContext();
    }

    public void a(@NonNull bek bekVar) {
        if (this.cKV.contains(bekVar)) {
            return;
        }
        this.cKV.add(bekVar);
        if (this.cKW) {
            return;
        }
        this.cKW = true;
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    public void b(@NonNull bek bekVar) {
        this.cKV.remove(bekVar);
        if (this.cKV.isEmpty()) {
            this.cKW = false;
            com.mimikko.common.utils.eventbus.a.XT().aq(this);
        }
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIs, XW = EventThread.MAIN_THREAD)
    public void hI(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        Iterator<bek> it = this.cKV.iterator();
        while (it.hasNext()) {
            it.next().hH(str);
        }
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIr, XW = EventThread.MAIN_THREAD)
    public void d(ServantOrder servantOrder) {
        if (servantOrder == null || TextUtils.isEmpty(servantOrder.getActionName()) || beo.hN(servantOrder.getActionName())) {
            return;
        }
        String soundStr = servantOrder.getSoundStr();
        if (TextUtils.isEmpty(soundStr) || !servantOrder.isSoundExist()) {
            bjm.d("notifyServantTease invalide sound " + soundStr);
            return;
        }
        aa(servantOrder.getServantId(), servantOrder.getSoundStr());
        Iterator<bek> it = this.cKV.iterator();
        while (it.hasNext()) {
            it.next().c(servantOrder);
        }
    }

    private void aa(String str, String str2) {
        if (asp() != null) {
            asp().saveServantRecords(this.mContext, new ServantRecord(str, System.currentTimeMillis(), str2));
        }
    }

    public IServantService asp() {
        if (this.cKX == null) {
            this.cKX = (IServantService) bhj.ac(IServantService.class);
        }
        return this.cKX;
    }
}
