/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.wy
 * 原始类名 : SwipeItemRecyclerMangerImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/wy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.daimajia.swipe.SwipeLayout;
import def.SwipeItemMangerImpl;

/* compiled from: SwipeItemRecyclerMangerImpl.java */
/* loaded from: classes.dex */
public class SwipeItemRecyclerMangerImpl extends SwipeItemMangerImpl {
    protected RecyclerView.Adapter mAdapter;

    @Override // def.wx
    public void f(View view, int i) {
    }

    @Override // def.wx
    public void g(View view, int i) {
    }

    public wy(RecyclerView.Adapter adapter) {
        super(adapter);
        this.mAdapter = adapter;
    }

    @Override // def.wx
    public void h(View view, int i) {
        int ex = ex(i);
        wx.a aVar = new SwipeItemMangerImpl.a(i);
        SwipeLayout swipeLayout = (SwipeLayout) view.findViewById(ex);
        if (swipeLayout == null) {
            throw new IllegalStateException("can not find SwipeLayout in target view");
        }
        if (swipeLayout.getTag(ex) == null) {
            wx.b bVar = new SwipeItemMangerImpl.b(i);
            swipeLayout.a(bVar);
            swipeLayout.a(aVar);
            swipeLayout.setTag(ex, new SwipeItemMangerImpl.c(i, bVar, aVar));
            this.aPG.add(swipeLayout);
            return;
        }
        wx.c cVar = (wx.c) swipeLayout.getTag(ex);
        cVar.aPL.setPosition(i);
        cVar.aPK.setPosition(i);
        cVar.position = i;
    }
}
