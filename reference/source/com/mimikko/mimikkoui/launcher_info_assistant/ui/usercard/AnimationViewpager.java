package com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import def.bak;
import def.ban;
import def.bap;
import def.bgs;
import def.bgt;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class AnimationViewpager extends ViewPager {
    private TextView car;
    private View cwU;
    private View cwV;
    private TextView cwW;
    private TextView cwX;
    private TextView cwY;
    private View.OnClickListener cwZ;
    private View.OnClickListener cxa;
    private List<View> cxb;
    private PagerAdapter cxc;
    private ViewPager.PageTransformer mPageTransformer;

    public AnimationViewpager(@NonNull Context context) {
        this(context, null);
    }

    public AnimationViewpager(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        this.cxb = new ArrayList(2);
        this.cxc = new PagerAdapter() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.AnimationViewpager.1
            @Override // android.support.v4.view.PagerAdapter
            public boolean isViewFromObject(@NonNull View view, @NonNull Object obj) {
                return view == obj;
            }

            @Override // android.support.v4.view.PagerAdapter
            public int getCount() {
                return AnimationViewpager.this.cxb.size();
            }

            @Override // android.support.v4.view.PagerAdapter
            @NonNull
            public Object instantiateItem(@NonNull ViewGroup viewGroup, int i) {
                View view = (View) AnimationViewpager.this.cxb.get(i);
                viewGroup.addView(view);
                return view;
            }

            @Override // android.support.v4.view.PagerAdapter
            public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
                viewGroup.removeView((View) AnimationViewpager.this.cxb.get(i));
            }
        };
        cB(context);
    }

    protected void cB(Context context) {
        this.cwU = LayoutInflater.from(context).inflate(bak.l.item_top_title_layout, (ViewGroup) this, false);
        this.cwX = (TextView) this.cwU.findViewById(bak.i.top_title);
        this.cwY = (TextView) this.cwU.findViewById(bak.i.sub_title);
        this.cxb.add(this.cwU);
        this.cwV = LayoutInflater.from(context).inflate(bak.l.item_top_title_layout, (ViewGroup) this, false);
        this.car = (TextView) this.cwV.findViewById(bak.i.top_title);
        this.cwW = (TextView) this.cwV.findViewById(bak.i.sub_title);
        this.cxb.add(this.cwV);
        this.cwU.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$AnimationViewpager$KkU7yflAtFpBqNHKcYCucNcxzNw
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AnimationViewpager.this.bk(view);
            }
        });
        this.cwV.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$AnimationViewpager$PTspcFMLKsBYAH7MH3gVUYljWdI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AnimationViewpager.this.bB(view);
            }
        });
        setTimeContainer();
        anL();
        this.mPageTransformer = new ban(bgt.dip2px(context, 77.0f));
        setPageTransformer(true, this.mPageTransformer);
        setAdapter(this.cxc);
        setCurrentItem(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bk(View view) {
        if (this.cwZ != null) {
            this.cwZ.onClick(view);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bB(View view) {
        if (this.cxa != null) {
            this.cxa.onClick(view);
        }
    }

    public void setTimeContainer() {
        this.cwX.setText(bgs.fX(getContext()));
        this.cwY.setText(bgs.fY(getContext()));
    }

    private void anL() {
        this.cwW.setText(String.format(getResources().getString(bak.o.hello_label), bap.eM(getContext())));
    }

    public void anM() {
        setCurrentItem(1, true);
    }

    public void anN() {
        setCurrentItem(0, true);
    }

    public boolean anO() {
        return getCurrentItem() == 0;
    }

    public void anP() {
        int currentItem = getCurrentItem();
        requestLayout();
        this.mPageTransformer.transformPage(this.cwU, 0 - currentItem);
        this.mPageTransformer.transformPage(this.cwV, 1 - currentItem);
    }

    public void setTitle(String str) {
        this.car.setText(str);
    }

    public void setSubTitle(String str) {
        this.cwW.setText(str);
    }

    public void setTimeClickListener(View.OnClickListener onClickListener) {
        this.cwZ = onClickListener;
    }

    public void setWelcomeClickListener(View.OnClickListener onClickListener) {
        this.cxa = onClickListener;
    }
}
