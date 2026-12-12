/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsi
 * 原始类名 : Generic
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Map;

/* compiled from: Generic.java */
/* loaded from: classes3.dex */
public class Generic implements DoubleSupplier.requery.sql.aq {
    private final io.requery.sql.aa dKP = new DoubleSupplier.requery.sql.af();
    private final brx dKQ = new OffsetFetchGenerator();
    private final io.requery.sql.bt dKR = new DoubleSupplier.requery.sql.bs();
    private final bru<Map<io.requery.query.l<?>, Object>> dKS = new UpsertMergeGenerator();
    private final bru<io.requery.query.element.j> dKT = new OrderByGenerator();

    @Override // io.requery.sql.aq
    public boolean aKA() {
        return true;
    }

    @Override // io.requery.sql.aq
    public boolean aKB() {
        return false;
    }

    @Override // io.requery.sql.aq
    public boolean aKC() {
        return true;
    }

    @Override // io.requery.sql.aq
    public boolean aKD() {
        return true;
    }

    @Override // io.requery.sql.aq
    public boolean aKx() {
        return false;
    }

    @Override // io.requery.sql.aq
    public boolean aKy() {
        return true;
    }

    @Override // io.requery.sql.aq
    public boolean aKz() {
        return true;
    }

    @Override // io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
    }

    @Override // io.requery.sql.aq
    public io.requery.sql.aa aKE() {
        return this.dKP;
    }

    @Override // io.requery.sql.aq
    public bru<io.requery.query.element.h> aKF() {
        return this.dKQ;
    }

    @Override // io.requery.sql.aq
    public io.requery.sql.bt aKI() {
        return this.dKR;
    }

    @Override // io.requery.sql.aq
    public bru<Map<io.requery.query.l<?>, Object>> aKG() {
        return this.dKS;
    }

    @Override // io.requery.sql.aq
    public bru<io.requery.query.element.j> aKH() {
        return this.dKT;
    }

    public String toString() {
        return getClass().getSimpleName();
    }
}
