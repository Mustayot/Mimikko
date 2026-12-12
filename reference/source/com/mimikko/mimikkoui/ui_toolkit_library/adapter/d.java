package com.mimikko.mimikkoui.ui_toolkit_library.adapter;

import android.content.Context;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import def.bhs;
import def.bic;
import def.bja;

/* compiled from: DefaultLoadingEmptyBinder.java */
/* loaded from: classes2.dex */
public class d extends a {

    @ColorInt
    private int cWb;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    @NonNull
    protected BaseViewHolder a(@NonNull LayoutInflater layoutInflater, @NonNull ViewGroup viewGroup) {
        return new BaseViewHolder(layoutInflater.inflate(bic.l.include_loading_empty, viewGroup, false));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    protected void a(@NonNull BaseViewHolder baseViewHolder) {
        if (this.cWb != 0) {
            bhs.a((ImageView) baseViewHolder.getView(bic.i.image_empty), this.cWb);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    public void co(Context context) {
        super.co(context);
        this.cWb = bja.auY().avd() ? ContextCompat.getColor(context, bic.f.backgroundLight) : ContextCompat.getColor(context, bic.f.textColorGrayDark);
    }
}
