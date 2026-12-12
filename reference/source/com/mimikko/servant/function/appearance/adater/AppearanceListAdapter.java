package com.mimikko.servant.function.appearance.adater;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.support.annotation.NonNull;
import android.support.graphics.drawable.VectorDrawableCompat;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.servant.b;
import com.mimikko.servant.beans.ServantAppearanceData;
import def.bgr;
import def.bgu;
import def.bid;
import def.bja;

/* loaded from: classes2.dex */
public class AppearanceListAdapter extends BaseRecyclerAdapter<ServantAppearanceData> {
    private ColorStateList cWg;

    public AppearanceListAdapter(@NonNull Context context) {
        super(b.l.item_servant_appearance, null);
        int color;
        int color2;
        boolean avd = bja.auY().avd();
        if (avd) {
            color = bgr.getColor(context, b.f.textColorGrayDark_custom);
        } else {
            color = bgr.getColor(context, b.f.textColorGrayDark);
        }
        if (avd) {
            color2 = bgr.getColor(context, b.f.textColorGrayDarkX_custom);
        } else {
            color2 = bgr.getColor(context, b.f.textColorGrayDarkX);
        }
        this.cWg = bgr.s(R.attr.state_selected, color, color2);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, ServantAppearanceData servantAppearanceData) {
        ImageView imageView = (ImageView) baseViewHolder.getView(b.i.iv_servant_appearance_cover);
        TextView textView = (TextView) baseViewHolder.getView(b.i.tv_servant_appearance_name);
        CheckBox checkBox = (CheckBox) baseViewHolder.getView(b.i.cb_servant_appearance);
        boolean z = servantAppearanceData.getStatus() == 1;
        textView.setText(servantAppearanceData.getDisplayName() + oF(servantAppearanceData.getStatus()));
        textView.setTextColor(this.cWg);
        textView.setSelected(z);
        checkBox.setChecked(z);
        bid.auF().a(this.mContext, servantAppearanceData.getCover(), imageView, imageView.getMeasuredWidth(), imageView.getMeasuredHeight());
        a(this.mContext, checkBox);
    }

    private void a(Context context, CheckBox checkBox) {
        VectorDrawableCompat create = VectorDrawableCompat.create(context.getResources(), b.h.ic_title_not_choice, context.getTheme());
        VectorDrawableCompat create2 = VectorDrawableCompat.create(context.getResources(), b.h.ic_title_choice, context.getTheme());
        create2.setTint(bja.auY().getSkinThemeColor());
        checkBox.setButtonDrawable(bgu.a(R.attr.state_checked, create, create2));
    }

    private String oF(int i) {
        int i2;
        switch (i) {
            case 3:
                i2 = b.n.servant_dialog_vpk_need_download;
                break;
            case 4:
                i2 = b.n.servant_dialog_vpk_need_update;
                break;
            case 5:
                i2 = b.n.servant_dialog_vpk_downloading;
                break;
            case 6:
                i2 = b.n.servant_dialog_vpk_unzipping;
                break;
            case 7:
                i2 = b.n.servant_dialog_vpk_download_failed;
                break;
            case 8:
                i2 = b.n.servant_dialog_vpk_unzip_failed;
                break;
            default:
                i2 = 0;
                break;
        }
        return i2 != 0 ? this.mContext.getString(i2) : "";
    }
}
