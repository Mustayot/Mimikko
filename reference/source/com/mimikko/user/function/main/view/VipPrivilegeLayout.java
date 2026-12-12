package com.mimikko.user.function.main.view;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView;
import com.mimikko.user.b;
import com.mimikko.user.beans.VipPrivilegeItem;
import com.mimikko.user.beans.VipViewProfile;
import def.bho;
import def.bmc;

/* loaded from: classes2.dex */
public class VipPrivilegeLayout extends LinearLayout {
    private int cQr;
    private LinearLayout drT;
    private TextView drU;
    private VectorCompatTextView drV;
    private VectorCompatTextView drW;
    private VectorCompatTextView drX;
    private VectorCompatTextView drY;
    private VectorCompatTextView drZ;
    private TextView dsa;

    public VipPrivilegeLayout(@NonNull Context context) {
        this(context, null);
    }

    public VipPrivilegeLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public VipPrivilegeLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.drT = (LinearLayout) findViewById(b.i.layout_vip_privilege_parent);
        this.drU = (TextView) findViewById(b.i.tv_vip_privilege_title);
        this.drV = (VectorCompatTextView) findViewById(b.i.tv_vip_privilege_sub_title);
        this.drW = (VectorCompatTextView) findViewById(b.i.tv_vip_item_max_energy);
        this.drX = (VectorCompatTextView) findViewById(b.i.tv_vip_item_extra_exp);
        this.drY = (VectorCompatTextView) findViewById(b.i.tv_vip_item_hour_energy);
        this.drZ = (VectorCompatTextView) findViewById(b.i.tv_vip_item_resign_card);
        this.dsa = (TextView) findViewById(b.i.tv_open_vip_privilege);
        this.dsa.setVisibility(8);
        this.drV.setDrawableTint(getResources().getColor(b.f.textColorGrayDark));
    }

    public void pd(int i) {
        VipViewProfile T = bmc.T(getContext(), i);
        VipPrivilegeItem U = bmc.U(getContext(), i);
        if (i == 0) {
            U = bmc.hr(getContext());
        }
        this.cQr = T.iconTextTint;
        this.dsa.setVisibility(i > 0 ? 8 : 0);
        this.dsa.setText(b.q.open_vip);
        this.drW.setText(cc(b.q.vip_item_msg_max_energy, U.maxEnergy));
        this.drX.setText(cc(b.q.vip_item_extra_exp, U.extraExp));
        this.drY.setText(cc(b.q.vip_item_hour_energy, U.hourEnergy));
        this.drZ.setText(cc(b.q.vip_item_resign_card, U.resignCardCount));
        int i2 = T.iconColorTint;
        this.drW.setDrawableTint(i2);
        this.drX.setDrawableTint(i2);
        this.drY.setDrawableTint(i2);
        this.drZ.setDrawableTint(i2);
    }

    public void aBy() {
        this.dsa.setVisibility(0);
        this.dsa.setText(b.q.vip_upgrade_text);
    }

    public void aBz() {
        this.dsa.setVisibility(8);
    }

    private CharSequence cc(@StringRes int i, int i2) {
        return bho.B(getContext().getString(i, Integer.valueOf(i2)), this.cQr);
    }

    public void setOnClickVipPrivilegeListener(View.OnClickListener onClickListener) {
        this.drT.setOnClickListener(onClickListener);
    }

    public void setOnClickOpenVipListener(View.OnClickListener onClickListener) {
        this.dsa.setOnClickListener(onClickListener);
    }
}
