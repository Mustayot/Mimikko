package com.mimikko.mimikkoui.ui_toolkit_library.adapter;

import android.content.Context;
import android.content.res.ColorStateList;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.ViewCompat;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import def.bhs;
import def.bic;
import def.bja;

/* compiled from: DefaultLoadingFailedViewBinder.java */
/* loaded from: classes2.dex */
public class e extends a {
    int cWb;
    int cWc;
    int cvG;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    @NonNull
    protected BaseViewHolder a(@NonNull LayoutInflater layoutInflater, @NonNull ViewGroup viewGroup) {
        return new BaseViewHolder(layoutInflater.inflate(bic.l.include_loading_failed, viewGroup, false));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    protected void a(@NonNull BaseViewHolder baseViewHolder) {
        if (this.cWc != 0) {
            baseViewHolder.setTextColor(bic.i.text_load_failed, this.cWc);
        }
        if (this.cWb != 0) {
            bhs.a((ImageView) baseViewHolder.getView(bic.i.image_no_network), this.cWb);
        }
        View view = baseViewHolder.getView(bic.i.error_btn);
        if (view != null) {
            view.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.adapter.-$$Lambda$e$4_cZIj2nVPMsTKGBys4MXWabuF4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    e.this.cd(view2);
                }
            });
        }
        if (this.cvG != 0) {
            ViewCompat.setBackgroundTintList(view, ColorStateList.valueOf(this.cvG));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cd(View view) {
        if (this.cVL != null) {
            this.cVL.onRefreshed();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.b
    public void co(Context context) {
        boolean z = !bja.auY().avd();
        this.cWb = bja.auY().avd() ? ContextCompat.getColor(context, bic.f.backgroundLight) : ContextCompat.getColor(context, bic.f.textColorGrayDark);
        this.cWc = ContextCompat.getColor(context, z ? bic.f.btnColorGray : bic.f.textColorWhite);
        this.cvG = bja.auY().getSkinThemeColor();
    }
}
