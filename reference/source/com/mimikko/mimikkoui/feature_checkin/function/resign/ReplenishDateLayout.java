package com.mimikko.mimikkoui.feature_checkin.function.resign;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.feature_checkin.beans.RelenishDataBean;
import def.auu;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class ReplenishDateLayout extends FrameLayout {
    private static final int bWq = 7;
    private TextView bWr;
    private TextView bWs;
    private RecyclerView bWt;
    private ReplenishDateAdapter bWu;

    public ReplenishDateLayout(@NonNull Context context) {
        this(context, null);
    }

    public ReplenishDateLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ReplenishDateLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Qz();
        acd();
    }

    private void Qz() {
        LayoutInflater.from(getContext()).inflate(auu.l.layout_replenish_date, this);
        this.bWr = (TextView) findViewById(auu.i.tv_replenish_count);
        this.bWs = (TextView) findViewById(auu.i.tv_current_date);
        this.bWt = (RecyclerView) findViewById(auu.i.rlv_repleenish);
    }

    private void acd() {
        this.bWt.setHasFixedSize(true);
        this.bWt.setNestedScrollingEnabled(true);
        this.bWt.setLayoutManager(new GridLayoutManager(getContext(), 7));
        this.bWu = new ReplenishDateAdapter(new ArrayList());
        this.bWt.setAdapter(this.bWu);
    }

    public void setReplenishCardCount(int i) {
        if (this.bWr != null) {
            this.bWr.setText(i + "");
        }
    }

    public void setReplenishTextColor(int i) {
        this.bWr.setTextColor(i);
    }

    public void setData(List<RelenishDataBean> list) {
        if (this.bWu != null) {
            this.bWu.setNewData(list);
        }
    }

    public void setDateTitle(String str) {
        if (this.bWs != null) {
            this.bWs.setText(str);
        }
    }

    public ReplenishDateAdapter getAdapter() {
        return this.bWu;
    }
}
