/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bct
 * 原始类名 : BasicPreviewAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bct.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.v4.view.PagerAdapter;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.mimikko.mimikkoui.photo_process.album.widget.photoview.AttacherImageView;
import java.util.List;

/* compiled from: BasicPreviewAdapter.java */
/* loaded from: classes3.dex */
public abstract class BasicPreviewAdapter<T> extends PagerAdapter {
    private List<T> cGP;
    private Context mContext;

    protected abstract boolean a(ImageView imageView, T t, int i);

    @Override // android.support.v4.view.PagerAdapter
    public boolean isViewFromObject(View view, Object obj) {
        return view == obj;
    }

    public bct(Context context, List<T> list) {
        this.mContext = context;
        this.cGP = list;
    }

    @Override // android.support.v4.view.PagerAdapter
    public int getCount() {
        if (this.cGP == null) {
            return 0;
        }
        return this.cGP.size();
    }

    @Override // android.support.v4.view.PagerAdapter
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        AttacherImageView attacherImageView = new AttacherImageView(this.mContext);
        attacherImageView.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        attacherImageView.setAttacher(new com.mimikko.mimikkoui.photo_process.album.widget.photoview.d(attacherImageView));
        a(attacherImageView, this.cGP.get(i), i);
        viewGroup.addView(attacherImageView);
        return attacherImageView;
    }

    @Override // android.support.v4.view.PagerAdapter
    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        viewGroup.removeView((View) obj);
    }
}
