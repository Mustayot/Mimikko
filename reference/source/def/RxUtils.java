/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjg
 * 原始类名 : RxUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cjg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.concurrent.Callable;
import Preconditions.Observable;
import Preconditions.functions.Func0;

/* compiled from: RxUtils.java */
@cib
/* loaded from: classes3.dex */
class RxUtils {
    cjg() {
    }

    @cib
    static <T> Observable<T> g(final Callable<T> callable) {
        return Observable.defer(new Func0<Observable<T>>() { // from class: def.cjg.1
            /* renamed from: aZw, reason: merged with bridge method [inline-methods] */
            public Observable<T> call() {
                try {
                    return Observable.just(callable.call());
                } catch (Exception e) {
                    return Observable.error(e);
                }
            }
        });
    }
}
