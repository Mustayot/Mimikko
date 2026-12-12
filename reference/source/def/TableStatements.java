/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cio
 * 原始类名 : TableStatements
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cio.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: TableStatements.java */
/* loaded from: classes3.dex */
public class TableStatements {
    private final cid ech;
    private volatile String edA;
    private volatile String edB;
    private volatile String edC;
    private volatile String edD;
    private final String edj;
    private final String[] edl;
    private final String[] edm;
    private cif edv;
    private cif edw;
    private cif edx;
    private cif edy;
    private cif edz;

    public cio(cid cidVar, String str, String[] strArr, String[] strArr2) {
        this.ech = cidVar;
        this.edj = str;
        this.edl = strArr;
        this.edm = strArr2;
    }

    public cif aYt() {
        if (this.edv == null) {
            cif py = this.ech.py(cin.b("INSERT INTO ", this.edj, this.edl));
            synchronized (this) {
                if (this.edv == null) {
                    this.edv = py;
                }
            }
            if (this.edv != py) {
                py.close();
            }
        }
        return this.edv;
    }

    public cif aYu() {
        if (this.edw == null) {
            cif py = this.ech.py(cin.b("INSERT OR REPLACE INTO ", this.edj, this.edl));
            synchronized (this) {
                if (this.edw == null) {
                    this.edw = py;
                }
            }
            if (this.edw != py) {
                py.close();
            }
        }
        return this.edw;
    }

    public cif aYv() {
        if (this.edy == null) {
            cif py = this.ech.py(cin.f(this.edj, this.edm));
            synchronized (this) {
                if (this.edy == null) {
                    this.edy = py;
                }
            }
            if (this.edy != py) {
                py.close();
            }
        }
        return this.edy;
    }

    public cif aYw() {
        if (this.edx == null) {
            cif py = this.ech.py(cin.a(this.edj, this.edl, this.edm));
            synchronized (this) {
                if (this.edx == null) {
                    this.edx = py;
                }
            }
            if (this.edx != py) {
                py.close();
            }
        }
        return this.edx;
    }

    public cif aYx() {
        if (this.edz == null) {
            this.edz = this.ech.py(cin.pB(this.edj));
        }
        return this.edz;
    }

    public String aYy() {
        if (this.edA == null) {
            this.edA = cin.a(this.edj, "T", this.edl, false);
        }
        return this.edA;
    }

    public String aYz() {
        if (this.edD == null) {
            this.edD = cin.a(this.edj, "T", this.edm, false);
        }
        return this.edD;
    }

    public String aYA() {
        if (this.edB == null) {
            StringBuilder sb = new StringBuilder(aYy());
            sb.append("WHERE ");
            cin.b(sb, "T", this.edm);
            this.edB = sb.toString();
        }
        return this.edB;
    }

    public String aYB() {
        if (this.edC == null) {
            this.edC = aYy() + "WHERE ROWID=?";
        }
        return this.edC;
    }
}
