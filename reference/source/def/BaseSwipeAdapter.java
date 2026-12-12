/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ws
 * 原始类名 : BaseSwipeAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ws.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import com.daimajia.swipe.SwipeLayout;
import com.daimajia.swipe.util.Attributes;
import java.util.List;

/* compiled from: BaseSwipeAdapter.java */
/* loaded from: classes.dex */
public abstract class BaseSwipeAdapter extends BaseAdapter implements SwipeAdapterInterface, xa {
    protected ww aPA = new SwipeItemAdapterMangerImpl(this);

    public abstract View a(int i, ViewGroup viewGroup);

    public abstract void d(int i, View view);

    @Override // def.wz
    public abstract int ew(int i);

    @Override // android.widget.Adapter
    public final View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = a(i, viewGroup);
            this.aPA.f(view, i);
        } else {
            this.aPA.g(view, i);
        }
        d(i, view);
        return view;
    }

    @Override // def.xa
    public void et(int i) {
        this.aPA.et(i);
    }

    @Override // def.xa
    public void eu(int i) {
        this.aPA.eu(i);
    }

    @Override // def.xa
    public void n(SwipeLayout swipeLayout) {
        this.aPA.n(swipeLayout);
    }

    @Override // def.xa
    public void Gc() {
        this.aPA.Gc();
    }

    @Override // def.xa
    public List<Integer> Gd() {
        return this.aPA.Gd();
    }

    @Override // def.xa
    public List<SwipeLayout> Ge() {
        return this.aPA.Ge();
    }

    @Override // def.xa
    public void o(SwipeLayout swipeLayout) {
        this.aPA.o(swipeLayout);
    }

    @Override // def.xa
    public boolean ev(int i) {
        return this.aPA.ev(i);
    }

    @Override // def.xa
    public Attributes.Mode Gf() {
        return this.aPA.Gf();
    }

    @Override // def.xa
    public void a(Attributes.Mode mode) {
        this.aPA.a(mode);
    }
}
