/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hk
 * 原始类名 : LauncherLogExtensions
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;

/* compiled from: LauncherLogExtensions.java */
/* loaded from: classes3.dex */
public interface LauncherLogExtensions {

    /* compiled from: LauncherLogExtensions.java */
    public static final class R extends MessageNano {
        private static volatile a[] akC;

        public static a[] sE() {
            if (akC == null) {
                synchronized (aae.aZP) {
                    if (akC == null) {
                        akC = new R[0];
                    }
                }
            }
            return akC;
        }

        public a() {
            sF();
        }

        public a sF() {
            this.aZR = -1;
            return this;
        }

        @Override // def.aah
        /* renamed from: f, reason: merged with bridge method [inline-methods] */
        public a c(zy zyVar) throws IOException {
            int IR;
            do {
                IR = zyVar.IR();
                if (IR == 0) {
                    return this;
                }
            } while (aak.b(zyVar, IR));
            return this;
        }

        public static a j(byte[] bArr) throws InvalidProtocolBufferNanoException {
            return (a) aah.a(new R(), bArr);
        }

        public static a g(zy zyVar) throws IOException {
            return new R().c(zyVar);
        }
    }

    /* compiled from: LauncherLogExtensions.java */
    public static final class ArchTaskExecutor extends MessageNano {
        private static volatile b[] akD;

        public static b[] sG() {
            if (akD == null) {
                synchronized (aae.aZP) {
                    if (akD == null) {
                        akD = new ArchTaskExecutor[0];
                    }
                }
            }
            return akD;
        }

        public b() {
            sH();
        }

        public b sH() {
            this.aZR = -1;
            return this;
        }

        @Override // def.aah
        /* renamed from: h, reason: merged with bridge method [inline-methods] */
        public b c(zy zyVar) throws IOException {
            int IR;
            do {
                IR = zyVar.IR();
                if (IR == 0) {
                    return this;
                }
            } while (aak.b(zyVar, IR));
            return this;
        }

        public static b k(byte[] bArr) throws InvalidProtocolBufferNanoException {
            return (b) aah.a(new ArchTaskExecutor(), bArr);
        }

        public static b i(zy zyVar) throws IOException {
            return new ArchTaskExecutor().c(zyVar);
        }
    }
}
