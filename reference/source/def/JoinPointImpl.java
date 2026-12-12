/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chi
 * 原始类名 : JoinPointImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;

/* compiled from: JoinPointImpl.java */
/* loaded from: classes3.dex */
class JoinPointImpl implements ProceedingJoinPoint {
    Object[] args;
    Object ebD;
    Object ebE;
    cfr.b ebF;
    private cgo ebG;

    /* compiled from: JoinPointImpl.java */
    static class ArchTaskExecutor implements JoinPoint.b {
        String ebH;
        cfu ebI;
        org.aspectj.lang.reflect.ab ebJ;
        private int id;

        public b(int i, String str, cfu cfuVar, org.aspectj.lang.reflect.ab abVar) {
            this.ebH = str;
            this.ebI = cfuVar;
            this.ebJ = abVar;
            this.id = i;
        }

        @Override // def.cfr.b
        public int getId() {
            return this.id;
        }

        @Override // def.cfr.b
        public String aWp() {
            return this.ebH;
        }

        @Override // def.cfr.b
        public cfu aWn() {
            return this.ebI;
        }

        @Override // def.cfr.b
        public org.aspectj.lang.reflect.ab aWo() {
            return this.ebJ;
        }

        String b(cho choVar) {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(choVar.ps(aWp()));
            stringBuffer.append("(");
            stringBuffer.append(((chm) aWn()).b(choVar));
            stringBuffer.append(")");
            return stringBuffer.toString();
        }

        @Override // def.cfr.b
        public final String toString() {
            return b(cho.ece);
        }

        @Override // def.cfr.b
        public final String toShortString() {
            return b(cho.ecd);
        }

        @Override // def.cfr.b
        public final String aWk() {
            return b(cho.ecf);
        }
    }

    /* compiled from: JoinPointImpl.java */
    static class R extends ArchTaskExecutor implements JoinPoint.a {
        public a(int i, String str, cfu cfuVar, org.aspectj.lang.reflect.ab abVar) {
            super(i, str, cfuVar, abVar);
        }
    }

    public chi(cfr.b bVar, Object obj, Object obj2, Object[] objArr) {
        this.ebF = bVar;
        this.ebD = obj;
        this.ebE = obj2;
        this.args = objArr;
    }

    @Override // def.cfr
    public Object aWl() {
        return this.ebD;
    }

    @Override // def.cfr
    public Object getTarget() {
        return this.ebE;
    }

    @Override // def.cfr
    public Object[] aWm() {
        if (this.args == null) {
            this.args = new Object[0];
        }
        Object[] objArr = new Object[this.args.length];
        System.arraycopy(this.args, 0, objArr, 0, this.args.length);
        return objArr;
    }

    @Override // def.cfr
    public cfr.b aWq() {
        return this.ebF;
    }

    @Override // def.cfr
    public String aWp() {
        return this.ebF.aWp();
    }

    @Override // def.cfr
    public cfu aWn() {
        return this.ebF.aWn();
    }

    @Override // def.cfr
    public org.aspectj.lang.reflect.ab aWo() {
        return this.ebF.aWo();
    }

    @Override // def.cfr
    public final String toString() {
        return this.ebF.toString();
    }

    @Override // def.cfr
    public final String toShortString() {
        return this.ebF.toShortString();
    }

    @Override // def.cfr
    public final String aWk() {
        return this.ebF.aWk();
    }

    @Override // def.cft
    public void a(cgo cgoVar) {
        this.ebG = cgoVar;
    }

    @Override // def.cft
    public Object aWr() throws Throwable {
        if (this.ebG == null) {
            return null;
        }
        return this.ebG.ai(this.ebG.aWL());
    }

    @Override // def.cft
    public Object ah(Object[] objArr) throws Throwable {
        if (this.ebG == null) {
            return null;
        }
        int flags = this.ebG.getFlags();
        int i = 1048576 & flags;
        int i2 = 1;
        boolean z = (65536 & flags) != 0;
        int i3 = (flags & 4096) != 0 ? 1 : 0;
        int i4 = (flags & 256) != 0 ? 1 : 0;
        boolean z2 = (flags & 16) != 0;
        boolean z3 = (flags & 1) != 0;
        Object[] aWL = this.ebG.aWL();
        int i5 = i3 + 0 + ((!z2 || z) ? 0 : 1);
        if (i3 == 0 || i4 == 0) {
            i2 = 0;
        } else {
            aWL[0] = objArr[0];
        }
        if (z2 && z3) {
            if (z) {
                i2 = i4 + 1;
                aWL[0] = objArr[i4];
            } else {
                i2 = i3 + 1;
                aWL[i3] = objArr[i3];
            }
        }
        for (int i6 = i2; i6 < objArr.length; i6++) {
            aWL[(i6 - i2) + i5] = objArr[i6];
        }
        return this.ebG.ai(aWL);
    }
}
