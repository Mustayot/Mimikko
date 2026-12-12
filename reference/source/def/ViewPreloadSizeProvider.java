/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sa
 * 原始类名 : ViewPreloadSizeProvider
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.view.View;
import com.bumptech.glide.g;
import java.util.Arrays;

/* compiled from: ViewPreloadSizeProvider.java */
/* loaded from: classes.dex */
public class ViewPreloadSizeProvider<T> implements Function.b<T>, qv {
    private int[] aJI;
    private a aJU;

    public sa() {
    }

    public sa(@NonNull View view) {
        this.aJU = new R(view, this);
    }

    @Override // com.bumptech.glide.g.b
    @Nullable
    public int[] b(@NonNull T t, int i, int i2) {
        if (this.aJI == null) {
            return null;
        }
        return Arrays.copyOf(this.aJI, this.aJI.length);
    }

    @Override // def.qv
    public void av(int i, int i2) {
        this.aJI = new int[]{i, i2};
        this.aJU = null;
    }

    public void setView(@NonNull View view) {
        if (this.aJI == null && this.aJU == null) {
            this.aJU = new R(view, this);
        }
    }

    /* compiled from: ViewPreloadSizeProvider.java */
    private static final class R extends ViewTarget<View, Object> {
        @Override // def.qw
        public void a(@NonNull Object obj, @Nullable re<? super Object> reVar) {
        }

        a(@NonNull View view, @NonNull qv qvVar) {
            super(view);
            a(qvVar);
        }
    }
}
