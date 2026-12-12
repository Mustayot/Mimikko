/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayk
 * 原始类名 : BaseGestureManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Rect;
import java.util.ArrayList;

/* compiled from: BaseGestureManager.java */
/* loaded from: classes3.dex */
public abstract class BaseGestureManager implements IGestureView {
    protected ArrayList<Integer> cog = new ArrayList<>();

    @Override // def.ayn
    public void aZ(float f) {
    }

    @Override // def.ayn
    public void i(Rect rect) {
    }

    @Override // def.ayn
    public boolean kR() {
        return false;
    }

    @Override // def.ayn
    public void onResume() {
    }

    @Override // def.ayn
    public void lv(int i) {
        this.cog.add(Integer.valueOf(i));
    }

    @Override // def.ayn
    public ArrayList<Integer> akk() {
        return this.cog;
    }

    @Override // def.ayn
    public void show(int i) {
        lw(i);
    }

    protected void lw(int i) {
        if (this.cog == null || this.cog.size() == 0) {
            return;
        }
        this.cog.remove(Integer.valueOf(i));
        this.cog.add(0, Integer.valueOf(i));
    }
}
