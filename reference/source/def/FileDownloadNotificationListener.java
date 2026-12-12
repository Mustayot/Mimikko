/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aov
 * 原始类名 : FileDownloadNotificationListener
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aov.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.BaseDownloadTask;

/* compiled from: FileDownloadNotificationListener.java */
/* loaded from: classes3.dex */
public abstract class FileDownloadNotificationListener extends FileDownloadListener {
    private final aou bAA;

    protected boolean a(amm ammVar, aot aotVar) {
        return false;
    }

    @Override // def.amx
    protected void c(amm ammVar) {
    }

    @Override // def.amx
    protected void e(amm ammVar) {
    }

    protected abstract aot o(amm ammVar);

    protected boolean p(amm ammVar) {
        return false;
    }

    public aov(aou aouVar) {
        if (aouVar == null) {
            throw new IllegalArgumentException("helper must not be null!");
        }
        this.bAA = aouVar;
    }

    public aou UV() {
        return this.bAA;
    }

    public void iN(int i) {
        amm.b hS;
        if (i == 0 || (hS = amw.SA().hS(i)) == null) {
            return;
        }
        l(hS.RZ());
    }

    public void l(amm ammVar) {
        aot o;
        if (p(ammVar) || (o = o(ammVar)) == null) {
            return;
        }
        this.bAA.a(o);
    }

    public void m(amm ammVar) {
        if (p(ammVar)) {
            return;
        }
        this.bAA.bf(ammVar.getId(), ammVar.RN());
        aot iM = this.bAA.iM(ammVar.getId());
        if (a(ammVar, iM) || iM == null) {
            return;
        }
        iM.cancel();
    }

    public void n(amm ammVar) {
        if (p(ammVar)) {
            return;
        }
        this.bAA.bf(ammVar.getId(), ammVar.RN());
    }

    public void d(amm ammVar, int i, int i2) {
        if (p(ammVar)) {
            return;
        }
        this.bAA.n(ammVar.getId(), ammVar.RH(), ammVar.RK());
    }

    @Override // def.amx
    protected void a(amm ammVar, int i, int i2) {
        l(ammVar);
        n(ammVar);
    }

    @Override // def.amx
    protected void b(amm ammVar) {
        super.b(ammVar);
        n(ammVar);
    }

    @Override // def.amx
    protected void b(amm ammVar, int i, int i2) {
        d(ammVar, i, i2);
    }

    @Override // def.amx
    protected void a(amm ammVar, Throwable th, int i, int i2) {
        super.a(ammVar, th, i, i2);
        n(ammVar);
    }

    @Override // def.amx
    protected void d(amm ammVar) {
        m(ammVar);
    }

    @Override // def.amx
    protected void c(amm ammVar, int i, int i2) {
        m(ammVar);
    }

    @Override // def.amx
    protected void a(amm ammVar, Throwable th) {
        m(ammVar);
    }
}
