/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ask
 * 原始类名 : FenceManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ask.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import com.amap.api.fence.GeoFence;
import com.amap.api.location.AMapLocation;
import java.util.ArrayList;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: FenceManager.java */
/* loaded from: classes3.dex */
public final class FenceManager {
    private Context b;
    Hashtable<PendingIntent, ArrayList<GeoFence>> bGl = new Hashtable<>();

    public ask(Context context) {
        this.b = context;
    }

    private boolean a(PendingIntent pendingIntent, List<String> list) {
        boolean z = false;
        if (this.bGl.isEmpty()) {
            return false;
        }
        if (list != null && !list.isEmpty()) {
            if (!this.bGl.containsKey(pendingIntent)) {
                return false;
            }
            Iterator<GeoFence> it = this.bGl.get(pendingIntent).iterator();
            while (it != null && it.hasNext()) {
                GeoFence next = it.next();
                if (list.contains(next.fx()) || d(next)) {
                    it.remove();
                    z = true;
                }
            }
        }
        return z;
    }

    private static boolean d(GeoFence geoFence) {
        return geoFence.getExpiration() != -1 && geoFence.getExpiration() <= asf.b();
    }

    public final boolean a(GeoFence geoFence, PendingIntent pendingIntent) {
        ArrayList<GeoFence> arrayList;
        if (pendingIntent == null || geoFence == null || TextUtils.isEmpty(geoFence.fx()) || geoFence.getRadius() < 100.0f || geoFence.getRadius() > 10000.0f || geoFence.fE() == 0 || geoFence.fE() > 7) {
            return false;
        }
        Iterator<Map.Entry<PendingIntent, ArrayList<GeoFence>>> it = this.bGl.entrySet().iterator();
        int i = 0;
        while (it != null && it.hasNext()) {
            i += it.next().getValue().size();
        }
        if (i > 20) {
            return false;
        }
        if (this.bGl.isEmpty()) {
            arrayList = new ArrayList<>();
        } else {
            arrayList = this.bGl.get(pendingIntent);
            GeoFence geoFence2 = null;
            Iterator<GeoFence> it2 = arrayList.iterator();
            while (it2.hasNext()) {
                GeoFence next = it2.next();
                if (next.fx().equals(geoFence.fx())) {
                    geoFence2 = next;
                }
            }
            if (geoFence2 != null) {
                arrayList.remove(geoFence2);
            }
        }
        arrayList.add(geoFence);
        this.bGl.put(pendingIntent, arrayList);
        return true;
    }

    public final void b(AMapLocation aMapLocation) {
        if (asf.c(aMapLocation) && !this.bGl.isEmpty()) {
            Iterator<Map.Entry<PendingIntent, ArrayList<GeoFence>>> it = this.bGl.entrySet().iterator();
            while (it != null && it.hasNext()) {
                Map.Entry<PendingIntent, ArrayList<GeoFence>> next = it.next();
                Iterator<GeoFence> it2 = next.getValue().iterator();
                while (it2.hasNext()) {
                    GeoFence next2 = it2.next();
                    if (!d(next2) && asf.b(aMapLocation, next2) && asf.a(next2, 3)) {
                        PendingIntent key = next.getKey();
                        int status = next2.getStatus();
                        Intent intent = new Intent();
                        Bundle bundle = new Bundle();
                        bundle.putString(GeoFence.nK, next2.fx());
                        bundle.putInt("event", status);
                        intent.putExtras(bundle);
                        try {
                            key.send(this.b, 0, intent);
                        } catch (Throwable th) {
                            asj.b(th, "FenceManager", "fcIntent");
                        }
                    }
                }
            }
        }
    }

    public final boolean b(PendingIntent pendingIntent, String str) {
        if (pendingIntent == null || !this.bGl.containsKey(pendingIntent) || TextUtils.isEmpty(str)) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(str);
        return a(pendingIntent, arrayList);
    }
}
