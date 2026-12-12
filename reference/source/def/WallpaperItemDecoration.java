/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmn
 * 原始类名 : WallpaperItemDecoration
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Rect;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.mimikko.wallpaper.adapters.WallpaperMainAdapter;
import com.mimikko.wallpaper.beans.WallpaperLibItem;
import def.R;
import java.util.List;

/* compiled from: WallpaperItemDecoration.java */
/* loaded from: classes3.dex */
public class WallpaperItemDecoration extends RecyclerView.ItemDecoration {
    private int cqo;

    public bmn(int i) {
        this.cqo = i;
    }

    @Override // android.support.v7.widget.RecyclerView.ItemDecoration
    public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
        int childLayoutPosition = recyclerView.getChildLayoutPosition(view);
        List<WallpaperLibItem> data = ((WallpaperMainAdapter) recyclerView.getAdapter()).getData();
        if (data.size() == 0) {
        }
        int position = data.get(childLayoutPosition).getPosition();
        if (position == -1) {
            if (data.get(childLayoutPosition).getType() != WallpaperLibItem.Type.TITLE) {
                if (data.get(childLayoutPosition).getType() == WallpaperLibItem.Type.SPECIAL) {
                    rect.set(0, this.cqo, 0, this.cqo);
                    return;
                }
                return;
            } else if (childLayoutPosition == 0) {
                rect.set(0, this.cqo + 1, 0, 0);
                return;
            } else {
                rect.set(0, view.getContext().getResources().getDimensionPixelOffset(bmh.g.item_line_space) + 1, 0, 0);
                return;
            }
        }
        switch (position) {
            case 0:
                rect.set(this.cqo, this.cqo, this.cqo / 2, this.cqo);
                break;
            case 1:
                rect.set(this.cqo / 2, this.cqo, this.cqo, this.cqo);
                break;
            case 2:
                rect.set(this.cqo, 0, this.cqo / 3, this.cqo);
                break;
            case 3:
                rect.set((this.cqo * 2) / 3, 0, (this.cqo * 2) / 3, this.cqo);
                break;
            case 4:
                rect.set(this.cqo / 3, 0, this.cqo, this.cqo);
                break;
        }
    }
}
