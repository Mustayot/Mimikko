/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbh
 * 原始类名 : AlbumMultipleWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Intent;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.ui.AlbumActivity;
import java.util.ArrayList;

/* compiled from: AlbumMultipleWrapper.java */
/* loaded from: classes3.dex */
public class AlbumMultipleWrapper extends BasicChoiceAlbumWrapper<bbh, ArrayList<AlbumFile>, String, ArrayList<AlbumFile>> {

    @IntRange(from = 1, to = 2147483647L)
    private int cDX;
    private com.mimikko.mimikkoui.photo_process.album.e<Long> cDY;

    public bbh(@NonNull Object obj) {
        super(obj);
        this.cDX = Integer.MAX_VALUE;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final bbh u(ArrayList<AlbumFile> arrayList) {
        this.cEc = arrayList;
        return this;
    }

    public bbh mx(@IntRange(from = 1, to = 2147483647L) int i) {
        this.cDX = i;
        return this;
    }

    public bbh a(com.mimikko.mimikkoui.photo_process.album.e<Long> eVar) {
        this.cDY = eVar;
        return this;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // def.bbj
    public void start() {
        AlbumActivity.cEj = this.cEj;
        AlbumActivity.cFf = this.cEk;
        AlbumActivity.cDY = this.cDY;
        AlbumActivity.cFs = this.cDZ;
        AlbumActivity.cFt = this.cEa;
        Intent intent = new Intent(this.mContext, (Class<?>) AlbumActivity.class);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, this.mRequestCode);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDh, this.cEb);
        intent.putParcelableArrayListExtra(com.mimikko.mimikkoui.photo_process.album.b.cDi, (ArrayList) this.cEc);
        intent.putParcelableArrayListExtra(com.mimikko.mimikkoui.photo_process.album.b.cDD, (ArrayList) this.cEd);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDj, 2);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDp, 1);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDs, this.qZ);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDt, this.cEi);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDu, this.cDX);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDC, this.cEl);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDz, this.cEf);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDA, this.cEg);
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDB, this.cEh);
        m(intent);
    }
}
