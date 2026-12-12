package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Context;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.util.SparseIntArray;
import android.view.View;
import com.aleaf.eleastictyview.ElasticityRecyclerView;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.allapps.AllAppsGridAdapter;
import com.android.launcher3.allapps.e;
import com.android.launcher3.k;
import com.mimikko.mimikkoui.launcher3.customization.allapps.SlideBar;
import com.mimikko.mimikkoui.launcher3.customization.allapps.c;
import def.he;
import def.hl;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class MimikkoAllAppRecyclerView extends ElasticityRecyclerView implements SlideBar.a, he.a {
    private int Od;
    private SparseIntArray Pd;
    private SparseIntArray Pe;
    private final int[] cle;
    private List<String> clf;
    private SlideBar clg;
    private c clh;
    private com.mimikko.mimikkoui.launcher3.customization.allapps.a cli;
    private a clj;
    private RecyclerView.OnScrollListener clk;
    private c.a cll;

    public interface a {
        void a(RecyclerView recyclerView, int i);

        void b(boolean z, float f);
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.SlideBar.a
    public List<String> gr(String str) {
        return null;
    }

    protected List<String> gs(String str) {
        return null;
    }

    public MimikkoAllAppRecyclerView(Context context) {
        this(context, null);
    }

    public MimikkoAllAppRecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MimikkoAllAppRecyclerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cle = new int[2];
        this.clf = new ArrayList(4);
        this.Pd = new SparseIntArray();
        this.Pe = new SparseIntArray();
        this.clk = new RecyclerView.OnScrollListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppRecyclerView.1
            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrolled(RecyclerView recyclerView, int i2, int i3) {
                super.onScrolled(recyclerView, i2, i3);
                if (((d) MimikkoAllAppRecyclerView.this.getAdapter()).ajp()) {
                    MimikkoAllAppRecyclerView.this.clg.setVisibility(4);
                } else {
                    MimikkoAllAppRecyclerView.this.clg.setVisibility(0);
                }
                MimikkoAllAppRecyclerView.this.clg.setHighlightLetters(MimikkoAllAppRecyclerView.this.getVisibleSectionNames());
            }

            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i2) {
                super.onScrollStateChanged(recyclerView, i2);
                if (MimikkoAllAppRecyclerView.this.clj != null) {
                    MimikkoAllAppRecyclerView.this.clj.a(recyclerView, i2);
                }
            }
        };
        this.cll = new c.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppRecyclerView.2
            @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.c.a
            public void refresh() {
                MimikkoAllAppRecyclerView.this.clg.setLetters(MimikkoAllAppRecyclerView.this.clh.ajk());
            }
        };
        b(context, attributeSet, i);
    }

    protected void b(Context context, AttributeSet attributeSet, int i) {
        addOnScrollListener(this.clk);
    }

    @Override // android.support.v7.widget.RecyclerView, android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.clh.a(this.cll);
    }

    @Override // com.aleaf.eleastictyview.ElasticityRecyclerView, android.support.v7.widget.RecyclerView, android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.clh.a((c.a) null);
    }

    @Override // android.support.v7.widget.RecyclerView
    public void setAdapter(RecyclerView.Adapter adapter) {
        super.setAdapter(adapter);
        adapter.registerAdapterDataObserver(new RecyclerView.AdapterDataObserver() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppRecyclerView.3
            @Override // android.support.v7.widget.RecyclerView.AdapterDataObserver
            public void onChanged() {
                MimikkoAllAppRecyclerView.this.Pe.clear();
            }
        });
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.SlideBar.a
    public void a(boolean z, float f) {
        if (this.clj != null) {
            this.clj.b(z, f);
        }
        if (z) {
            ba(f);
        }
    }

    protected List<String> getVisibleSectionNames() {
        this.clf.clear();
        int[] visibleSectionRegion = getVisibleSectionRegion();
        for (int i = visibleSectionRegion[0]; i <= visibleSectionRegion[1]; i++) {
            this.clf.add(this.clh.lf(i));
        }
        return this.clf;
    }

    protected int[] getVisibleSectionRegion() {
        LinearLayoutManager linearLayoutManager = (LinearLayoutManager) getLayoutManager();
        this.cle[0] = linearLayoutManager.findFirstVisibleItemPosition();
        this.cle[1] = linearLayoutManager.findLastVisibleItemPosition();
        return this.cle;
    }

    public SlideBar getSlideBar() {
        return this.clg;
    }

    public void setSlideBar(SlideBar slideBar) {
        this.clg = slideBar;
        slideBar.setOnTouchLetterChangeListenner(this);
    }

    public void setApps(c cVar) {
        this.clh = cVar;
        this.cli = new com.mimikko.mimikkoui.launcher3.customization.allapps.a(this, cVar);
    }

    public void ba(float f) {
        if (this.clh.og() == 0) {
            return;
        }
        stopScroll();
        List<e.b> oe = this.clh.oe();
        e.b bVar = oe.get(0);
        int i = 1;
        while (i < oe.size()) {
            e.b bVar2 = oe.get(i);
            if (bVar2.Qx > f) {
                break;
            }
            i++;
            bVar = bVar2;
        }
        this.cli.a(getCurrentScrollY(), getAvailableScrollHeight(), bVar);
    }

    public void a(d dVar) {
        int i = Launcher.S(getContext()).gT().vW;
        this.Pd.put(2, i);
        this.Pd.put(4, i);
    }

    public int getCurrentScrollY() {
        View childAt;
        int position;
        if (this.clh.of().isEmpty() || this.Od == 0 || getChildCount() == 0 || (position = ((LinearLayoutManager) getLayoutManager()).getPosition((childAt = getChildAt(0)))) == -1) {
            return -1;
        }
        return getPaddingTop() + z(this.clh.lg(position).Qw.position, getLayoutManager().getDecoratedTop(childAt));
    }

    public int z(int i, int i2) {
        List<e.a> of = this.clh.of();
        e.a aVar = i < of.size() ? of.get(i) : null;
        int i3 = this.Pe.get(i, -1);
        if (i3 < 0) {
            int i4 = 0;
            for (int i5 = 0; i5 < i; i5++) {
                e.a aVar2 = of.get(i5);
                if (AllAppsGridAdapter.aJ(aVar2.Qq)) {
                    if (aVar != null && aVar.Qq == aVar2.Qq && aVar.Qs == aVar2.Qs) {
                        break;
                    }
                    if (aVar2.Qt == 0) {
                        i4 += this.Pd.get(aVar2.Qq, 0);
                    }
                } else {
                    i4 += this.Pd.get(aVar2.Qq, 0);
                }
            }
            this.Pe.put(i, i4);
            i3 = i4;
        }
        return i3 - i2;
    }

    protected int getAvailableScrollHeight() {
        return ((getPaddingTop() + z(this.clh.of().size(), 0)) - getHeight()) + getPaddingBottom();
    }

    public void setNumAppsPerRow(k kVar, int i) {
        if (this.Od == i) {
            return;
        }
        this.Od = i;
    }

    public void nR() {
        scrollToPosition(0);
    }

    public void nS() {
        nR();
    }

    public void setOnScrollEventListener(a aVar) {
        this.clj = aVar;
    }
}
