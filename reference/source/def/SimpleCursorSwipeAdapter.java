/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wv
 * 原始类名 : SimpleCursorSwipeAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.database.Cursor;
import android.support.v4.widget.SimpleCursorAdapter;
import android.view.View;
import android.view.ViewGroup;
import com.daimajia.swipe.SwipeLayout;
import com.daimajia.swipe.util.Attributes;
import java.util.List;

/* compiled from: SimpleCursorSwipeAdapter.java */
/* loaded from: classes.dex */
public abstract class SimpleCursorSwipeAdapter extends SimpleCursorAdapter implements SwipeAdapterInterface, xa {
    private ww aPA;

    protected wv(Context context, int i, Cursor cursor, String[] strArr, int[] iArr, int i2) {
        super(context, i, cursor, strArr, iArr, i2);
        this.aPA = new SwipeItemAdapterMangerImpl(this);
    }

    protected wv(Context context, int i, Cursor cursor, String[] strArr, int[] iArr) {
        super(context, i, cursor, strArr, iArr);
        this.aPA = new SwipeItemAdapterMangerImpl(this);
    }

    @Override // android.support.v4.widget.CursorAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        boolean z = view == null;
        View view2 = super.getView(i, view, viewGroup);
        if (z) {
            this.aPA.f(view2, i);
        } else {
            this.aPA.g(view2, i);
        }
        return view2;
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
