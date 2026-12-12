/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qt
 * 原始类名 : PreloadTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: PreloadTarget.java */
/* loaded from: classes.dex */
public final class PreloadTarget<Z> extends SimpleTarget<Z> {
    private static final int aIX = 1;
    private static final Handler aIY = new Handler(Looper.getMainLooper(), new Handler.Callback() { // from class: def.qt.1
        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what != 1) {
                return false;
            }
            ((qt) message.obj).clear();
            return true;
        }
    });
    private final com.bumptech.glide.l auM;

    public static <Z> qt<Z> b(com.bumptech.glide.l lVar, int i, int i2) {
        return new PreloadTarget<>(lVar, i, i2);
    }

    private qt(com.bumptech.glide.l lVar, int i, int i2) {
        super(i, i2);
        this.auM = lVar;
    }

    @Override // def.qw
    public void a(@NonNull Z z, @Nullable re<? super Z> reVar) {
        aIY.obtainMessage(1, this).sendToTarget();
    }

    void clear() {
        this.auM.d(this);
    }
}
