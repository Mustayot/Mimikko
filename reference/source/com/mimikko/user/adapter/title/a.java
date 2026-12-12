package com.mimikko.user.adapter.title;

import android.content.Context;
import android.text.TextUtils;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.chad.library.adapter.base.provider.BaseItemProvider;
import com.mimikko.user.b;

/* compiled from: ContentItemProvider.java */
/* loaded from: classes2.dex */
public class a extends BaseItemProvider<TitleMultipleEntity, BaseViewHolder> {
    private int[] dlF;
    private Context mContext;

    @Override // com.chad.library.adapter.base.provider.BaseItemProvider
    public int viewType() {
        return 200;
    }

    public a(Context context, int[] iArr) {
        this.mContext = context;
        this.dlF = iArr;
    }

    @Override // com.chad.library.adapter.base.provider.BaseItemProvider
    public int layout() {
        return b.l.item_user_title;
    }

    @Override // com.chad.library.adapter.base.provider.BaseItemProvider
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, TitleMultipleEntity titleMultipleEntity, int i) {
        baseViewHolder.setIsRecyclable(false);
        if (i == this.dlF[0] || i == this.dlF[1] || i == this.dlF[2]) {
            baseViewHolder.getView(b.i.title_dividing_line).setVisibility(8);
        }
        baseViewHolder.setText(b.i.user_title_name, titleMultipleEntity.content.getName()).setText(b.i.user_title_get_way, titleMultipleEntity.content.getAccess()).setText(b.i.user_title_desc, titleMultipleEntity.content.getDescription());
        if (TextUtils.isEmpty(titleMultipleEntity.content.getAccess())) {
            baseViewHolder.getView(b.i.user_title_get_way).setVisibility(8);
        }
        if (this.dlF[2] == -1 || i < this.dlF[2]) {
            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().b(this.mContext, titleMultipleEntity.content.getIconUrl(), (ImageView) baseViewHolder.getView(b.i.user_title_icon));
        } else {
            com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().d(this.mContext, titleMultipleEntity.content.getIconUrl(), (ImageView) baseViewHolder.getView(b.i.user_title_icon));
        }
    }
}
