/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbk
 * 原始类名 : BasicCameraWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.BasicCameraWrapper;

/* compiled from: BasicCameraWrapper.java */
/* loaded from: classes3.dex */
public abstract class BasicCameraWrapper<Returner extends BasicCameraWrapper> {
    com.mimikko.mimikkoui.photo_process.album.a<String> cDZ;
    com.mimikko.mimikkoui.photo_process.album.a<String> cEa;

    @Nullable
    String cEe;

    @NonNull
    final Context mContext;
    int mRequestCode;
    final Object o;

    public abstract void start();

    public bbk(@NonNull Object obj) {
        this.o = obj;
        this.mContext = com.mimikko.mimikkoui.photo_process.album.b.aM(obj);
    }

    public final Returner b(com.mimikko.mimikkoui.photo_process.album.a<String> aVar) {
        this.cDZ = aVar;
        return this;
    }

    public final Returner onCancel(com.mimikko.mimikkoui.photo_process.album.a<String> aVar) {
        this.cEa = aVar;
        return this;
    }

    public Returner mz(int i) {
        this.mRequestCode = i;
        return this;
    }

    public Returner hq(@Nullable String str) {
        this.cEe = str;
        return this;
    }

    public void m(Intent intent) {
        com.mimikko.mimikkoui.photo_process.album.b.a(this.o, intent, this.mRequestCode);
    }
}
