package com.mimikko.user.adapter;

import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentPagerAdapter;
import java.util.List;

/* compiled from: RegisterFragmentAdapter.java */
/* loaded from: classes2.dex */
public class a extends FragmentPagerAdapter {
    private List<Fragment> caC;

    public a(FragmentManager fragmentManager, List<Fragment> list) {
        super(fragmentManager);
        this.caC = list;
    }

    @Override // android.support.v4.app.FragmentPagerAdapter
    public Fragment getItem(int i) {
        if (this.caC != null) {
            return this.caC.get(i);
        }
        return null;
    }

    @Override // android.support.v4.view.PagerAdapter
    public int getCount() {
        return this.caC.size();
    }
}
