/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bee
 * 原始类名 : GalleryPickerUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bee.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import def.R;
import java.util.ArrayList;

/* compiled from: GalleryPickerUtils.java */
/* loaded from: classes3.dex */
public class GalleryPickerUtils {
    /* JADX WARN: Multi-variable type inference failed */
    public static void a(Context context, final bed<ArrayList<AlbumFile>> bedVar) {
        ((bbt) ((bbt) ((bbt) com.mimikko.mimikkoui.photo_process.album.b.fb(context).aqk().hp(context.getString(bbg.n.album_title_selector))).ep(true).a(new com.mimikko.mimikkoui.photo_process.album.a() { // from class: def.-$$Lambda$bee$tWlfbbPG6XFO72pXmrt9ppLliZY
            @Override // com.mimikko.mimikkoui.photo_process.album.a
            public final void onAction(int i, Object obj) {
                bed.this.i(i, (ArrayList) obj);
            }
        })).onCancel(new com.mimikko.mimikkoui.photo_process.album.a() { // from class: def.-$$Lambda$bee$bGWKyTa2raWz_0hnOUYpFA1GsqM
            @Override // com.mimikko.mimikkoui.photo_process.album.a
            public final void onAction(int i, Object obj) {
                bed.this.onCancel(i, (String) obj);
            }
        })).start();
    }
}
