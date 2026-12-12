/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcq
 * 原始类名 : AlbumFileAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.support.v7.widget.AppCompatCheckBox;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import def.R;
import java.util.List;

/* compiled from: AlbumFileAdapter.java */
/* loaded from: classes3.dex */
public class AlbumFileAdapter extends RecyclerView.Adapter<RecyclerView.ViewHolder> {
    private static final int TYPE_IMAGE = 2;
    private static final int TYPE_VIDEO = 3;
    private static final int cGD = 1;
    private final int cFQ;
    private bcf cFz;
    private final int cGE;
    private final boolean cGF;
    private final ColorStateList cGG;
    private bcf cGH;
    private bce cGI;
    private List<AlbumFile> cGl;
    private final LayoutInflater mInflater;

    public bcq(Context context, int i, boolean z, int i2, ColorStateList colorStateList) {
        this.mInflater = LayoutInflater.from(context);
        this.cGF = z;
        this.cGE = i;
        this.cFQ = i2;
        this.cGG = colorStateList;
    }

    public void ah(List<AlbumFile> list) {
        this.cGl = list;
        super.notifyDataSetChanged();
    }

    public void a(bcf bcfVar) {
        this.cGH = bcfVar;
    }

    public void b(bcf bcfVar) {
        this.cFz = bcfVar;
    }

    public void a(bce bceVar) {
        this.cGI = bceVar;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        boolean z = this.cGF;
        if (this.cGl == null) {
            return z ? 1 : 0;
        }
        return (z ? 1 : 0) + this.cGl.size();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        if (i == 0) {
            return this.cGF ? 1 : 2;
        }
        if (this.cGF) {
            i--;
        }
        return this.cGl.get(i).aqc() == 2 ? 3 : 2;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public RecyclerView.ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        switch (i) {
            case 1:
                return new R(this.mInflater.inflate(bbg.k.album_item_content_button, viewGroup, false), this.cGE, this.cGF, this.cGH);
            case 2:
                return new ArchTaskExecutor(this.mInflater.inflate(bbg.k.album_item_content_image, viewGroup, false), this.cGE, this.cGF, this.cFQ, this.cGG, this.cFz, this.cGI);
            default:
                return new DefaultTaskExecutor(this.mInflater.inflate(bbg.k.album_item_content_video, viewGroup, false), this.cGE, this.cGF, this.cFQ, this.cGG, this.cFz, this.cGI);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i) {
        switch (getItemViewType(i)) {
            case 1:
                break;
            case 2:
                ((b) viewHolder).f(this.cGl.get(viewHolder.getAdapterPosition() - (this.cGF ? 1 : 0)));
                break;
            default:
                c cVar = (c) viewHolder;
                cVar.f(this.cGl.get(viewHolder.getAdapterPosition() - (this.cGF ? 1 : 0)));
                break;
        }
    }

    /* compiled from: AlbumFileAdapter.java */
    private static class R extends RecyclerView.ViewHolder implements View.OnClickListener {
        private final bcf cFz;
        private final boolean cGF;

        a(View view, int i, boolean z, bcf bcfVar) {
            super(view);
            view.getLayoutParams().height = i;
            this.cGF = z;
            this.cFz = bcfVar;
            view.setOnClickListener(this);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.cFz == null || view != this.itemView) {
                return;
            }
            this.cFz.onItemClick(view, getAdapterPosition() - (this.cGF ? 1 : 0));
        }
    }

    /* compiled from: AlbumFileAdapter.java */
    private static class ArchTaskExecutor extends RecyclerView.ViewHolder implements View.OnClickListener {
        private final int cFQ;
        private final bcf cFz;
        private final int cGE;
        private final boolean cGF;
        private final bce cGI;
        private ImageView cGJ;
        private FrameLayout cGK;
        private AppCompatCheckBox cGi;
        private FrameLayout cGj;

        b(View view, int i, boolean z, int i2, ColorStateList colorStateList, bcf bcfVar, bce bceVar) {
            super(view);
            view.getLayoutParams().height = i;
            this.cGE = i;
            this.cGF = z;
            this.cFQ = i2;
            this.cFz = bcfVar;
            this.cGI = bceVar;
            this.cGJ = (ImageView) view.findViewById(bbg.h.iv_album_content_image);
            this.cGK = (FrameLayout) view.findViewById(bbg.h.layout_album_check);
            this.cGi = (AppCompatCheckBox) view.findViewById(bbg.h.cb_album_check);
            this.cGj = (FrameLayout) view.findViewById(bbg.h.layout_layer);
            view.setOnClickListener(this);
            this.cGK.setOnClickListener(this);
            this.cGj.setOnClickListener(this);
            if (this.cFQ == 1) {
                this.cGi.setVisibility(0);
                this.cGi.setSupportButtonTintList(colorStateList);
            } else {
                this.cGi.setVisibility(8);
            }
        }

        void f(AlbumFile albumFile) {
            this.cGi.setChecked(albumFile.isChecked());
            com.mimikko.mimikkoui.photo_process.album.b.apT().apU().a(this.cGJ, albumFile, this.cGE, this.cGE);
            this.cGj.setVisibility(albumFile.isEnable() ? 8 : 0);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (view == this.itemView) {
                switch (this.cFQ) {
                    case 1:
                        if (this.cFz != null) {
                            this.cFz.onItemClick(view, getAdapterPosition() - (this.cGF ? 1 : 0));
                            break;
                        }
                        break;
                    case 2:
                        if (this.cGI != null) {
                            this.cGi.toggle();
                            this.cGI.a(this.cGi, getAdapterPosition() - (this.cGF ? 1 : 0), this.cGi.isChecked());
                            break;
                        }
                        break;
                }
            }
            if (view == this.cGK) {
                this.cGi.toggle();
                if (this.cGI != null) {
                    this.cGI.a(this.cGi, getAdapterPosition() - (this.cGF ? 1 : 0), this.cGi.isChecked());
                    return;
                }
                return;
            }
            if (view != this.cGj || this.cFz == null) {
                return;
            }
            this.cFz.onItemClick(view, getAdapterPosition() - (this.cGF ? 1 : 0));
        }
    }

    /* compiled from: AlbumFileAdapter.java */
    private static class DefaultTaskExecutor extends RecyclerView.ViewHolder implements View.OnClickListener {
        private final int cFQ;
        private final bcf cFz;
        private final int cGE;
        private final boolean cGF;
        private final bce cGI;
        private ImageView cGJ;
        private FrameLayout cGK;
        private TextView cGh;
        private AppCompatCheckBox cGi;
        private FrameLayout cGj;

        c(View view, int i, boolean z, int i2, ColorStateList colorStateList, bcf bcfVar, bce bceVar) {
            super(view);
            view.getLayoutParams().height = i;
            this.cGE = i;
            this.cGF = z;
            this.cFQ = i2;
            this.cFz = bcfVar;
            this.cGI = bceVar;
            this.cGJ = (ImageView) view.findViewById(bbg.h.iv_album_content_image);
            this.cGK = (FrameLayout) view.findViewById(bbg.h.layout_album_check);
            this.cGi = (AppCompatCheckBox) view.findViewById(bbg.h.cb_album_check);
            this.cGh = (TextView) view.findViewById(bbg.h.tv_duration);
            this.cGj = (FrameLayout) view.findViewById(bbg.h.layout_layer);
            view.setOnClickListener(this);
            this.cGK.setOnClickListener(this);
            this.cGj.setOnClickListener(this);
            if (this.cFQ == 1) {
                this.cGi.setVisibility(0);
                this.cGi.setSupportButtonTintList(colorStateList);
            } else {
                this.cGi.setVisibility(8);
            }
        }

        void f(AlbumFile albumFile) {
            com.mimikko.mimikkoui.photo_process.album.b.apT().apU().a(this.cGJ, albumFile, this.cGE, this.cGE);
            this.cGi.setChecked(albumFile.isChecked());
            this.cGh.setText(bcv.cy(albumFile.getDuration()));
            this.cGj.setVisibility(albumFile.isEnable() ? 8 : 0);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (view == this.itemView) {
                switch (this.cFQ) {
                    case 1:
                        if (this.cFz != null) {
                            this.cFz.onItemClick(view, getAdapterPosition() - (this.cGF ? 1 : 0));
                            break;
                        }
                        break;
                    case 2:
                        if (this.cGI != null) {
                            this.cGi.toggle();
                            this.cGI.a(this.cGi, getAdapterPosition() - (this.cGF ? 1 : 0), this.cGi.isChecked());
                            break;
                        }
                        break;
                }
            }
            if (view == this.cGK) {
                this.cGi.toggle();
                if (this.cGI != null) {
                    this.cGI.a(this.cGi, getAdapterPosition() - (this.cGF ? 1 : 0), this.cGi.isChecked());
                    return;
                }
                return;
            }
            if (view != this.cGj || this.cFz == null) {
                return;
            }
            this.cFz.onItemClick(view, getAdapterPosition() - (this.cGF ? 1 : 0));
        }
    }
}
