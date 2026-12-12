package com.mimikko.mimikkoui.launcher_info_assistant.bangumi;

import android.R;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.support.annotation.NonNull;
import android.support.design.widget.BottomNavigationView;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentPagerAdapter;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.ViewPager;
import android.view.MenuItem;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.b;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.d;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.bak;
import def.bfv;
import def.bgl;
import def.bgr;
import def.bid;
import def.bja;
import def.ff;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

@ff(path = "/bangumi/main")
/* loaded from: classes2.dex */
public class BangumiCenterActivity extends BaseSkinActivity implements BottomNavigationView.OnNavigationItemSelectedListener {
    private static final String TAG = "BangumiCenterActivity";
    public static final String cuP = "which_tab";
    public static final int cuQ = 0;
    public static final int cuR = 1;
    private ViewPager bYc;
    BottomNavigationView cuS;
    b cuT = b.amS();
    List<bfv> mFragments;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bak.l.activity_bangumi_center;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
        this.cuS = (BottomNavigationView) findViewById(bak.i.navigation);
        this.cuS.setOnNavigationItemSelectedListener(this);
        bja auY = bja.auY();
        ColorStateList s = bgr.s(R.attr.state_checked, ContextCompat.getColor(this, auY.avd() ? R.color.white : bak.f.textColorGrayDark), bja.auY().getSkinThemeColor());
        this.cuS.setItemIconTintList(s);
        this.cuS.setItemTextColor(s);
        this.cuS.setBackgroundColor(ContextCompat.getColor(this, !auY.avd() ? bak.f.contentBackgroundWhite : bak.f.contentBackgroundCustom));
        this.bYc = (ViewPager) findViewById(bak.i.view_pager);
        this.mFragments = Arrays.asList(this.cuT, d.anj());
        this.bYc.setAdapter(new a(getSupportFragmentManager(), this.mFragments));
        this.bYc.setCurrentItem(getIntent().getIntExtra("which_tab", 0) == 1 ? 1 : 0);
    }

    @Override // android.support.design.widget.BottomNavigationView.OnNavigationItemSelectedListener
    public boolean onNavigationItemSelected(@NonNull MenuItem menuItem) {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            bgl.d(TAG, "onNavigationItemSelected GuideTaskManager hasGuideUI");
            return false;
        }
        int itemId = menuItem.getItemId();
        if (itemId == bak.i.navigation_bangumi_all) {
            this.bYc.setCurrentItem(0, false);
        } else {
            if (itemId != bak.i.navigation_bangumi_follow) {
                return false;
            }
            this.bYc.setCurrentItem(1, false);
        }
        return true;
    }

    public void setCurrentItem(int i) {
        bgl.d(TAG, "  setCurrentItem  position = " + i);
        this.bYc.setCurrentItem(i, false);
    }

    public int getCurrentItem() {
        return this.bYc.getCurrentItem();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (this.mFragments != null) {
            Iterator<bfv> it = this.mFragments.iterator();
            while (it.hasNext()) {
                it.next().onActivityResult(i, i2, intent);
            }
        }
    }

    static class a extends FragmentPagerAdapter {
        List<bfv> mFragments;

        public a(FragmentManager fragmentManager, List<bfv> list) {
            super(fragmentManager);
            this.mFragments = list;
        }

        @Override // android.support.v4.app.FragmentPagerAdapter
        public Fragment getItem(int i) {
            return this.mFragments.get(i);
        }

        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            if (this.mFragments != null) {
                return this.mFragments.size();
            }
            return 0;
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        int currentItem = this.bYc.getCurrentItem();
        if (this.mFragments != null && currentItem >= 0 && currentItem < this.mFragments.size()) {
            if (this.mFragments.get(currentItem).kR()) {
                return;
            }
            super.onBackPressed();
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        bid.auF().gw(this);
        super.onDestroy();
    }
}
