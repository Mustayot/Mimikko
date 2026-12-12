/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ow
 * 原始类名 : ByteBufferRewinder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ow.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import def.DataRewinder;
import java.nio.ByteBuffer;

/* compiled from: ByteBufferRewinder.java */
/* loaded from: classes.dex */
public class ByteBufferRewinder implements DataRewinder<ByteBuffer> {
    private final ByteBuffer aFQ;

    @Override // def.ls
    public void cleanup() {
    }

    public ow(ByteBuffer byteBuffer) {
        this.aFQ = byteBuffer;
    }

    @Override // def.ls
    @NonNull
    /* renamed from: zs, reason: merged with bridge method [inline-methods] */
    public ByteBuffer wZ() {
        this.aFQ.position(0);
        return this.aFQ;
    }

    /* compiled from: ByteBufferRewinder.java */
    public static class R implements DataRewinder.a<ByteBuffer> {
        @Override // def.ls.a
        @NonNull
        /* renamed from: h, reason: merged with bridge method [inline-methods] */
        public ls<ByteBuffer> H(ByteBuffer byteBuffer) {
            return new ByteBufferRewinder(byteBuffer);
        }

        @Override // def.ls.a
        @NonNull
        public Class<ByteBuffer> wW() {
            return ByteBuffer.class;
        }
    }
}
