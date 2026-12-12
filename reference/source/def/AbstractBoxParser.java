/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sg
 * 原始类名 : AbstractBoxParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.EOFException;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.logging.Logger;

/* compiled from: AbstractBoxParser.java */
/* loaded from: classes.dex */
public abstract class AbstractBoxParser implements BoxParser {
    private static Logger aKc = Logger.getLogger(sg.class.getName());
    ThreadLocal<ByteBuffer> aKd = new ThreadLocal<ByteBuffer>() { // from class: def.sg.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // java.lang.ThreadLocal
        /* renamed from: BO, reason: merged with bridge method [inline-methods] */
        public ByteBuffer initialValue() {
            return ByteBuffer.allocate(32);
        }
    };

    public abstract sv c(String str, byte[] bArr, String str2);

    @Override // def.si
    public sv a(aap aapVar, tb tbVar) throws IOException {
        int read;
        long size;
        long j;
        long position = aapVar.position();
        this.aKd.get().rewind().limit(8);
        do {
            read = aapVar.read(this.aKd.get());
            if (read == 8) {
                this.aKd.get().rewind();
                long n = sm.n(this.aKd.get());
                byte[] bArr = null;
                if (n < 8 && n > 1) {
                    aKc.severe("Plausibility check failed: size < 8 (size = " + n + "). Stop parsing!");
                    return null;
                }
                String y = sm.y(this.aKd.get());
                if (n == 1) {
                    this.aKd.get().limit(16);
                    aapVar.read(this.aKd.get());
                    this.aKd.get().position(8);
                    size = sm.t(this.aKd.get()) - 16;
                } else {
                    size = n == 0 ? aapVar.size() - aapVar.position() : n - 8;
                }
                if (vc.TYPE.equals(y)) {
                    this.aKd.get().limit(this.aKd.get().limit() + 16);
                    aapVar.read(this.aKd.get());
                    byte[] bArr2 = new byte[16];
                    for (int position2 = this.aKd.get().position() - 16; position2 < this.aKd.get().position(); position2++) {
                        bArr2[position2 - (this.aKd.get().position() - 16)] = this.aKd.get().get(position2);
                    }
                    j = size - 16;
                    bArr = bArr2;
                } else {
                    j = size;
                }
                sv c = c(y, bArr, tbVar instanceof Box ? ((sv) tbVar).getType() : "");
                c.a(tbVar);
                this.aKd.get().rewind();
                c.a(aapVar, this.aKd.get(), j, this);
                return c;
            }
        } while (read >= 0);
        aapVar.aO(position);
        throw new EOFException();
    }
}
