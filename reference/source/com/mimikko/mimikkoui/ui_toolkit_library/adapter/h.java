package com.mimikko.mimikkoui.ui_toolkit_library.adapter;

import android.support.annotation.NonNull;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.ProgressBar;
import com.chad.library.adapter.base.BaseViewHolder;
import def.bhs;
import def.bic;
import def.bja;

/* compiled from: DefaultLoadingViewBinder.java */
/* loaded from: classes2.dex */
public class h extends b {
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    @NonNull
    protected BaseViewHolder a(@NonNull LayoutInflater layoutInflater, @NonNull ViewGroup viewGroup) {
        return new BaseViewHolder(layoutInflater.inflate(bic.l.include_loading_page, viewGroup, false));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    protected void a(@NonNull BaseViewHolder baseViewHolder) {
        bhs.a((ProgressBar) baseViewHolder.getView(bic.i.progressBar), bja.auY().getSkinThemeColor());
    }
}
