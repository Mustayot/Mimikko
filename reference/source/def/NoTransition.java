/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.rd
 * 原始类名 : NoTransition
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/rd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.bumptech.glide.load.DataSource;
import def.Transition;

/* compiled from: NoTransition.java */
/* loaded from: classes.dex */
public class NoTransition<R> implements Transition<R> {
    static final rd<?> aJt = new NoTransition<>();
    private static final rf<?> aJu = new R();

    @Override // def.re
    public boolean a(Object obj, re.a aVar) {
        return false;
    }

    /* compiled from: NoTransition.java */
    public static class R<R> implements TransitionFactory<R> {
        @Override // def.rf
        public re<R> a(DataSource dataSource, boolean z) {
            return rd.aJt;
        }
    }

    public static <R> rf<R> Bz() {
        return (rf<R>) aJu;
    }

    public static <R> re<R> BA() {
        return aJt;
    }
}
