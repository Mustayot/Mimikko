/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hl
 * 原始类名 : LauncherLogProto
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.LauncherLogExtensions;
import java.io.IOException;

/* compiled from: LauncherLogProto.java */
/* loaded from: classes3.dex */
public interface LauncherLogProto {

    /* compiled from: LauncherLogProto.java */
    public interface ArchTaskExecutor {
        public static final int Nx = 6;
        public static final int Nz = 5;
        public static final int akW = 0;
        public static final int akX = 4;
        public static final int akY = 7;
        public static final int akZ = 8;
        public static final int ala = 9;
        public static final int alb = 10;
        public static final int alc = 11;
        public static final int sU = 1;
        public static final int sV = 2;
        public static final int sW = 3;
    }

    /* compiled from: LauncherLogProto.java */
    public interface DefaultTaskExecutor {
        public static final int akJ = 10;
        public static final int ald = 0;
        public static final int ale = 1;
        public static final int alf = 2;
        public static final int alg = 3;
        public static final int alh = 4;
        public static final int ali = 5;
        public static final int alj = 6;
        public static final int alk = 7;
        public static final int alm = 8;
        public static final int aln = 9;
        public static final int alo = 11;
    }

    /* compiled from: LauncherLogProto.java */
    public interface TaskExecutor {
        public static final int afu = 1;
        public static final int afv = 3;
        public static final int afw = 2;
        public static final int alp = 0;
        public static final int alq = 4;
        public static final int alr = 5;
        public static final int als = 6;
        public static final int alt = 7;
        public static final int alu = 8;
    }

    /* compiled from: LauncherLogProto.java */
    public static final class SafeIterableMap extends MessageNano {
        private static volatile f[] alF;
        public int afm;
        public int afn;
        public int alG;
        public int alH;
        public int alI;
        public int alJ;
        public int alK;
        public int alL;
        public hk.b alM;
        public int containerType;
        public int controlType;
        public int spanX;
        public int spanY;
        public int type;
        public int ze;
        public int zh;

        /* compiled from: LauncherLogProto.java */
        public interface R {
            public static final int CONTROL = 2;
            public static final int NONE = 0;
            public static final int afr = 1;
            public static final int afs = 3;
        }

        public static f[] sM() {
            if (alF == null) {
                synchronized (aae.aZP) {
                    if (alF == null) {
                        alF = new SafeIterableMap[0];
                    }
                }
            }
            return alF;
        }

        public f() {
            sN();
        }

        public f sN() {
            this.type = 0;
            this.alG = 0;
            this.zh = 0;
            this.afm = 0;
            this.afn = 0;
            this.containerType = 0;
            this.alH = 0;
            this.controlType = 0;
            this.ze = 0;
            this.alI = 0;
            this.alJ = 0;
            this.alK = 0;
            this.spanX = 1;
            this.spanY = 1;
            this.alL = 0;
            this.alM = null;
            this.aZR = -1;
            return this;
        }

        @Override // def.aah
        public void a(zz zzVar) throws IOException {
            if (this.type != 0) {
                zzVar.aD(1, this.type);
            }
            if (this.alG != 0) {
                zzVar.aD(2, this.alG);
            }
            if (this.zh != 0) {
                zzVar.aD(3, this.zh);
            }
            if (this.afm != 0) {
                zzVar.aD(4, this.afm);
            }
            if (this.afn != 0) {
                zzVar.aD(5, this.afn);
            }
            if (this.containerType != 0) {
                zzVar.aD(6, this.containerType);
            }
            if (this.alH != 0) {
                zzVar.aD(7, this.alH);
            }
            if (this.controlType != 0) {
                zzVar.aD(8, this.controlType);
            }
            if (this.ze != 0) {
                zzVar.aD(9, this.ze);
            }
            if (this.alI != 0) {
                zzVar.aD(10, this.alI);
            }
            if (this.alJ != 0) {
                zzVar.aD(11, this.alJ);
            }
            if (this.alK != 0) {
                zzVar.aD(12, this.alK);
            }
            if (this.spanX != 1) {
                zzVar.aD(13, this.spanX);
            }
            if (this.spanY != 1) {
                zzVar.aD(14, this.spanY);
            }
            if (this.alL != 0) {
                zzVar.aD(15, this.alL);
            }
            if (this.alM != null) {
                zzVar.b(16, this.alM);
            }
            super.a(zzVar);
        }

        @Override // def.aah
        protected int rK() {
            int rK = super.rK();
            if (this.type != 0) {
                rK += zz.aJ(1, this.type);
            }
            if (this.alG != 0) {
                rK += zz.aJ(2, this.alG);
            }
            if (this.zh != 0) {
                rK += zz.aJ(3, this.zh);
            }
            if (this.afm != 0) {
                rK += zz.aJ(4, this.afm);
            }
            if (this.afn != 0) {
                rK += zz.aJ(5, this.afn);
            }
            if (this.containerType != 0) {
                rK += zz.aJ(6, this.containerType);
            }
            if (this.alH != 0) {
                rK += zz.aJ(7, this.alH);
            }
            if (this.controlType != 0) {
                rK += zz.aJ(8, this.controlType);
            }
            if (this.ze != 0) {
                rK += zz.aJ(9, this.ze);
            }
            if (this.alI != 0) {
                rK += zz.aJ(10, this.alI);
            }
            if (this.alJ != 0) {
                rK += zz.aJ(11, this.alJ);
            }
            if (this.alK != 0) {
                rK += zz.aJ(12, this.alK);
            }
            if (this.spanX != 1) {
                rK += zz.aJ(13, this.spanX);
            }
            if (this.spanY != 1) {
                rK += zz.aJ(14, this.spanY);
            }
            if (this.alL != 0) {
                rK += zz.aJ(15, this.alL);
            }
            return this.alM != null ? rK + zz.d(16, this.alM) : rK;
        }

        @Override // def.aah
        /* renamed from: n, reason: merged with bridge method [inline-methods] */
        public f c(zy zyVar) throws IOException {
            while (true) {
                int IR = zyVar.IR();
                switch (IR) {
                    case 0:
                        return this;
                    case 8:
                        int IV = zyVar.IV();
                        switch (IV) {
                            case 0:
                            case 1:
                            case 2:
                            case 3:
                                this.type = IV;
                                break;
                        }
                    case 16:
                        this.alG = zyVar.IV();
                        break;
                    case 24:
                        this.zh = zyVar.IV();
                        break;
                    case 32:
                        this.afm = zyVar.IV();
                        break;
                    case 40:
                        this.afn = zyVar.IV();
                        break;
                    case 48:
                        int IV2 = zyVar.IV();
                        switch (IV2) {
                            case 0:
                            case 1:
                            case 2:
                            case 3:
                            case 4:
                            case 5:
                            case 6:
                            case 7:
                            case 8:
                            case 9:
                            case 10:
                            case 11:
                                this.containerType = IV2;
                                break;
                        }
                    case 56:
                        this.alH = zyVar.IV();
                        break;
                    case 64:
                        int IV3 = zyVar.IV();
                        switch (IV3) {
                            case 0:
                            case 1:
                            case 2:
                            case 3:
                            case 4:
                            case 5:
                            case 6:
                            case 7:
                            case 8:
                            case 9:
                            case 10:
                            case 11:
                                this.controlType = IV3;
                                break;
                        }
                    case 72:
                        int IV4 = zyVar.IV();
                        switch (IV4) {
                            case 0:
                            case 1:
                            case 2:
                            case 3:
                            case 4:
                            case 5:
                            case 6:
                            case 7:
                            case 8:
                                this.ze = IV4;
                                break;
                        }
                    case 80:
                        this.alI = zyVar.IV();
                        break;
                    case 88:
                        this.alJ = zyVar.IV();
                        break;
                    case 96:
                        this.alK = zyVar.IV();
                        break;
                    case 104:
                        this.spanX = zyVar.IV();
                        break;
                    case 112:
                        this.spanY = zyVar.IV();
                        break;
                    case 120:
                        this.alL = zyVar.IV();
                        break;
                    case avd.bTV /* 130 */:
                        if (this.alM == null) {
                            this.alM = new LauncherLogExtensions.b();
                        }
                        zyVar.a(this.alM);
                        break;
                    default:
                        if (!aak.b(zyVar, IR)) {
                            return this;
                        }
                        break;
                }
            }
        }

        public static f n(byte[] bArr) throws InvalidProtocolBufferNanoException {
            return (f) aah.a(new SafeIterableMap(), bArr);
        }

        public static f o(zy zyVar) throws IOException {
            return new SafeIterableMap().c(zyVar);
        }
    }

    /* compiled from: LauncherLogProto.java */
    public static final class R extends MessageNano {
        private static volatile a[] akE;
        public int akF;
        public int akG;
        public int akH;
        public boolean akI;
        public int type;

        /* compiled from: LauncherLogProto.java */
        /* renamed from: def.hl$a$a, reason: collision with other inner class name */
        public interface InterfaceC0147a {
            public static final int akJ = 0;
            public static final int akK = 1;
            public static final int akL = 2;
            public static final int akM = 3;
            public static final int akN = 4;
        }

        /* compiled from: LauncherLogProto.java */
        public interface ArchTaskExecutor {
            public static final int DOWN = 2;
            public static final int LEFT = 3;
            public static final int NONE = 0;
            public static final int RIGHT = 4;
            public static final int UP = 1;
        }

        /* compiled from: LauncherLogProto.java */
        public interface DefaultTaskExecutor {
            public static final int TAP = 0;
            public static final int akO = 1;
            public static final int akP = 2;
            public static final int akQ = 3;
            public static final int akR = 4;
            public static final int akS = 5;
        }

        /* compiled from: LauncherLogProto.java */
        public interface TaskExecutor {
            public static final int akT = 0;
            public static final int akU = 1;
            public static final int akV = 2;
        }

        public static a[] sI() {
            if (akE == null) {
                synchronized (aae.aZP) {
                    if (akE == null) {
                        akE = new R[0];
                    }
                }
            }
            return akE;
        }

        public a() {
            sJ();
        }

        public a sJ() {
            this.type = 0;
            this.akF = 0;
            this.akG = 0;
            this.akH = 0;
            this.akI = false;
            this.aZR = -1;
            return this;
        }

        @Override // def.aah
        public void a(zz zzVar) throws IOException {
            if (this.type != 0) {
                zzVar.aD(1, this.type);
            }
            if (this.akF != 0) {
                zzVar.aD(2, this.akF);
            }
            if (this.akG != 0) {
                zzVar.aD(3, this.akG);
            }
            if (this.akH != 0) {
                zzVar.aD(4, this.akH);
            }
            if (this.akI) {
                zzVar.g(5, this.akI);
            }
            super.a(zzVar);
        }

        @Override // def.aah
        protected int rK() {
            int rK = super.rK();
            if (this.type != 0) {
                rK += zz.aJ(1, this.type);
            }
            if (this.akF != 0) {
                rK += zz.aJ(2, this.akF);
            }
            if (this.akG != 0) {
                rK += zz.aJ(3, this.akG);
            }
            if (this.akH != 0) {
                rK += zz.aJ(4, this.akH);
            }
            return this.akI ? rK + zz.h(5, this.akI) : rK;
        }

        @Override // def.aah
        /* renamed from: j, reason: merged with bridge method [inline-methods] */
        public a c(zy zyVar) throws IOException {
            while (true) {
                int IR = zyVar.IR();
                if (IR == 0) {
                    return this;
                }
                if (IR == 8) {
                    int IV = zyVar.IV();
                    switch (IV) {
                        case 0:
                        case 1:
                        case 2:
                            this.type = IV;
                            break;
                    }
                } else if (IR == 16) {
                    int IV2 = zyVar.IV();
                    switch (IV2) {
                        case 0:
                        case 1:
                        case 2:
                        case 3:
                        case 4:
                        case 5:
                            this.akF = IV2;
                            break;
                    }
                } else if (IR == 24) {
                    int IV3 = zyVar.IV();
                    switch (IV3) {
                        case 0:
                        case 1:
                        case 2:
                        case 3:
                        case 4:
                            this.akG = IV3;
                            break;
                    }
                } else if (IR == 32) {
                    int IV4 = zyVar.IV();
                    switch (IV4) {
                        case 0:
                        case 1:
                        case 2:
                        case 3:
                        case 4:
                            this.akH = IV4;
                            break;
                    }
                } else if (IR != 40) {
                    if (!aak.b(zyVar, IR)) {
                        return this;
                    }
                } else {
                    this.akI = zyVar.IY();
                }
            }
        }

        public static a l(byte[] bArr) throws InvalidProtocolBufferNanoException {
            return (a) aah.a(new R(), bArr);
        }

        public static a k(zy zyVar) throws IOException {
            return new R().c(zyVar);
        }
    }

    /* compiled from: LauncherLogProto.java */
    public static final class FastSafeIterableMap extends MessageNano {
        private static volatile e[] alv;
        public long alA;
        public long alB;
        public boolean alC;
        public boolean alD;
        public hk.a alE;
        public a alw;
        public f[] alx;
        public f[] aly;
        public long alz;

        public static e[] sK() {
            if (alv == null) {
                synchronized (aae.aZP) {
                    if (alv == null) {
                        alv = new FastSafeIterableMap[0];
                    }
                }
            }
            return alv;
        }

        public e() {
            sL();
        }

        public e sL() {
            this.alw = null;
            this.alx = f.sM();
            this.aly = f.sM();
            this.alz = 0L;
            this.alA = 0L;
            this.alB = 0L;
            this.alC = false;
            this.alD = false;
            this.alE = null;
            this.aZR = -1;
            return this;
        }

        @Override // def.aah
        public void a(zz zzVar) throws IOException {
            if (this.alw != null) {
                zzVar.b(1, this.alw);
            }
            if (this.alx != null && this.alx.length > 0) {
                for (int i = 0; i < this.alx.length; i++) {
                    f fVar = this.alx[i];
                    if (fVar != null) {
                        zzVar.b(2, fVar);
                    }
                }
            }
            if (this.aly != null && this.aly.length > 0) {
                for (int i2 = 0; i2 < this.aly.length; i2++) {
                    f fVar2 = this.aly[i2];
                    if (fVar2 != null) {
                        zzVar.b(3, fVar2);
                    }
                }
            }
            if (this.alz != 0) {
                zzVar.c(4, this.alz);
            }
            if (this.alA != 0) {
                zzVar.c(5, this.alA);
            }
            if (this.alB != 0) {
                zzVar.c(6, this.alB);
            }
            if (this.alC) {
                zzVar.g(7, this.alC);
            }
            if (this.alD) {
                zzVar.g(8, this.alD);
            }
            if (this.alE != null) {
                zzVar.b(9, this.alE);
            }
            super.a(zzVar);
        }

        @Override // def.aah
        protected int rK() {
            int rK = super.rK();
            if (this.alw != null) {
                rK += zz.d(1, this.alw);
            }
            if (this.alx != null && this.alx.length > 0) {
                int i = rK;
                for (int i2 = 0; i2 < this.alx.length; i2++) {
                    f fVar = this.alx[i2];
                    if (fVar != null) {
                        i += zz.d(2, fVar);
                    }
                }
                rK = i;
            }
            if (this.aly != null && this.aly.length > 0) {
                for (int i3 = 0; i3 < this.aly.length; i3++) {
                    f fVar2 = this.aly[i3];
                    if (fVar2 != null) {
                        rK += zz.d(3, fVar2);
                    }
                }
            }
            if (this.alz != 0) {
                rK += zz.h(4, this.alz);
            }
            if (this.alA != 0) {
                rK += zz.h(5, this.alA);
            }
            if (this.alB != 0) {
                rK += zz.h(6, this.alB);
            }
            if (this.alC) {
                rK += zz.h(7, this.alC);
            }
            if (this.alD) {
                rK += zz.h(8, this.alD);
            }
            return this.alE != null ? rK + zz.d(9, this.alE) : rK;
        }

        @Override // def.aah
        /* renamed from: l, reason: merged with bridge method [inline-methods] */
        public e c(zy zyVar) throws IOException {
            while (true) {
                int IR = zyVar.IR();
                if (IR == 0) {
                    return this;
                }
                if (IR == 10) {
                    if (this.alw == null) {
                        this.alw = new R();
                    }
                    zyVar.a(this.alw);
                } else if (IR == 18) {
                    int c = aak.c(zyVar, 18);
                    int length = this.alx == null ? 0 : this.alx.length;
                    f[] fVarArr = new SafeIterableMap[c + length];
                    if (length != 0) {
                        System.arraycopy(this.alx, 0, fVarArr, 0, length);
                    }
                    while (length < fVarArr.length - 1) {
                        fVarArr[length] = new SafeIterableMap();
                        zyVar.a(fVarArr[length]);
                        zyVar.IR();
                        length++;
                    }
                    fVarArr[length] = new SafeIterableMap();
                    zyVar.a(fVarArr[length]);
                    this.alx = fVarArr;
                } else if (IR == 26) {
                    int c2 = aak.c(zyVar, 26);
                    int length2 = this.aly == null ? 0 : this.aly.length;
                    f[] fVarArr2 = new SafeIterableMap[c2 + length2];
                    if (length2 != 0) {
                        System.arraycopy(this.aly, 0, fVarArr2, 0, length2);
                    }
                    while (length2 < fVarArr2.length - 1) {
                        fVarArr2[length2] = new SafeIterableMap();
                        zyVar.a(fVarArr2[length2]);
                        zyVar.IR();
                        length2++;
                    }
                    fVarArr2[length2] = new SafeIterableMap();
                    zyVar.a(fVarArr2[length2]);
                    this.aly = fVarArr2;
                } else if (IR == 32) {
                    this.alz = zyVar.IU();
                } else if (IR == 40) {
                    this.alA = zyVar.IU();
                } else if (IR == 48) {
                    this.alB = zyVar.IU();
                } else if (IR == 56) {
                    this.alC = zyVar.IY();
                } else if (IR == 64) {
                    this.alD = zyVar.IY();
                } else if (IR != 74) {
                    if (!aak.b(zyVar, IR)) {
                        return this;
                    }
                } else {
                    if (this.alE == null) {
                        this.alE = new LauncherLogExtensions.a();
                    }
                    zyVar.a(this.alE);
                }
            }
        }

        public static e m(byte[] bArr) throws InvalidProtocolBufferNanoException {
            return (e) aah.a(new FastSafeIterableMap(), bArr);
        }

        public static e m(zy zyVar) throws IOException {
            return new FastSafeIterableMap().c(zyVar);
        }
    }
}
