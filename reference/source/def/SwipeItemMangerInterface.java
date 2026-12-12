/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xa
 * 原始类名 : SwipeItemMangerInterface
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.daimajia.swipe.SwipeLayout;
import com.daimajia.swipe.util.Attributes;
import java.util.List;

/* compiled from: SwipeItemMangerInterface.java */
/* loaded from: classes.dex */
public interface SwipeItemMangerInterface {
    void Gc();

    List<Integer> Gd();

    List<SwipeLayout> Ge();

    Attributes.Mode Gf();

    void a(Attributes.Mode mode);

    void et(int i);

    void eu(int i);

    boolean ev(int i);

    void n(SwipeLayout swipeLayout);

    void o(SwipeLayout swipeLayout);
}
