/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbu
 * 原始类名 : VideoCameraWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Intent;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import com.mimikko.mimikkoui.photo_process.album.ui.CameraActivity;

/* compiled from: VideoCameraWrapper.java */
/* loaded from: classes3.dex */
public class VideoCameraWrapper extends BasicCameraWrapper<bbu> {

    @IntRange(from = 0, to = 1)
    private int cEf;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEg;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEh;

    public bbu(@NonNull Object obj) {
        super(obj);
        this.cEf = 1;
        this.cEg = bzw.MAX_VALUE;
        this.cEh = bzw.MAX_VALUE;
    }

    public bbu mG(@IntRange(from = 0, to = 1) int i) {
        this.cEf = i;
        return this;
    }

    public bbu cw(@IntRange(from = 1, to = Long.MAX_VALUE) long j) {
        this.cEg = j;
        return this;
    }

    public bbu cx(@IntRange(from = 1, to = Long.MAX_VALUE) long j) {
        this.cEh = j;
        return this;
    }

    @Override // def.bbk
    public void start() {
        CameraActivity.cFs = this.cDZ;
        CameraActivity.cFt = this.cEa;
        Intent intent = new Intent(this.mContext, (Class<?>) CameraActivity.class);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, this.mRequestCode);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDj, 1);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDy, this.cEe);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDz, this.cEf);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDA, this.cEg);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDB, this.cEh);
        m(intent);
    }
}
