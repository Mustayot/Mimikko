package com.mimikko.mimikkoui.ui_toolkit_library.adapter;

import android.content.Context;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import def.bhs;
import def.bic;
import def.bja;

/* compiled from: DefaultLoadingJobBinder.java */
/* loaded from: classes2.dex */
public class f extends a {

    @ColorInt
    private int cWb;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    @NonNull
    protected BaseViewHolder a(@NonNull LayoutInflater layoutInflater, @NonNull ViewGroup viewGroup) {
        int color;
        View inflate = layoutInflater.inflate(bic.l.include_loading_no_job, viewGroup, false);
        if (bja.auY().avd()) {
            color = ContextCompat.getColor(inflate.getContext(), bic.f.backgroundLight);
        } else {
            color = ContextCompat.getColor(inflate.getContext(), bic.f.textColorGrayDark);
        }
        this.cWb = color;
        return new BaseViewHolder(inflate);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    protected void a(@NonNull BaseViewHolder baseViewHolder) {
        if (this.cWb != 0) {
            baseViewHolder.setTextColor(bic.i.text_no_job, this.cWb);
            bhs.a((ImageView) baseViewHolder.getView(bic.i.image_no_job), this.cWb);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    public void co(Context context) {
        int color;
        super.co(context);
        if (bja.auY().avd()) {
            color = ContextCompat.getColor(context, bic.f.backgroundLight);
        } else {
            color = ContextCompat.getColor(context, bic.f.textColorGrayDark);
        }
        this.cWb = color;
    }
}
