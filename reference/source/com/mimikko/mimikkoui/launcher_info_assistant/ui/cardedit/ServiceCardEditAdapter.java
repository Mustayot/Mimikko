package com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit;

import android.widget.ImageView;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseMultiItemQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import def.bak;
import def.bgo;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* loaded from: classes2.dex */
public class ServiceCardEditAdapter extends BaseMultiItemQuickAdapter<com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.a, BaseViewHolder> {
    public a cwq;

    public interface a {
        void onItemMoved(int i, int i2);
    }

    public ServiceCardEditAdapter(List<com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.a> list) {
        super(new ArrayList(list));
        addItemType(1, bak.l.item_service_card_edit_title);
        addItemType(2, bak.l.item_service_card_edit_content);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.a aVar) {
        if (aVar.anv()) {
            baseViewHolder.setText(bak.i.tv_service_edit_title, aVar.bVH);
            return;
        }
        if (aVar.anu()) {
            ImageView imageView = (ImageView) baseViewHolder.getView(bak.i.iv_service_card_edit_point);
            ImageView imageView2 = (ImageView) baseViewHolder.getView(bak.i.iv_service_card_edit_icon);
            ImageView imageView3 = (ImageView) baseViewHolder.getView(bak.i.iv_service_card_edit);
            TextView textView = (TextView) baseViewHolder.getView(bak.i.tv_service_card_edit_name);
            TextView textView2 = (TextView) baseViewHolder.getView(bak.i.tv_service_card_edit_desc);
            imageView2.setImageDrawable(bgo.getDrawable(this.mContext, aVar.cwe.iconResId));
            textView.setText(aVar.cwe.cyg);
            textView2.setText(aVar.cwe.desc);
            imageView3.setImageDrawable(bgo.getDrawable(this.mContext, aVar.ans() ? bak.h.ic_btn_service_card_delete_20dp : bak.h.ic_btn_service_card_add_20dp));
            imageView.setVisibility(aVar.ans() ? aVar.cwg ? 4 : 0 : 8);
            imageView3.setVisibility(aVar.cwg ? 8 : 0);
            baseViewHolder.addOnClickListener(bak.i.iv_service_card_edit);
        }
    }

    public void a(a aVar) {
        this.cwq = aVar;
    }

    public void setData(List<com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.a> list) {
        this.mData.clear();
        this.mData.addAll(list);
    }

    public void onMoved(int i, int i2) {
        if (this.mData == null) {
            return;
        }
        Collections.swap(this.mData, i, i2);
        if (this.cwq != null) {
            this.cwq.onItemMoved(i, i2);
        }
    }
}
