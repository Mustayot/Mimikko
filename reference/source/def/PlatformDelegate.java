/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsn
 * 原始类名 : PlatformDelegate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.sql.Connection;
import java.util.Map;

/* compiled from: PlatformDelegate.java */
/* loaded from: classes3.dex */
public class PlatformDelegate implements DoubleSupplier.requery.sql.aq {
    private final io.requery.sql.aq platform;

    public bsn(Connection connection) {
        this.platform = new PlatformFromConnection().apply(connection);
    }

    @Override // io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
        this.platform.b(akVar);
    }

    @Override // io.requery.sql.aq
    public boolean aKz() {
        return this.platform.aKz();
    }

    @Override // io.requery.sql.aq
    public boolean aKx() {
        return this.platform.aKx();
    }

    @Override // io.requery.sql.aq
    public boolean aKy() {
        return this.platform.aKy();
    }

    @Override // io.requery.sql.aq
    public boolean aKB() {
        return this.platform.aKB();
    }

    @Override // io.requery.sql.aq
    public boolean aKA() {
        return this.platform.aKA();
    }

    @Override // io.requery.sql.aq
    public boolean aKC() {
        return this.platform.aKC();
    }

    @Override // io.requery.sql.aq
    public boolean aKD() {
        return this.platform.aKD();
    }

    @Override // io.requery.sql.aq
    public io.requery.sql.aa aKE() {
        return this.platform.aKE();
    }

    @Override // io.requery.sql.aq
    public bru<io.requery.query.element.h> aKF() {
        return this.platform.aKF();
    }

    @Override // io.requery.sql.aq
    public io.requery.sql.bt aKI() {
        return this.platform.aKI();
    }

    @Override // io.requery.sql.aq
    public bru<Map<io.requery.query.l<?>, Object>> aKG() {
        return this.platform.aKG();
    }

    @Override // io.requery.sql.aq
    public bru<io.requery.query.element.j> aKH() {
        return this.platform.aKH();
    }

    public String toString() {
        return this.platform.toString();
    }
}
