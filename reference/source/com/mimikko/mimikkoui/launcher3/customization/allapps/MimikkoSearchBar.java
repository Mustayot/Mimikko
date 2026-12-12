package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.RelativeLayout;
import def.aye;
import def.ayg;

/* loaded from: classes2.dex */
public class MimikkoSearchBar extends RelativeLayout implements aye {
    private ayg cms;

    public interface a {
        void ajA();

        void ajx();

        void ajy();

        void ajz();
    }

    public MimikkoSearchBar(Context context) {
        this(context, null);
    }

    public MimikkoSearchBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MimikkoSearchBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        a(context, attributeSet, i);
    }

    protected void a(Context context, AttributeSet attributeSet, int i) {
        this.cms = new ayg(this);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.cms.initialize();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.cms.ahv();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.cms.ajG();
    }

    public void a(c cVar, MimikkoAllAppRecyclerView mimikkoAllAppRecyclerView) {
        this.cms.b(cVar, mimikkoAllAppRecyclerView);
    }

    public void setChildViewTopMargin(int i) {
        this.cms.lp(i);
    }

    public void reset() {
        this.cms.reset();
    }

    public void ot() {
        this.cms.ot();
    }

    @Override // def.aye
    public void setRightIconClickCallback(a aVar) {
        this.cms.setRightIconClickCallback(aVar);
    }

    @Override // def.aye
    public void setSearchBarMode(int i) {
        this.cms.setSearchBarMode(i);
    }

    @Override // def.aye
    public boolean ajw() {
        return this.cms.ajw();
    }

    public String getNewFolderTitle() {
        return this.cms.getNewFolderTitle();
    }
}
