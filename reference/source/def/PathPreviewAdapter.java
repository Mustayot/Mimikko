/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcu
 * 原始类名 : PathPreviewAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.widget.ImageView;
import java.util.List;

/* compiled from: PathPreviewAdapter.java */
/* loaded from: classes3.dex */
public class PathPreviewAdapter extends BasicPreviewAdapter<String> {
    public bcu(Context context, List<String> list) {
        super(context, list);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.bct
    public boolean a(ImageView imageView, String str, int i) {
        com.mimikko.mimikkoui.photo_process.album.b.apT().apU().a(imageView, str, bcw.cGQ, bcw.cGR);
        return true;
    }
}
