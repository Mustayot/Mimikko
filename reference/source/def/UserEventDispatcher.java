/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.he
 * 原始类名 : UserEventDispatcher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/he.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.support.annotation.Nullable;
import android.util.Log;
import android.view.View;
import android.view.ViewParent;
import com.android.launcher3.ba;
import com.android.launcher3.m;
import def.LauncherLogProto;
import java.util.Locale;
import java.util.UUID;

/* compiled from: UserEventDispatcher.java */
/* loaded from: classes3.dex */
public class UserEventDispatcher {
    private static final String TAG = "UserEvent";
    private static final int acv = 5;
    private static final boolean acw = false;
    private static final String acx = "uuid";
    private long acA;
    private boolean acB;
    private boolean acC;
    private String acD;
    private long acy;
    private long acz;

    /* compiled from: UserEventDispatcher.java */
    public interface R {
        void a(View view, com.android.launcher3.aa aaVar, hl.f fVar, hl.f fVar2);
    }

    public static he a(Context context, boolean z, boolean z2) {
        SharedPreferences af = com.android.launcher3.bf.af(context);
        String string = af.getString("uuid", null);
        if (string == null) {
            string = UUID.randomUUID().toString();
            af.edit().putString("uuid", string).apply();
        }
        he heVar = (he) com.android.launcher3.bf.a(he.class, context.getApplicationContext(), ba.q.user_event_dispatcher_class);
        heVar.acC = z;
        heVar.acB = z2;
        heVar.acD = string;
        return heVar;
    }

    public static a Q(@Nullable View view) {
        if (view == null) {
            return null;
        }
        ViewParent parent = view.getParent();
        int i = 5;
        while (parent != null) {
            int i2 = i - 1;
            if (i <= 0) {
                break;
            }
            if (parent instanceof R) {
                return (a) parent;
            }
            parent = parent.getParent();
            i = i2;
        }
        return null;
    }

    protected boolean a(hl.e eVar, @Nullable View view) {
        a Q = Q(view);
        if (view == null || !(view.getTag() instanceof com.android.launcher3.aa) || Q == null) {
            return false;
        }
        Q.a(view, (com.android.launcher3.aa) view.getTag(), eVar.alx[0], eVar.alx[1]);
        return true;
    }

    public void a(View view, Intent intent) {
        hl.e a2 = hd.a(hd.bs(0), hd.O(view), hd.bo(3));
        if (a(a2, view)) {
            a(a2.alx[0], intent);
        }
        a(a2, intent);
    }

    protected void a(hl.f fVar, Intent intent) {
        fVar.alK = intent.hashCode();
        ComponentName component = intent.getComponent();
        if (component != null) {
            fVar.alI = (this.acD + component.getPackageName()).hashCode();
            fVar.alJ = (this.acD + component.flattenToString()).hashCode();
        }
    }

    public void a(View view, PendingIntent pendingIntent) {
        hl.e a2 = hd.a(hd.bs(0), hd.O(view), hd.bo(3));
        if (a(a2, view)) {
            a2.alx[0].alI = (this.acD + pendingIntent.getCreatorPackage()).hashCode();
        }
        a(a2, (Intent) null);
    }

    public void P(int i, int i2) {
        f(i, i2, 0);
    }

    public void f(int i, int i2, int i3) {
        hl.e a2 = hd.a(hd.br(i), hd.bp(i2));
        a2.alx[0].alG = i3;
        a(a2, (Intent) null);
    }

    public void b(int i, View view, int i2) {
        hl.e a2 = hd.a(hd.br(i), hd.O(view), hd.bo(3));
        if (a(a2, view)) {
            a2.alx[0].type = 3;
            a2.alx[0].containerType = i2;
        }
        a(a2, (Intent) null);
    }

    public void Q(int i, int i2) {
        a(i, i2, (View) null);
    }

    public void a(int i, int i2, @Nullable View view) {
        hl.e a2;
        if (view == null) {
            a2 = hd.a(hd.bs(i), hd.bo(2));
        } else {
            a2 = hd.a(hd.bs(i), hd.bo(2), hd.bo(3));
        }
        a2.alx[0].controlType = i2;
        a(a2, view);
        a(a2, (Intent) null);
    }

    public void c(hl.f fVar) {
        hl.e a2 = hd.a(hd.bs(0), fVar);
        a2.alw.akI = true;
        a(a2, (Intent) null);
    }

    public void g(int i, int i2, int i3) {
        c(i, i2, i3, 0);
    }

    public void c(int i, int i2, int i3, int i4) {
        hl.e a2 = hd.a(hd.bs(i), hd.bp(i3));
        a2.alw.akG = i2;
        a2.alx[0].alG = i4;
        a(a2, (Intent) null);
    }

    public void h(int i, int i2, int i3) {
        hl.f bo = hd.bo(1);
        bo.ze = i3;
        hl.e a2 = hd.a(hd.bs(i), bo);
        a2.alw.akG = i2;
        a(a2, (Intent) null);
    }

    public void R(View view) {
        a Q = Q(view);
        if (view == null || !(view.getTag() instanceof com.android.launcher3.aa)) {
            return;
        }
        com.android.launcher3.aa aaVar = (com.android.launcher3.aa) view.getTag();
        hl.e a2 = hd.a(hd.bs(1), hd.k(aaVar), hd.bo(3));
        if (Q != null) {
            Q.a(view, aaVar, a2.alx[0], a2.alx[1]);
        }
        a(a2, (Intent) null);
        rg();
    }

    public void rf() {
        a(hd.a(hd.bs(2), hd.bp(1), hd.bp(6)), (Intent) null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void a(m.a aVar, View view) {
        hl.e a2 = hd.a(hd.bs(2), hd.k(aVar.wm), hd.bo(3));
        a2.aly = new LauncherLogProto.f[]{hd.k(aVar.wm), hd.P(view)};
        aVar.wn.a((View) null, aVar.wm, a2.alx[0], a2.alx[1]);
        if (view instanceof R) {
            ((a) view).a(null, aVar.wl, a2.aly[0], a2.aly[1]);
        }
        a2.alz = SystemClock.uptimeMillis() - this.acA;
        a(a2, (Intent) null);
    }

    public final void rg() {
        this.acy = SystemClock.uptimeMillis();
    }

    public final void rh() {
        this.acz = SystemClock.uptimeMillis();
        this.acy = SystemClock.uptimeMillis();
    }

    public final void ri() {
        this.acA = SystemClock.uptimeMillis();
    }

    public void a(hl.e eVar, Intent intent) {
        eVar.alD = this.acC;
        eVar.alC = this.acB;
        eVar.alA = SystemClock.uptimeMillis() - this.acy;
        eVar.alB = SystemClock.uptimeMillis() - this.acz;
        if (acw) {
            String str = "action:" + hd.a(eVar.alw);
            if (eVar.alx != null && eVar.alx.length > 0) {
                str = str + "\n Source " + a(eVar.alx);
            }
            if (eVar.aly != null && eVar.aly.length > 0) {
                str = str + "\n Destination " + a(eVar.aly);
            }
            Log.d("UserEvent", ((str + String.format(Locale.US, "\n Elapsed container %d ms session %d ms action %d ms", Long.valueOf(eVar.alA), Long.valueOf(eVar.alB), Long.valueOf(eVar.alz))) + "\n isInLandscapeMode " + eVar.alD) + "\n isInMultiWindowMode " + eVar.alC);
        }
    }

    private static String a(hl.f[] fVarArr) {
        String str = "child:" + hd.a(fVarArr[0]);
        for (int i = 1; i < fVarArr.length; i++) {
            str = str + "\tparent:" + hd.a(fVarArr[i]);
        }
        return str;
    }
}
