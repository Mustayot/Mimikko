package com.mimikko.common.ui.search_history;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.common.c;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import def.bhs;
import def.bja;

/* loaded from: classes.dex */
public class SearchHistoryAdapter extends BaseRecyclerAdapter<String> {
    int btl;

    public SearchHistoryAdapter(@NonNull Context context) {
        super(c.l.item_search_history_keys);
        this.btl = ContextCompat.getColor(context, bja.auY().avd() ? c.f.textColorGrayDark_custom : c.f.textColorGrayDark);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter
    public void co(Context context) {
        super.co(context);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, String str) {
        baseViewHolder.setText(c.i.history_info, str).addOnClickListener(c.i.history_delete);
        if (this.btl != 0) {
            bhs.a((ImageView) baseViewHolder.getView(c.i.history_logo), this.btl);
            bhs.a((ImageView) baseViewHolder.getView(c.i.history_delete), this.btl);
        }
    }
}
