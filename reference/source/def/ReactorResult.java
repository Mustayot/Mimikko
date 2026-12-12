/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brj
 * 原始类名 : ReactorResult
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/brj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import javax.annotation.CheckReturnValue;
import reactor.core.publisher.Flux;

/* compiled from: ReactorResult.java */
/* loaded from: classes.dex */
public class ReactorResult<E> extends DoubleSupplier.requery.query.ak<E> implements DoubleSupplier.requery.query.element.m {
    brj(io.requery.query.aj<E> ajVar) {
        super(ajVar);
    }

    @CheckReturnValue
    public Flux<E> aJr() {
        return Flux.from(new Publisher<E>() { // from class: def.brj.1
            @Override // def.ckf
            public void subscribe(ckg<? super E> ckgVar) {
                ckgVar.onSubscribe(new QuerySubscription(brj.this, ckgVar));
            }
        });
    }

    @Override // io.requery.query.element.m
    public io.requery.query.element.k aIz() {
        return ((io.requery.query.element.m) this.dGi).aIz();
    }
}
