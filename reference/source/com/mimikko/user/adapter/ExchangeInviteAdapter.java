package com.mimikko.user.adapter;

import android.content.Context;
import android.support.annotation.Nullable;
import android.widget.ImageView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.ui_toolkit_library.button.StateButton;
import com.mimikko.mimikkoui.ui_toolkit_library.image.b;
import com.mimikko.user.b;
import com.mimikko.user.beans.InviteExchangeItem;
import def.atp;
import def.bja;
import java.util.List;

/* loaded from: classes2.dex */
public class ExchangeInviteAdapter extends BaseQuickAdapter<InviteExchangeItem, BaseViewHolder> {
    private Context context;
    private int dlC;
    private int dlD;
    private bja dlE;
    private int skinThemeColor;

    public ExchangeInviteAdapter(Context context, int i, @Nullable List<InviteExchangeItem> list, int i2) {
        super(i, list);
        this.context = context;
        this.dlC = i2;
        this.dlE = bja.auY();
        this.skinThemeColor = this.dlE.getSkinThemeColor();
        this.dlD = this.dlE.avh();
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter, android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return super.getItemCount();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, InviteExchangeItem inviteExchangeItem) {
        if (inviteExchangeItem.getUrl() != null) {
            b.auE().a(this.mContext, inviteExchangeItem.getUrl().replace("\\\\", atp.bKk), (ImageView) baseViewHolder.getView(b.i.exchange_img));
        }
        baseViewHolder.setText(b.i.exchange_name, inviteExchangeItem.getName());
        baseViewHolder.setText(b.i.exchange_times, inviteExchangeItem.getNeedExchangeCount() + "次");
        StateButton stateButton = (StateButton) baseViewHolder.getView(b.i.exchange_state);
        stateButton.setEnabled(inviteExchangeItem.isHasExchange() ^ true);
        if (inviteExchangeItem.isHasExchange()) {
            stateButton.setText(this.context.getString(b.q.item_own));
        } else {
            stateButton.setText(this.context.getString(b.q.item_not_own));
            baseViewHolder.addOnClickListener(b.i.exchange_state);
        }
        stateButton.setNormalBackgroundColor(this.skinThemeColor);
        stateButton.setPressedBackgroundColor(this.dlD);
    }

    public void oP(int i) {
        this.dlC = i;
    }
}
