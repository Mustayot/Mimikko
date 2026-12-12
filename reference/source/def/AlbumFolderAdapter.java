/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcs
 * 原始类名 : AlbumFolderAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.support.v7.widget.AppCompatRadioButton;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.AlbumFolder;
import def.R;
import java.util.ArrayList;
import java.util.List;

/* compiled from: AlbumFolderAdapter.java */
/* loaded from: classes3.dex */
public class AlbumFolderAdapter extends RecyclerView.Adapter<a> {
    private List<AlbumFolder> cFx;
    private bcf cFz;
    private ColorStateList cGG;
    private int cGL = bcw.dip2px(80.0f);
    private LayoutInflater mInflater;

    public bcs(Context context, List<AlbumFolder> list, ColorStateList colorStateList) {
        this.mInflater = LayoutInflater.from(context);
        this.cGG = colorStateList;
        this.cFx = list;
    }

    public void b(bcf bcfVar) {
        this.cFz = bcfVar;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: m, reason: merged with bridge method [inline-methods] */
    public a onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new R(this.mInflater.inflate(bbg.k.album_item_dialog_folder, viewGroup, false), this.cGL, this.cGG, new OnItemClickListener() { // from class: def.bcs.1
            private int cGM = 0;

            @Override // def.bcf
            public void onItemClick(View view, int i2) {
                if (bcs.this.cFz != null) {
                    bcs.this.cFz.onItemClick(view, i2);
                }
                AlbumFolder albumFolder = (AlbumFolder) bcs.this.cFx.get(i2);
                if (albumFolder.isChecked()) {
                    return;
                }
                albumFolder.setChecked(true);
                ((AlbumFolder) bcs.this.cFx.get(this.cGM)).setChecked(false);
                bcs.this.notifyItemChanged(this.cGM);
                bcs.this.notifyItemChanged(i2);
                this.cGM = i2;
            }
        });
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(a aVar, int i) {
        aVar.a(this.cFx.get(aVar.getAdapterPosition()));
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        if (this.cFx == null) {
            return 0;
        }
        return this.cFx.size();
    }

    /* compiled from: AlbumFolderAdapter.java */
    static class R extends RecyclerView.ViewHolder implements View.OnClickListener {
        private TextView cBe;
        private bcf cFz;
        private ImageView cGJ;
        private int cGL;
        private AppCompatRadioButton cGO;

        private a(View view, int i, ColorStateList colorStateList, bcf bcfVar) {
            super(view);
            this.cGL = i;
            this.cFz = bcfVar;
            this.cGJ = (ImageView) view.findViewById(bbg.h.iv_gallery_preview_image);
            this.cBe = (TextView) view.findViewById(bbg.h.tv_gallery_preview_title);
            this.cGO = (AppCompatRadioButton) view.findViewById(bbg.h.rb_gallery_preview_check);
            view.setOnClickListener(this);
            this.cGO.setSupportButtonTintList(colorStateList);
        }

        public void a(AlbumFolder albumFolder) {
            ArrayList<AlbumFile> aqd = albumFolder.aqd();
            this.cBe.setText("(" + aqd.size() + ") " + albumFolder.getName());
            this.cGO.setChecked(albumFolder.isChecked());
            com.mimikko.mimikkoui.photo_process.album.b.apT().apU().a(this.cGJ, aqd.get(0), this.cGL, this.cGL);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.cFz != null) {
                this.cFz.onItemClick(view, getAdapterPosition());
            }
        }
    }
}
