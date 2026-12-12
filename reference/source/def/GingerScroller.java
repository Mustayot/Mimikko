/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bdh
 * 原始类名 : GingerScroller
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bdh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.content.Context;
import android.widget.OverScroller;

/* compiled from: GingerScroller.java */
@TargetApi(9)
/* loaded from: classes3.dex */
public class GingerScroller extends ScrollerProxy {
    protected final OverScroller mScroller;

    public bdh(Context context) {
        this.mScroller = new OverScroller(context);
    }

    @Override // def.bdk
    public boolean computeScrollOffset() {
        return this.mScroller.computeScrollOffset();
    }

    @Override // def.bdk
    public void fling(int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9, int i10) {
        this.mScroller.fling(i, i2, i3, i4, i5, i6, i7, i8, i9, i10);
    }

    @Override // def.bdk
    public void forceFinished(boolean z) {
        this.mScroller.forceFinished(z);
    }

    @Override // def.bdk
    public boolean isFinished() {
        return this.mScroller.isFinished();
    }

    @Override // def.bdk
    public int getCurrX() {
        return this.mScroller.getCurrX();
    }

    @Override // def.bdk
    public int getCurrY() {
        return this.mScroller.getCurrY();
    }
}
