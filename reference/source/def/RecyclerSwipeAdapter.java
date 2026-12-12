/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wu
 * 原始类名 : RecyclerSwipeAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.RecyclerView.ViewHolder;
import android.view.ViewGroup;
import com.daimajia.swipe.SwipeLayout;
import com.daimajia.swipe.util.Attributes;
import java.util.List;

/* compiled from: RecyclerSwipeAdapter.java */
/* loaded from: classes.dex */
public abstract class RecyclerSwipeAdapter<VH extends RecyclerView.ViewHolder> extends RecyclerView.Adapter<VH> implements SwipeAdapterInterface, xa {
    public wy aPB = new SwipeItemRecyclerMangerImpl(this);

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public abstract void onBindViewHolder(VH vh, int i);

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public abstract VH onCreateViewHolder(ViewGroup viewGroup, int i);

    @Override // def.xa
    public void et(int i) {
        this.aPB.et(i);
    }

    @Override // def.xa
    public void eu(int i) {
        this.aPB.eu(i);
    }

    @Override // def.xa
    public void n(SwipeLayout swipeLayout) {
        this.aPB.n(swipeLayout);
    }

    @Override // def.xa
    public void Gc() {
        this.aPB.Gc();
    }

    @Override // def.xa
    public List<Integer> Gd() {
        return this.aPB.Gd();
    }

    @Override // def.xa
    public List<SwipeLayout> Ge() {
        return this.aPB.Ge();
    }

    @Override // def.xa
    public void o(SwipeLayout swipeLayout) {
        this.aPB.o(swipeLayout);
    }

    @Override // def.xa
    public boolean ev(int i) {
        return this.aPB.ev(i);
    }

    @Override // def.xa
    public Attributes.Mode Gf() {
        return this.aPB.Gf();
    }

    @Override // def.xa
    public void a(Attributes.Mode mode) {
        this.aPB.a(mode);
    }
}
