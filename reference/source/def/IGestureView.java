/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayn
 * 原始类名 : IGestureView
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Rect;
import android.support.annotation.NonNull;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;

/* compiled from: IGestureView.java */
/* loaded from: classes3.dex */
public interface IGestureView {
    void aZ(float f);

    void agG();

    ArrayList<Integer> akk();

    View akp();

    boolean akq();

    View i(@NonNull ViewGroup viewGroup);

    void i(Rect rect);

    boolean isShowing();

    boolean kR();

    void lv(int i);

    void ly(int i);

    void n(int i, boolean z);

    void onHidden();

    void onResume();

    void show(int i);

    boolean z(MotionEvent motionEvent);
}
