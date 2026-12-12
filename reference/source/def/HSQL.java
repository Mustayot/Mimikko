/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsk
 * 原始类名 : HSQL
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Function;

/* compiled from: HSQL.java */
/* loaded from: classes3.dex */
public class HSQL extends Generic {
    @Override // def.bsi, io.requery.sql.aq
    public boolean aKA() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
        akVar.a(new Function.b("rand"), bqt.class);
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<io.requery.query.element.h> aKF() {
        return new LimitGenerator();
    }
}
