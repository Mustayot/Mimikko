/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayi
 * 原始类名 : GestureLayer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Rect;
import android.support.annotation.NonNull;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.launcher3.customization.gesture.core.GestureDrawerLayout;
import com.mimikko.mimikkoui.launcher3.views.DrawerLayout;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: GestureLayer.java */
/* loaded from: classes3.dex */
public class GestureLayer implements DrawerLayout.c, aym {
    private static final String TAG = "GestureLayer";
    private com.mimikko.mimikkoui.launcher3.customization.a ckN;
    private GestureDrawerLayout coc;
    private ArrayList<ayn> cod = new ArrayList<>();
    private ayo coe;
    private ayn cof;
    private Context mContext;

    @Override // com.mimikko.mimikkoui.launcher3.views.DrawerLayout.c
    public void onDrawerStateChanged(int i) {
    }

    public ayi(com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        this.ckN = aVar;
        this.mContext = aVar.getActivity();
    }

    public ViewGroup bo(View view) {
        this.coc = new GestureDrawerLayout(this.ckN.getActivity());
        this.coc.addView(view);
        this.coc.a(this, this, this.ckN);
        akg();
        if (ath.bJv) {
            akf();
        }
        return this.coc;
    }

    public void i(Rect rect) {
        Iterator<ayn> it = this.cod.iterator();
        while (it.hasNext()) {
            it.next().i(rect);
        }
    }

    public boolean onBackPressed() {
        ayn aki = aki();
        if (aki == null) {
            return false;
        }
        if (aki.kR()) {
            return true;
        }
        r(aki.akp(), aki.akk().get(0).intValue());
        return true;
    }

    private void akf() {
        ayl ei = ayl.ei(this.mContext);
        View i = ei.i(this.coc);
        if (i == null) {
            return;
        }
        this.cof = ei;
        i.setTag(ei);
        ei.lv(0);
        this.coc.s(i, 0);
        this.cod.add(ei);
    }

    private void akg() {
        int d = com.mimikko.common.utils.h.d(this.mContext, com.mimikko.common.settings.b.bLe, 1);
        if (this.coe == null || this.coe.akE() != d) {
            bhr.ix("mayRegisterQuickMenu");
            if (this.coe != null) {
                View akp = this.coe.akp();
                if (this.coe.isShowing()) {
                    com.mimikko.common.utils.eventbus.a.XT().h(atf.bIo, (Object) true);
                }
                if (akp != null) {
                    this.coc.removeView(akp);
                }
                this.cod.remove(this.coe);
            }
            this.coe = d == 1 ? com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.d.alk() : com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.d.akA();
            View i = this.coe.i(this.coc);
            if (i == null) {
                return;
            }
            this.coe.lv(3);
            this.coe.lv(2);
            i.setTag(this.coe);
            View akp2 = this.cof != null ? this.cof.akp() : null;
            int indexOfChild = akp2 != null ? this.coc.indexOfChild(akp2) : -1;
            if (indexOfChild > 0) {
                this.coc.addView(i, indexOfChild);
            } else {
                this.coc.addView(i);
            }
            this.cod.add(this.coe);
            bhr.end("mayRegisterQuickMenu");
        }
    }

    @Override // def.aym
    public boolean akh() {
        return aki() != null;
    }

    @Override // com.mimikko.mimikkoui.launcher3.views.DrawerLayout.c
    public void onDrawerSlide(@NonNull View view, float f) {
        if (view.getTag() == null || !(view.getTag() instanceof IGestureView)) {
            return;
        }
        ((ayn) view.getTag()).aZ(f);
    }

    @Override // def.aym
    public void q(@NonNull View view, int i) {
        if (view.getTag() == null || !(view.getTag() instanceof IGestureView)) {
            return;
        }
        ((ayn) view.getTag()).show(i);
    }

    @Override // com.mimikko.mimikkoui.launcher3.views.DrawerLayout.c
    public void onDrawerOpened(@NonNull View view) {
        if (view.getTag() == null || !(view.getTag() instanceof IGestureView)) {
            return;
        }
        ((ayn) view.getTag()).agG();
    }

    @Override // def.aym
    public void r(@NonNull View view, int i) {
        if (view.getTag() == null || !(view.getTag() instanceof IGestureView)) {
            return;
        }
        ((ayn) view.getTag()).ly(i);
    }

    @Override // com.mimikko.mimikkoui.launcher3.views.DrawerLayout.c
    public void onDrawerClosed(@NonNull View view) {
        if (view.getTag() == null || !(view.getTag() instanceof IGestureView)) {
            return;
        }
        ((ayn) view.getTag()).onHidden();
    }

    @Override // def.aym
    public ayn lr(int i) {
        Iterator<ayn> it = this.cod.iterator();
        while (it.hasNext()) {
            ayn next = it.next();
            if (next.akk().contains(Integer.valueOf(i))) {
                return next;
            }
        }
        return null;
    }

    public void onResume() {
        akg();
        Iterator<ayn> it = this.cod.iterator();
        while (it.hasNext()) {
            it.next().onResume();
        }
    }

    public boolean dL(boolean z) {
        ayn aki = aki();
        if (aki == null) {
            return false;
        }
        aki.n(aki.akk().get(0).intValue(), z);
        return true;
    }

    @Override // def.aym
    public ayn aki() {
        Iterator<ayn> it = this.cod.iterator();
        while (it.hasNext()) {
            ayn next = it.next();
            if (next.isShowing()) {
                return next;
            }
        }
        return null;
    }

    @Override // def.aym
    public boolean akj() {
        return this.ckN.jL() || this.ckN.aix();
    }
}
