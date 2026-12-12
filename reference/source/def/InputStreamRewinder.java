/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ly
 * 原始类名 : InputStreamRewinder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ly.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import def.DataRewinder;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: InputStreamRewinder.java */
/* loaded from: classes.dex */
public final class InputStreamRewinder implements DataRewinder<InputStream> {
    private static final int axZ = 5242880;
    private final com.bumptech.glide.load.resource.bitmap.t aya;

    ly(InputStream inputStream, mi miVar) {
        this.aya = new com.bumptech.glide.load.resource.bitmap.t(inputStream, miVar);
        this.aya.mark(5242880);
    }

    @Override // def.ls
    @NonNull
    /* renamed from: xa, reason: merged with bridge method [inline-methods] */
    public InputStream wZ() throws IOException {
        this.aya.reset();
        return this.aya;
    }

    @Override // def.ls
    public void cleanup() {
        this.aya.release();
    }

    /* compiled from: InputStreamRewinder.java */
    public static final class R implements DataRewinder.a<InputStream> {
        private final mi ayb;

        public a(mi miVar) {
            this.ayb = miVar;
        }

        @Override // def.ls.a
        @NonNull
        /* renamed from: i, reason: merged with bridge method [inline-methods] */
        public ls<InputStream> H(InputStream inputStream) {
            return new InputStreamRewinder(inputStream, this.ayb);
        }

        @Override // def.ls.a
        @NonNull
        public Class<InputStream> wW() {
            return InputStream.class;
        }
    }
}
