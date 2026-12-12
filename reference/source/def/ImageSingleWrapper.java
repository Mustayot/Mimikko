/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbt
 * 原始类名 : ImageSingleWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Intent;
import android.support.annotation.NonNull;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.ui.AlbumActivity;
import java.util.ArrayList;

/* compiled from: ImageSingleWrapper.java */
/* loaded from: classes3.dex */
public final class ImageSingleWrapper extends BasicChoiceWrapper<bbt, ArrayList<AlbumFile>, String, AlbumFile> {
    public bbt(@NonNull Object obj) {
        super(obj);
    }

    @Override // def.bbj
    public void start() {
        AlbumActivity.cEj = this.cEj;
        AlbumActivity.cFf = this.cEk;
        AlbumActivity.cFs = this.cDZ;
        AlbumActivity.cFt = this.cEa;
        Intent intent = new Intent(this.mContext, (Class<?>) AlbumActivity.class);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, this.mRequestCode);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDh, this.cEb);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDj, 0);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDp, 2);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDs, this.qZ);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDt, this.cEi);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDu, 1);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDC, this.cEl);
        m(intent);
    }
}
