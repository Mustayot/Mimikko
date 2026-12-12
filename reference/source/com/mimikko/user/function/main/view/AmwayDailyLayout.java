package com.mimikko.user.function.main.view;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.constraint.ConstraintLayout;
import android.support.v7.widget.AppCompatImageView;
import android.util.AttributeSet;
import android.view.View;
import android.widget.TextView;
import com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView;
import com.mimikko.user.b;
import def.bid;
import def.blk;
import java.util.List;
import skin.support.widget.a;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class AmwayDailyLayout extends ConstraintLayout implements g {
    private a cnK;
    private VectorCompatTextView drM;
    private VectorCompatTextView drN;
    private AppCompatImageView drO;
    private TextView drP;
    private TextView drQ;
    private TextView drR;
    private TextView drS;

    public AmwayDailyLayout(@NonNull Context context) {
        this(context, null);
    }

    public AmwayDailyLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AmwayDailyLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, i);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.drM = (VectorCompatTextView) findViewById(b.i.tv_amway_daily_history);
        this.drO = (AppCompatImageView) findViewById(b.i.iv_amway_daily_preview);
        this.drP = (TextView) findViewById(b.i.tv_amway_daily_name);
        this.drQ = (TextView) findViewById(b.i.tv_amway_daily_summary);
        this.drR = (TextView) findViewById(b.i.tv_amway_daily_tag);
        this.drS = (TextView) findViewById(b.i.tv_amway_daily_type);
        this.drN = (VectorCompatTextView) findViewById(b.i.tv_amway_daily_vip_exclusive);
        this.drN.setVisibility(8);
        this.drM.setVisibility(8);
    }

    public void fz(boolean z) {
        this.drN.setVisibility(z ? 8 : 0);
        this.drM.setVisibility(z ? 0 : 8);
    }

    public void setOnClickTodayAmwayListener(View.OnClickListener onClickListener) {
        this.drO.setOnClickListener(onClickListener);
    }

    public void setOnClickHistoryAmwayListener(View.OnClickListener onClickListener) {
        this.drM.setOnClickListener(onClickListener);
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        if (this.cnK != null) {
            this.cnK.onSetBackgroundResource(i);
        }
    }

    public void a(blk blkVar) {
        bid.auF().a(getContext(), blkVar.getPictureUrl(), this.drO);
        this.drQ.setText(blkVar.getTitle());
        List<String> tags = blkVar.getTags();
        if (tags == null || tags.size() <= 0) {
            return;
        }
        this.drR.setText(tags.get(0));
        this.drS.setText(tags.get(1));
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.cnK != null) {
            this.cnK.aeq();
        }
    }
}
