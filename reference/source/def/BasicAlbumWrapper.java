/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbj
 * 原始类名 : BasicAlbumWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.mimikko.mimikkoui.photo_process.album.api.widget.Widget;
import def.BasicAlbumWrapper;

/* compiled from: BasicAlbumWrapper.java */
/* loaded from: classes3.dex */
public abstract class BasicAlbumWrapper<Returner extends BasicAlbumWrapper, Result, Cancel, Checked> {
    com.mimikko.mimikkoui.photo_process.album.a<Result> cDZ;
    com.mimikko.mimikkoui.photo_process.album.a<Cancel> cEa;

    @Nullable
    Widget cEb;

    @Nullable
    Checked cEc;

    @Nullable
    Checked cEd;

    @NonNull
    final Context mContext;
    int mRequestCode = com.mimikko.mimikkoui.photo_process.album.b.DEFAULT_REQUEST_CODE;
    final Object o;

    public abstract void start();

    bbj(@NonNull Object obj) {
        this.o = obj;
        this.mContext = com.mimikko.mimikkoui.photo_process.album.b.aM(obj);
        this.cEb = Widget.fj(this.mContext);
    }

    public final Returner a(com.mimikko.mimikkoui.photo_process.album.a<Result> aVar) {
        this.cDZ = aVar;
        return this;
    }

    public final Returner onCancel(com.mimikko.mimikkoui.photo_process.album.a<Cancel> aVar) {
        this.cEa = aVar;
        return this;
    }

    public final Returner my(int i) {
        this.mRequestCode = i;
        return this;
    }

    public final Returner a(@Nullable Widget widget) {
        this.cEb = widget;
        return this;
    }

    public final Returner hp(@NonNull String str) {
        this.cEb.hr(str);
        return this;
    }

    public void m(Intent intent) {
        com.mimikko.mimikkoui.photo_process.album.b.a(this.o, intent, this.mRequestCode);
    }
}
