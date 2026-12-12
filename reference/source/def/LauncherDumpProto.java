/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hf
 * 原始类名 : LauncherDumpProto
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;

/* compiled from: LauncherDumpProto.java */
/* loaded from: classes3.dex */
public interface LauncherDumpProto {

    /* compiled from: LauncherDumpProto.java */
    public interface R {
        public static final int afj = 0;
        public static final int sU = 1;
        public static final int sV = 2;
        public static final int sW = 3;
    }

    /* compiled from: LauncherDumpProto.java */
    public interface DefaultTaskExecutor {
        public static final int aft = 0;
        public static final int afu = 1;
        public static final int afv = 2;
        public static final int afw = 3;
    }

    /* compiled from: LauncherDumpProto.java */
    public interface FastSafeIterableMap {
        public static final int DEFAULT = 0;
        public static final int afz = 1;
    }

    /* compiled from: LauncherDumpProto.java */
    public static final class ArchTaskExecutor extends MessageNano {
        private static volatile b[] afk;
        public int afl;
        public int afm;
        public int afn;
        public String afo;
        public String afp;
        public int afq;
        public int containerType;
        public String packageName;
        public int spanX;
        public int spanY;
        public int type;
        public int ze;

        /* compiled from: LauncherDumpProto.java */
        public interface R {
            public static final int NONE = 0;
            public static final int afr = 1;
            public static final int afs = 2;
        }

        public static b[] rI() {
            if (afk == null) {
                synchronized (aae.aZP) {
                    if (afk == null) {
                        afk = new ArchTaskExecutor[0];
                    }
                }
            }
            return afk;
        }

        public b() {
            rJ();
        }

        public b rJ() {
            this.type = 0;
            this.afl = 0;
            this.afm = 0;
            this.afn = 0;
            this.containerType = 0;
            this.ze = 0;
            this.packageName = "";
            this.afo = "";
            this.afp = "";
            this.spanX = 1;
            this.spanY = 1;
            this.afq = 0;
            this.aZR = -1;
            return this;
        }

        @Override // def.aah
        public void a(zz zzVar) throws IOException {
            if (this.type != 0) {
                zzVar.aD(1, this.type);
            }
            if (this.afl != 0) {
                zzVar.aD(2, this.afl);
            }
            if (this.afm != 0) {
                zzVar.aD(3, this.afm);
            }
            if (this.afn != 0) {
                zzVar.aD(4, this.afn);
            }
            if (this.containerType != 0) {
                zzVar.aD(5, this.containerType);
            }
            if (this.ze != 0) {
                zzVar.aD(6, this.ze);
            }
            if (!this.packageName.equals("")) {
                zzVar.g(7, this.packageName);
            }
            if (!this.afo.equals("")) {
                zzVar.g(8, this.afo);
            }
            if (!this.afp.equals("")) {
                zzVar.g(9, this.afp);
            }
            if (this.spanX != 1) {
                zzVar.aD(10, this.spanX);
            }
            if (this.spanY != 1) {
                zzVar.aD(11, this.spanY);
            }
            if (this.afq != 0) {
                zzVar.aD(12, this.afq);
            }
            super.a(zzVar);
        }

        @Override // def.aah
        protected int rK() {
            int rK = super.rK();
            if (this.type != 0) {
                rK += zz.aJ(1, this.type);
            }
            if (this.afl != 0) {
                rK += zz.aJ(2, this.afl);
            }
            if (this.afm != 0) {
                rK += zz.aJ(3, this.afm);
            }
            if (this.afn != 0) {
                rK += zz.aJ(4, this.afn);
            }
            if (this.containerType != 0) {
                rK += zz.aJ(5, this.containerType);
            }
            if (this.ze != 0) {
                rK += zz.aJ(6, this.ze);
            }
            if (!this.packageName.equals("")) {
                rK += zz.h(7, this.packageName);
            }
            if (!this.afo.equals("")) {
                rK += zz.h(8, this.afo);
            }
            if (!this.afp.equals("")) {
                rK += zz.h(9, this.afp);
            }
            if (this.spanX != 1) {
                rK += zz.aJ(10, this.spanX);
            }
            if (this.spanY != 1) {
                rK += zz.aJ(11, this.spanY);
            }
            return this.afq != 0 ? rK + zz.aJ(12, this.afq) : rK;
        }

        @Override // def.aah
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public b c(zy zyVar) throws IOException {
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
                                this.type = IV;
                                break;
                        }
                    case 16:
                        this.afl = zyVar.IV();
                        break;
                    case 24:
                        this.afm = zyVar.IV();
                        break;
                    case 32:
                        this.afn = zyVar.IV();
                        break;
                    case 40:
                        int IV2 = zyVar.IV();
                        switch (IV2) {
                            case 0:
                            case 1:
                            case 2:
                            case 3:
                                this.containerType = IV2;
                                break;
                        }
                    case 48:
                        int IV3 = zyVar.IV();
                        switch (IV3) {
                            case 0:
                            case 1:
                            case 2:
                            case 3:
                                this.ze = IV3;
                                break;
                        }
                    case 58:
                        this.packageName = zyVar.readString();
                        break;
                    case 66:
                        this.afo = zyVar.readString();
                        break;
                    case 74:
                        this.afp = zyVar.readString();
                        break;
                    case 80:
                        this.spanX = zyVar.IV();
                        break;
                    case 88:
                        this.spanY = zyVar.IV();
                        break;
                    case 96:
                        int IV4 = zyVar.IV();
                        switch (IV4) {
                            case 0:
                            case 1:
                                this.afq = IV4;
                                break;
                        }
                    default:
                        if (!aak.b(zyVar, IR)) {
                            return this;
                        }
                        break;
                }
            }
        }

        public static b h(byte[] bArr) throws InvalidProtocolBufferNanoException {
            return (b) aah.a(new ArchTaskExecutor(), bArr);
        }

        public static b b(zy zyVar) throws IOException {
            return new ArchTaskExecutor().c(zyVar);
        }
    }

    /* compiled from: LauncherDumpProto.java */
    public static final class TaskExecutor extends MessageNano {
        private static volatile d[] afx;
        public b[] afy;

        public static d[] rL() {
            if (afx == null) {
                synchronized (aae.aZP) {
                    if (afx == null) {
                        afx = new TaskExecutor[0];
                    }
                }
            }
            return afx;
        }

        public d() {
            rM();
        }

        public d rM() {
            this.afy = b.rI();
            this.aZR = -1;
            return this;
        }

        @Override // def.aah
        public void a(zz zzVar) throws IOException {
            if (this.afy != null && this.afy.length > 0) {
                for (int i = 0; i < this.afy.length; i++) {
                    b bVar = this.afy[i];
                    if (bVar != null) {
                        zzVar.b(1, bVar);
                    }
                }
            }
            super.a(zzVar);
        }

        @Override // def.aah
        protected int rK() {
            int rK = super.rK();
            if (this.afy != null && this.afy.length > 0) {
                for (int i = 0; i < this.afy.length; i++) {
                    b bVar = this.afy[i];
                    if (bVar != null) {
                        rK += zz.d(1, bVar);
                    }
                }
            }
            return rK;
        }

        @Override // def.aah
        /* renamed from: d, reason: merged with bridge method [inline-methods] */
        public d c(zy zyVar) throws IOException {
            while (true) {
                int IR = zyVar.IR();
                if (IR == 0) {
                    return this;
                }
                if (IR != 10) {
                    if (!aak.b(zyVar, IR)) {
                        return this;
                    }
                } else {
                    int c = aak.c(zyVar, 10);
                    int length = this.afy == null ? 0 : this.afy.length;
                    b[] bVarArr = new ArchTaskExecutor[c + length];
                    if (length != 0) {
                        System.arraycopy(this.afy, 0, bVarArr, 0, length);
                    }
                    while (length < bVarArr.length - 1) {
                        bVarArr[length] = new ArchTaskExecutor();
                        zyVar.a(bVarArr[length]);
                        zyVar.IR();
                        length++;
                    }
                    bVarArr[length] = new ArchTaskExecutor();
                    zyVar.a(bVarArr[length]);
                    this.afy = bVarArr;
                }
            }
        }

        public static d i(byte[] bArr) throws InvalidProtocolBufferNanoException {
            return (d) aah.a(new TaskExecutor(), bArr);
        }

        public static d e(zy zyVar) throws IOException {
            return new TaskExecutor().c(zyVar);
        }
    }
}
