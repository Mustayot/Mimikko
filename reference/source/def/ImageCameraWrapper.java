/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbr
 * 原始类名 : ImageCameraWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Intent;
import android.support.annotation.NonNull;
import com.mimikko.mimikkoui.photo_process.album.ui.CameraActivity;

/* compiled from: ImageCameraWrapper.java */
/* loaded from: classes3.dex */
public class ImageCameraWrapper extends BasicCameraWrapper<bbr> {
    public bbr(@NonNull Object obj) {
        super(obj);
    }

    @Override // def.bbk
    public void start() {
        CameraActivity.cFs = this.cDZ;
        CameraActivity.cFt = this.cEa;
        Intent intent = new Intent(this.mContext, (Class<?>) CameraActivity.class);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, this.mRequestCode);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDj, 0);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDy, this.cEe);
        m(intent);
    }
}
