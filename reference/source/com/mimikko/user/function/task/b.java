package com.mimikko.user.function.task;

import android.content.Context;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentPagerAdapter;
import android.support.v4.view.ViewPager;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar;
import com.mimikko.user.b;
import com.mimikko.user.function.main.b;
import com.mimikko.user.function.task.a;
import com.mimikko.user.widget.TaskInfoView;
import com.trello.rxlifecycle2.android.FragmentEvent;
import def.atr;
import def.bgl;
import def.bgt;
import def.bhm;
import def.bja;
import def.bjq;
import def.blo;

/* compiled from: TaskCenterFragment.java */
/* loaded from: classes2.dex */
public class b extends bjq implements a.InterfaceC0102a {
    private static final String TAG = "TaskCenterFragment";
    ViewPager bYc;
    private MToolbar cvU;
    private blo dmn;
    private b.a dqQ;
    LinearLayout dtA;
    c dtB;
    c dtC;
    a dtD;
    UserInfoModel dtE;
    TaskInfoView dtx;
    TaskInfoView dty;
    TaskInfoView dtz;

    public static b aCe() {
        return new b();
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return b.l.fragment_task_center;
    }

    @Override // def.bjq, def.bfv, android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        if (this.mContext instanceof b.a) {
            this.dqQ = (b.a) this.mContext;
        }
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        bgl.d(TAG, "onViewCreated: ");
        super.onViewCreated(view, bundle);
        this.cvU = (MToolbar) view.findViewById(b.i.toolbar);
        this.cvU.setPadding(0, bhm.fn(this.mContext), 0, 0);
        this.cvU.setTitle(b.q.user_center_title_task_center);
        this.cvU.setFitsSystemWindows(false);
        this.dtx = (TaskInfoView) view.findViewById(b.i.layout_task_center_coin);
        this.dty = (TaskInfoView) view.findViewById(b.i.layout_task_center_level);
        this.dtz = (TaskInfoView) view.findViewById(b.i.layout_task_center_exp);
        this.bYc = (ViewPager) view.findViewById(b.i.vp_task_center);
        this.dtA = (LinearLayout) view.findViewById(b.i.layout_task_list_header);
        this.bYc.setPageMargin(getResources().getDimensionPixelSize(b.g.common_padding));
        this.dmn = (blo) com.mimikko.common.network.a.cl(this.mContext).create(blo.class);
        if (this.dtD != null) {
            this.bYc.setAdapter(this.dtD);
        }
        this.bYc.setCurrentItem(0);
        this.cvU.setMenuText(b.q.task_center_menu_exchangeable);
        this.cvU.setMenuOnClickListener(new View.OnClickListener() { // from class: com.mimikko.user.function.task.-$$Lambda$b$0ZFqCdnJDkyncvCx0MxxQypwzNE
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                b.this.bx(view2);
            }
        });
        if (this.dtE != null) {
            a(this.dtE);
        }
        abZ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bx(View view) {
        atr.XL().eA(com.mimikko.user.c.dlw).cn(this.mContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Fragment pa(int i) {
        switch (i) {
            case 0:
                c la = c.la("6d0ae58a-e803-11e8-8998-00163e005af0");
                this.dtB = la;
                return la;
            case 1:
                c la2 = c.la(c.dtK);
                this.dtC = la2;
                return la2;
            default:
                return null;
        }
    }

    @Override // def.bfw
    public void ahz() {
        bgl.d(TAG, "fetchData..." + hashCode());
        this.dtD = new a(getChildFragmentManager());
        if (this.bYc.getAdapter() == null) {
            this.bYc.setAdapter(this.dtD);
        }
        aCf();
    }

    private void aCf() {
        com.mimikko.common.network.a.a(this.dmn.aCG(), new com.mimikko.common.network.c<UserInfoModel>(this.mContext) { // from class: com.mimikko.user.function.task.b.1
            @Override // com.mimikko.common.network.c
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserInfoModel userInfoModel) {
                bgl.d(b.TAG, " requestTaskUserInfo onSuccess = " + userInfoModel.toString());
                b.this.dtE = userInfoModel;
                b.this.a(userInfoModel);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bgl.d(b.TAG, " requestTaskUserInfo onEnd = " + z);
            }
        }, az(FragmentEvent.DESTROY));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(UserInfoModel userInfoModel) {
        if (userInfoModel == null) {
            return;
        }
        this.dtx.setTopText(userInfoModel.dua + "");
        this.dtx.setCenterText("硬币");
        this.dtx.setBottomText("用于兑换特殊奖励");
        this.dty.setTopText(String.format("Lv.%d", Integer.valueOf(userInfoModel.userLevel)));
        this.dty.setCenterText("等级");
        this.dty.setBottomText("感谢阁下的支持(*´∀｀)");
        this.dtz.setTopText(userInfoModel.exp + "");
        this.dtz.setCenterText("经验");
        this.dtz.setBottomText(String.format("还差%d分升级", Integer.valueOf(userInfoModel.maxExp - userInfoModel.exp)));
    }

    @Override // com.mimikko.user.function.task.a.InterfaceC0102a
    public void kZ(String str) {
        int i;
        if (TextUtils.equals(str, "6d0ae58a-e803-11e8-8998-00163e005af0")) {
            i = 0;
        } else if (TextUtils.equals(str, "7dfc795e-ec88-11e8-8998-00163e005af0")) {
            i = 1;
        } else {
            i = TextUtils.equals(str, c.dtK) ? 2 : -1;
        }
        if (i == -1 || i == this.bYc.getCurrentItem()) {
            return;
        }
        this.bYc.setCurrentItem(i, true);
    }

    @Override // com.mimikko.user.function.task.a.InterfaceC0102a
    public void aCd() {
        aCf();
        this.dqQ.aBk();
    }

    @Override // com.mimikko.user.function.task.a.InterfaceC0102a
    public void a(d dVar) {
        if (this.dtC != null) {
            this.dtC.e(dVar);
        }
    }

    @Override // def.bjq, android.support.v4.app.Fragment
    public void onDestroy() {
        bgl.d(TAG, "onDestroy: ");
        super.onDestroy();
    }

    private void abZ() {
        if (bja.auY().avd()) {
            this.dtA.setPadding(this.dtA.getPaddingLeft(), this.dtA.getPaddingTop(), this.dtA.getPaddingRight(), bgt.dip2px(getContext(), 10.0f));
            this.dtA.setMinimumHeight(0);
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.bYc.getLayoutParams();
            marginLayoutParams.topMargin = 0;
            this.bYc.setLayoutParams(marginLayoutParams);
        }
    }

    /* compiled from: TaskCenterFragment.java */
    public class a extends FragmentPagerAdapter {
        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            return 2;
        }

        public a(FragmentManager fragmentManager) {
            super(fragmentManager);
        }

        @Override // android.support.v4.app.FragmentPagerAdapter
        public Fragment getItem(int i) {
            return b.this.pa(i);
        }
    }
}
