package com.mimikko.user.function.main;

import android.R;
import android.annotation.SuppressLint;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.design.internal.BottomNavigationItemView;
import android.support.design.widget.BottomNavigationView;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentPagerAdapter;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.ViewPager;
import android.text.TextUtils;
import android.view.Menu;
import android.view.MenuItem;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.user.b;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.UserVipInfo;
import com.mimikko.user.beans.UserVipInfoBean;
import com.mimikko.user.function.main.b;
import def.bfw;
import def.bgl;
import def.bgr;
import def.bgs;
import def.bhe;
import def.bhr;
import def.bja;
import def.blo;
import def.bma;
import def.bmc;
import def.ff;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

@ff(eV = 1, path = "/user/center")
/* loaded from: classes2.dex */
public class UserCenterActivity extends BaseSkinActivity implements BottomNavigationView.OnNavigationItemSelectedListener, b.a {
    private static final String TAG = "UserCenterActivity";
    public static final String cuP = "which_tab";
    public static final String dqT = "vip";
    public static final String dqU = "mine";
    public static final String dqV = "task";
    public static final int dqW = 0;
    public static final int dqX = 1;
    public static final int dqY = 2;
    private ViewPager bYc;
    BottomNavigationView cuS;
    blo dmn;

    @Nullable
    UserVipInfo dqP;
    c dqZ;
    com.mimikko.user.function.main.a dra;
    bfw drb;
    UserInformation drc;
    List<b.InterfaceC0098b> drd = new ArrayList();

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_user_center;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        bhr.ix(TAG);
        super.onCreate(bundle);
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.user.function.main.-$$Lambda$UserCenterActivity$iqPRlyCIXlOnKfdYWCKE0VYCYPY
            @Override // java.lang.Runnable
            public final void run() {
                bhr.af(UserCenterActivity.TAG, "UserCenterActivity init ");
            }
        });
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    @SuppressLint({"RestrictedApi"})
    protected void o(Bundle bundle) {
        super.o(bundle);
        this.cuS = (BottomNavigationView) findViewById(b.i.navigation);
        this.cuS.setOnNavigationItemSelectedListener(this);
        bja auY = bja.auY();
        int color = ContextCompat.getColor(this, auY.avd() ? R.color.white : b.f.textColorGrayDark);
        int color2 = ContextCompat.getColor(this, b.f.color_user_center_vip_item);
        ColorStateList s = bgr.s(R.attr.state_checked, color, bja.auY().getSkinThemeColor());
        ColorStateList s2 = bgr.s(R.attr.state_checked, color, color2);
        this.cuS.setItemIconTintList(s);
        this.cuS.setItemTextColor(s);
        BottomNavigationItemView bottomNavigationItemView = (BottomNavigationItemView) this.cuS.findViewById(b.i.navigation_user_center_vip);
        if (bottomNavigationItemView != null) {
            bottomNavigationItemView.setIconTintList(s2);
            bottomNavigationItemView.setTextColor(s2);
        }
        this.cuS.setBackgroundColor(ContextCompat.getColor(this, !auY.avd() ? b.f.contentBackgroundWhite : b.f.contentBackgroundCustom));
        this.bYc = (ViewPager) findViewById(b.i.view_pager);
        this.bYc.setAdapter(new a(getSupportFragmentManager()));
        s(getIntent());
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        s(intent);
    }

    private void s(Intent intent) {
        int t = t(intent);
        this.bYc.setCurrentItem(t, false);
        Menu menu = this.cuS.getMenu();
        for (int i = 0; i < menu.size(); i++) {
            MenuItem item = menu.getItem(i);
            if (i == t) {
                this.cuS.setSelectedItemId(item.getItemId());
            }
        }
    }

    private int t(Intent intent) {
        String stringExtra = intent.getStringExtra("which_tab");
        if (TextUtils.equals(stringExtra, dqT)) {
            return 0;
        }
        return (!TextUtils.equals(stringExtra, dqU) && TextUtils.equals(stringExtra, dqV)) ? 2 : 1;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmn = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
    }

    @Override // android.support.design.widget.BottomNavigationView.OnNavigationItemSelectedListener
    public boolean onNavigationItemSelected(@NonNull MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == b.i.navigation_user_center_vip) {
            this.bYc.setCurrentItem(0, false);
        } else if (itemId == b.i.navigation_user_center_mine) {
            this.bYc.setCurrentItem(1, false);
        } else {
            if (itemId != b.i.navigation_user_center_task) {
                return false;
            }
            this.bYc.setCurrentItem(2, false);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Fragment pa(int i) {
        bgl.d(TAG, "getFragment position=" + i);
        switch (i) {
            case 0:
                c aBl = c.aBl();
                this.dqZ = aBl;
                this.drd.add(this.dqZ);
                return aBl;
            case 1:
                com.mimikko.user.function.main.a aAU = com.mimikko.user.function.main.a.aAU();
                this.dra = aAU;
                this.drd.add(this.dra);
                return aAU;
            case 2:
                com.mimikko.user.function.task.b aCe = com.mimikko.user.function.task.b.aCe();
                this.drb = aCe;
                return aCe;
            default:
                return null;
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (this.dqZ != null) {
            this.dqZ.onActivityResult(i, i2, intent);
        }
        if (this.dra != null) {
            this.dra.onActivityResult(i, i2, intent);
        }
        if (this.drb != null) {
            this.drb.onActivityResult(i, i2, intent);
        }
        if (i == 300 && i2 == -1 && intent != null) {
            s(intent);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aBe() {
        Iterator<b.InterfaceC0098b> it = this.drd.iterator();
        while (it.hasNext()) {
            it.next().aBa();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aBf() {
        Iterator<b.InterfaceC0098b> it = this.drd.iterator();
        while (it.hasNext()) {
            it.next().aBb();
        }
    }

    @Override // com.mimikko.user.function.main.b.a
    public void fx(boolean z) {
        if (this.dqP != null && !z) {
            aBe();
            aBf();
        } else {
            bhr.ix("requestVipInfo");
            com.mimikko.common.network.a.a(this.dmn.aCJ(), new com.mimikko.common.network.c<UserVipInfoBean>() { // from class: com.mimikko.user.function.main.UserCenterActivity.1
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(UserVipInfoBean userVipInfoBean) {
                    if (userVipInfoBean == null) {
                        return;
                    }
                    bhr.end("requestVipInfo");
                    if (UserCenterActivity.this.isDestroyed()) {
                        return;
                    }
                    bgl.d(UserCenterActivity.TAG, "requestVipInfo: mayUpdateVipPrivilege=" + bmc.i(UserCenterActivity.this, userVipInfoBean.vipRules) + ", data=" + userVipInfoBean);
                    UserVipInfo userVipInfo = new UserVipInfo();
                    userVipInfo.level = userVipInfoBean.isValid ? userVipInfoBean.level : 0;
                    userVipInfo.expireTime = bgs.m348if(userVipInfoBean.expireTime);
                    userVipInfo.isCanUpLevel = userVipInfoBean.isCanUpLevel;
                    userVipInfo.activeDays = userVipInfoBean.activeDays;
                    userVipInfo.resignTimes = userVipInfoBean.resignTimes;
                    userVipInfo.resignNextGetTime = bgs.ie(userVipInfoBean.nextGetTime).getTime();
                    userVipInfo.invitationCodeCount = userVipInfoBean.vipInvitationCodes;
                    userVipInfo.rollNum = userVipInfoBean.rollNum;
                    bma.aCU().a(userVipInfo);
                    bma.aCU().fC(userVipInfoBean.isValid);
                    if (userVipInfo.equals(UserCenterActivity.this.dqP)) {
                        return;
                    }
                    UserCenterActivity.this.dqP = userVipInfo;
                    UserCenterActivity.this.aBe();
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z2) {
                    super.cE(z2);
                    UserCenterActivity.this.aBf();
                }
            });
        }
    }

    @Override // com.mimikko.user.function.main.b.a
    public UserVipInfo aBg() {
        if (this.dqP == null) {
            UserVipInfo vipInfo = bma.aCU().getVipInfo();
            return vipInfo != null ? vipInfo : new UserVipInfo();
        }
        return this.dqP;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aBh() {
        Iterator<b.InterfaceC0098b> it = this.drd.iterator();
        while (it.hasNext()) {
            it.next().aBc();
        }
    }

    @Override // com.mimikko.user.function.main.b.a
    public void fy(boolean z) {
        if (this.drc != null && !z) {
            aBh();
        } else {
            bhr.ix("getUserOwnInformation");
            com.mimikko.common.network.a.a(this.dmn.aCD(), new com.mimikko.common.network.c<com.mimikko.common.bean.c<UserInformation>>() { // from class: com.mimikko.user.function.main.UserCenterActivity.2
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(com.mimikko.common.bean.c<UserInformation> cVar) {
                    bgl.d(UserCenterActivity.TAG, "onSuccess: requestExtraUserInfo");
                    bhr.end("getUserOwnInformation");
                    if (UserCenterActivity.this.isDestroyed()) {
                        return;
                    }
                    UserInformation value = cVar.getValue();
                    if (value != null && !bhe.equals(value, bma.aCU().aCX())) {
                        bma.aCU().f(value);
                    }
                    UserCenterActivity.this.aBh();
                }
            }, agL());
        }
    }

    @Override // com.mimikko.user.function.main.b.a
    public UserInformation aBi() {
        if (this.drc == null) {
            return bma.aCU().aCX();
        }
        return this.drc;
    }

    private boolean aBj() {
        Iterator<b.InterfaceC0098b> it = this.drd.iterator();
        while (it.hasNext()) {
            if (it.next().atI()) {
                return true;
            }
        }
        return false;
    }

    @Override // com.mimikko.user.function.main.b.a
    public void aBk() {
        boolean aBj = aBj();
        bgl.d(TAG, "notifyUserInfoChanged: mHasInitiated=" + aBj);
        if (aBj) {
            fy(true);
        }
    }

    class a extends FragmentPagerAdapter {
        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            return 3;
        }

        public a(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override // android.support.v4.app.FragmentPagerAdapter
        public Fragment getItem(int i) {
            return UserCenterActivity.this.pa(i);
        }
    }
}
