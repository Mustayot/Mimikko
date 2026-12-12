/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbq
 * 原始类名 : GalleryWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Intent;
import com.mimikko.mimikkoui.photo_process.album.ui.GalleryActivity;
import java.util.ArrayList;

/* compiled from: GalleryWrapper.java */
/* loaded from: classes3.dex */
public class GalleryWrapper extends BasicGalleryWrapper<bbq, String, String, String> {
    public bbq(Object obj) {
        super(obj);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // def.bbj
    public void start() {
        GalleryActivity.cFs = this.cDZ;
        GalleryActivity.cFt = this.cEa;
        Intent intent = new Intent(this.mContext, (Class<?>) GalleryActivity.class);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, this.mRequestCode);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDh, this.cEb);
        intent.putStringArrayListExtra(com.mimikko.mimikkoui.photo_process.album.b.cDi, (ArrayList) this.cEc);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDv, this.mCurrentPosition);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDw, this.cEm);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDx, this.cEn);
        m(intent);
    }
}
