package com.mimikko.user.function.usertitle;

import android.content.DialogInterface;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.common.bean.e;
import com.mimikko.common.bean.f;
import com.mimikko.common.network.a;
import com.mimikko.common.utils.eventbus.a;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.user.adapter.title.TitleMultipleEntity;
import com.mimikko.user.adapter.title.UserTitleMultipleAdapter;
import com.mimikko.user.adapter.title.c;
import com.mimikko.user.b;
import com.mimikko.user.beans.UpdateUserInfo;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.UserTitle;
import def.atf;
import def.bfz;
import def.bgl;
import def.bht;
import def.bja;
import def.blo;
import def.bma;
import def.ff;
import def.ib;
import def.ij;
import def.is;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

@ff(path = "/user/title")
/* loaded from: classes2.dex */
public class UserTitleActivity extends BaseSkinActivity implements c.a {
    private static final String TAG = "UserTitleActivity";
    private static final int duI = 0;
    private static final int duJ = 200;
    public static final int duK = 3;
    private SwipeRefreshLayout ddP;
    private blo dmn;
    private UserTitleMultipleAdapter duL;
    private TextView duM;
    private RecyclerView mRecyclerView;
    private int[] dlF = {-1, -1, -1};
    private Set<UserTitle> duN = new HashSet();
    private List<TitleMultipleEntity> duO = new ArrayList();
    private List<TitleMultipleEntity> duP = new ArrayList();
    private List<TitleMultipleEntity> dlG = new ArrayList();
    private List<TitleMultipleEntity> duQ = new ArrayList();
    private com.mimikko.common.network.c<f<UserTitle>> duR = new com.mimikko.common.network.c<f<UserTitle>>(this) { // from class: com.mimikko.user.function.usertitle.UserTitleActivity.1
        @Override // com.mimikko.common.network.c
        public void onStart() {
            UserTitleActivity.this.ddP.setRefreshing(true);
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(f<UserTitle> fVar) {
            if (fVar != null) {
                bgl.d(UserTitleActivity.TAG, " request title list " + fVar.getRows().toString());
                UserTitleActivity.this.duP.clear();
                UserTitleActivity.this.dlG.clear();
                UserTitleActivity.this.duQ.clear();
                UserTitleActivity.this.duO.clear();
                for (UserTitle userTitle : fVar.getRows()) {
                    if (userTitle.getSelectIndex() > 0) {
                        UserTitleActivity.this.duP.add(new TitleMultipleEntity(2, userTitle));
                    } else if (userTitle.isOwn()) {
                        UserTitleActivity.this.dlG.add(new TitleMultipleEntity(2, userTitle));
                    } else {
                        UserTitleActivity.this.duQ.add(new TitleMultipleEntity(2, userTitle));
                    }
                }
            }
            if (UserTitleActivity.this.duP.size() > 0) {
                UserTitle userTitle2 = new UserTitle();
                userTitle2.setTitleId(UserTitleActivity.this.getResources().getString(b.q.user_title_using));
                UserTitleActivity.this.dlF[0] = UserTitleActivity.this.duO.size() + 1;
                UserTitleActivity.this.duO.add(new TitleMultipleEntity(1, userTitle2));
                UserTitleActivity.this.duO.addAll(UserTitleActivity.this.duP);
            }
            if (UserTitleActivity.this.dlG.size() > 0) {
                UserTitle userTitle3 = new UserTitle();
                userTitle3.setTitleId(UserTitleActivity.this.getResources().getString(b.q.user_title_own));
                UserTitleActivity.this.dlF[1] = UserTitleActivity.this.duO.size() + 1;
                UserTitleActivity.this.duO.add(new TitleMultipleEntity(1, userTitle3));
                UserTitleActivity.this.duO.addAll(UserTitleActivity.this.dlG);
            }
            if (UserTitleActivity.this.duQ.size() > 0) {
                UserTitle userTitle4 = new UserTitle();
                userTitle4.setTitleId(UserTitleActivity.this.getResources().getString(b.q.user_title_not_own));
                UserTitleActivity.this.dlF[2] = UserTitleActivity.this.duO.size() + 1;
                UserTitleActivity.this.duO.add(new TitleMultipleEntity(1, userTitle4));
                UserTitleActivity.this.duO.addAll(UserTitleActivity.this.duQ);
            }
            UserTitleActivity.this.duL.notifyDataSetChanged();
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            UserTitleActivity.this.ddP.setRefreshing(false);
        }
    };
    private com.mimikko.common.network.c<com.mimikko.common.bean.c<UpdateUserInfo>> duS = new com.mimikko.common.network.c<com.mimikko.common.bean.c<UpdateUserInfo>>(this) { // from class: com.mimikko.user.function.usertitle.UserTitleActivity.2
        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(com.mimikko.common.bean.c<UpdateUserInfo> cVar) {
            bgl.d(UserTitleActivity.TAG, " update userInfo data : " + cVar.getValue().toString());
            UserInformation extraInfo = bma.aCU().aCW().getExtraInfo();
            ArrayList arrayList = new ArrayList();
            for (UserTitle userTitle : UserTitleActivity.this.duN) {
                arrayList.add(new e(userTitle.getName(), userTitle.getIconUrl()));
            }
            extraInfo.setTitleList(arrayList);
            bma.aCU().f(extraInfo);
            a.XT().h(atf.bIc, (Object) true);
            com.mimikko.common.network.a.a(UserTitleActivity.this.dmn.ce(0, 200), UserTitleActivity.this.duR);
        }
    };

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_user_title;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.mRecyclerView = (RecyclerView) kf(b.i.rlv_user_titles);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.ddP = (SwipeRefreshLayout) kf(b.i.swipe_refresh_layout);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.duL = new UserTitleMultipleAdapter(this, this.duO, this.dlF);
        this.mRecyclerView.setAdapter(this.duL);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.dmn = (blo) com.mimikko.common.network.a.cl(this).create(blo.class);
        aCx();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        c(b.h.ic_user_setting, new View.OnClickListener() { // from class: com.mimikko.user.function.usertitle.-$$Lambda$UserTitleActivity$0iSf1iZalqkDhtfKpKzooa7O-w0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UserTitleActivity.this.bI(view);
            }
        });
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.user.function.usertitle.-$$Lambda$NIPgQbejb1ESXzAQ-qKtiSE3wbU
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                UserTitleActivity.this.aCx();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        if (!this.dlG.isEmpty() || !this.duP.isEmpty()) {
            aCy();
        } else {
            fB(getContext().getString(b.q.user_tilte_dont_have_anyone));
        }
    }

    public void aCx() {
        com.mimikko.common.network.a.a(this.dmn.ce(0, 200), this.duR, agL());
    }

    private void aCy() {
        View inflate = getLayoutInflater().inflate(b.l.recycleview_setting_title, (ViewGroup) null, false);
        RecyclerView recyclerView = (RecyclerView) inflate.findViewById(b.i.owned_title_recycleview);
        this.duM = (TextView) inflate.findViewById(b.i.user_title_text_hint);
        this.duM.setText(String.format(getString(b.q.title_current_choose), Integer.valueOf(this.duP.size()), 3));
        bfz.a aVar = new bfz.a(this);
        this.duN.clear();
        ib.c(this.duP).j(new is() { // from class: com.mimikko.user.function.usertitle.-$$Lambda$UserTitleActivity$aOGCU8T3zLPLaL0vPynMAIvZbAE
            @Override // def.is
            public final Object apply(Object obj) {
                UserTitle userTitle;
                userTitle = ((TitleMultipleEntity) obj).content;
                return userTitle;
            }
        }).f(new ij() { // from class: com.mimikko.user.function.usertitle.-$$Lambda$UserTitleActivity$MGH4izrtbSNvv53zJ3Wt75e49RQ
            @Override // def.ij
            public final void accept(Object obj) {
                UserTitleActivity.this.a((UserTitle) obj);
            }
        });
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.duP);
        arrayList.addAll(this.dlG);
        c cVar = new c(this, arrayList, this.duP, this);
        recyclerView.setLayoutManager(new GridLayoutManager(this, 3));
        recyclerView.setAdapter(cVar);
        aVar.nM(b.q.title_choose).bW(inflate).a(b.q.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.user.function.usertitle.-$$Lambda$UserTitleActivity$Yr7nYOy89cl97X8tncvfnZkMk5A
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                UserTitleActivity.this.v(dialogInterface, i);
            }
        }).b(b.q.cancel, (DialogInterface.OnClickListener) null).atM().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(UserTitle userTitle) {
        this.duN.add(userTitle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void v(DialogInterface dialogInterface, int i) {
        if (!aCz() || this.duN == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<UserTitle> it = this.duN.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getTitleId());
        }
        com.mimikko.common.network.a.a(this.dmn.f(new a.b(new UpdateUserInfo(arrayList)).XH()), this.duS);
    }

    private boolean aCz() {
        if (this.duN.size() != this.duP.size()) {
            return true;
        }
        Iterator<TitleMultipleEntity> it = this.duP.iterator();
        while (it.hasNext()) {
            if (!this.duN.contains(it.next().content)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
    }

    @Override // com.mimikko.user.adapter.title.c.a
    public void f(Set<UserTitle> set) {
        this.duN.clear();
        this.duN.addAll(set);
        this.duM.setText(String.format(getString(b.q.title_current_choose), Integer.valueOf(set.size()), 3));
    }

    @Override // com.mimikko.user.adapter.title.c.a
    public void azt() {
        bht.ad(this, getString(b.q.title_max_choice_count));
    }
}
