package com.mimikko.schedule.adapters.base;

import android.support.annotation.Nullable;
import com.daimajia.swipe.SwipeLayout;
import com.daimajia.swipe.util.Attributes;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import def.wy;
import def.wz;
import def.xa;
import java.util.List;

/* loaded from: classes2.dex */
public abstract class BaseSwipeRecyclerAdapter<T> extends BaseRecyclerAdapter<T> implements wz, xa {
    public wy aPB;

    public BaseSwipeRecyclerAdapter(int i) {
        super(i);
        this.aPB = new wy(this);
    }

    public BaseSwipeRecyclerAdapter(int i, @Nullable List<T> list) {
        super(i, list);
        this.aPB = new wy(this);
    }

    @Override // def.xa
    public void et(int i) {
        this.aPB.et(i);
    }

    @Override // def.xa
    public void eu(int i) {
        this.aPB.eu(i);
    }

    @Override // def.xa
    public void n(SwipeLayout swipeLayout) {
        this.aPB.n(swipeLayout);
    }

    @Override // def.xa
    public void Gc() {
        this.aPB.Gc();
    }

    @Override // def.xa
    public List<Integer> Gd() {
        return this.aPB.Gd();
    }

    @Override // def.xa
    public List<SwipeLayout> Ge() {
        return this.aPB.Ge();
    }

    @Override // def.xa
    public void o(SwipeLayout swipeLayout) {
        this.aPB.o(swipeLayout);
    }

    @Override // def.xa
    public boolean ev(int i) {
        return this.aPB.ev(i);
    }

    @Override // def.xa
    public Attributes.Mode Gf() {
        return this.aPB.Gf();
    }

    @Override // def.xa
    public void a(Attributes.Mode mode) {
        this.aPB.a(mode);
    }
}
