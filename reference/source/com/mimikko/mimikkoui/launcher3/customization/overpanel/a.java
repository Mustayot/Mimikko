package com.mimikko.mimikkoui.launcher3.customization.overpanel;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.v4.view.PagerAdapter;
import android.util.Pair;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.launcher3.customization.overpanel.CellBottomPanel;
import com.mimikko.mimikkoui.launcher3.customization.overpanel.d;
import java.util.ArrayList;
import java.util.List;

/* compiled from: BaseBottomPanelAdapter.java */
/* loaded from: classes2.dex */
public abstract class a<MODEL> extends PagerAdapter implements d.a {
    protected Context context;
    protected int crf;
    protected List<MODEL> crg;
    protected CellBottomPanel.a cri;
    protected int numColumns;
    protected List<Integer> crh = new ArrayList(2);
    protected d clR = new d();

    protected abstract ViewGroup a(Pair<ViewGroup, List<View>> pair, int i, int i2);

    @Override // com.mimikko.mimikkoui.launcher3.customization.overpanel.d.a
    public abstract View ajl();

    @Override // com.mimikko.mimikkoui.launcher3.customization.overpanel.d.a
    public abstract ViewGroup ajm();

    protected abstract View b(View view, MODEL model);

    @Override // android.support.v4.view.PagerAdapter
    public boolean isViewFromObject(@NonNull View view, @NonNull Object obj) {
        return view == obj;
    }

    public a(Context context, CellBottomPanel.a aVar, List<MODEL> list) {
        this.crg = list;
        this.cri = aVar;
        this.context = context;
        this.clR.a(this);
    }

    @Override // android.support.v4.view.PagerAdapter
    public int getCount() {
        return this.crh.size();
    }

    @Override // android.support.v4.view.PagerAdapter
    @NonNull
    public Object instantiateItem(@NonNull ViewGroup viewGroup, int i) {
        ViewGroup lI = lI(i);
        viewGroup.addView(lI, lI.getLayoutParams());
        return lI;
    }

    @Override // android.support.v4.view.PagerAdapter
    public void destroyItem(@NonNull ViewGroup viewGroup, int i, @NonNull Object obj) {
        ViewGroup viewGroup2 = (ViewGroup) obj;
        viewGroup.removeView(viewGroup2);
        this.clR.p(viewGroup2);
    }

    protected void aL(List<MODEL> list) {
        this.crh.clear();
        int i = 0;
        int size = (list.size() / this.crf) + (list.size() % this.crf == 0 ? 0 : 1);
        while (i < size) {
            int i2 = i + 1;
            this.crh.add(Integer.valueOf(Math.min(this.crf * i2, list.size()) - (this.crf * i)));
            i = i2;
        }
    }

    protected ViewGroup lI(int i) {
        int intValue = this.crh.get(i).intValue();
        Pair<ViewGroup, List<View>> lM = this.clR.lM(intValue);
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            i2 += this.crh.get(i3).intValue();
        }
        return a(lM, i2, intValue + i2);
    }

    public void bx(int i, int i2) {
        this.numColumns = i;
        this.crf = i2;
        aL(this.crg);
    }

    public d alG() {
        return this.clR;
    }
}
