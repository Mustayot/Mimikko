package com.mimikko.servant.function.appearance;

import android.app.Dialog;
import android.content.DialogInterface;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.servant.b;
import com.mimikko.servant.beans.ServantAppearanceData;
import com.mimikko.servant.function.appearance.a;
import com.mimikko.servant.function.appearance.adater.AppearanceListAdapter;
import def.bfy;
import def.bfz;
import def.bgm;
import def.bgt;
import java.util.List;

/* loaded from: classes2.dex */
public class AppearanceListActivity extends MvpActivity<a.InterfaceC0083a> implements a.b {
    private Dialog bXI;
    private AppearanceListAdapter dfP;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.layout_common_list;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: axs, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.mRecyclerView = (RecyclerView) findViewById(b.i.recycler_view);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.mRecyclerView.setHasFixedSize(true);
        this.mRecyclerView.setItemAnimator(new DefaultItemAnimator());
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(this, 3));
        int dip2px = bgt.dip2px(this, 10.0f);
        this.mRecyclerView.addItemDecoration(new bgm(dip2px, dip2px, false, true));
        this.mRecyclerView.setPadding(this.mRecyclerView.getPaddingLeft(), this.mRecyclerView.getPaddingTop(), this.mRecyclerView.getPaddingRight(), dip2px);
        this.dfP = new AppearanceListAdapter(this);
        this.mRecyclerView.setAdapter(this.dfP);
        ((a.InterfaceC0083a) this.cYO).q(getIntent());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        ((a.InterfaceC0083a) this.cYO).axu();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        b(b.n.save, new View.OnClickListener() { // from class: com.mimikko.servant.function.appearance.-$$Lambda$AppearanceListActivity$tKlpp3mCLQvApryb3fs65VnJSAI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AppearanceListActivity.this.bI(view);
            }
        });
        this.dfP.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.servant.function.appearance.-$$Lambda$AppearanceListActivity$wrrtMSiA1dYLa2dgZPdRB5_mzys
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                AppearanceListActivity.this.j(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        List<ServantAppearanceData> data = baseQuickAdapter.getData();
        if (data == null || i >= data.size()) {
            return;
        }
        ((a.InterfaceC0083a) this.cYO).m(data, i);
    }

    @Override // com.mimikko.servant.function.appearance.a.b
    public void bn(List<ServantAppearanceData> list) {
        if (this.dfP.getData().size() < list.size()) {
            this.dfP.clearAll();
            this.dfP.addAll(list);
        }
        this.dfP.notifyDataSetChanged();
    }

    @Override // com.mimikko.servant.function.appearance.a.b
    public void a(final ServantAppearanceData servantAppearanceData) {
        new bfz.a(this).nR(b.h.ic_prompt_download_100dp).n(getString(b.n.servant_download_appearance_msg, new Object[]{servantAppearanceData.getAppearanceName()})).b(b.n.cancel, (DialogInterface.OnClickListener) null).a(b.n.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.appearance.-$$Lambda$AppearanceListActivity$cCZQXdwJHjFNNSiTAUkNSBTp-ls
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                AppearanceListActivity.this.a(servantAppearanceData, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(ServantAppearanceData servantAppearanceData, DialogInterface dialogInterface, int i) {
        ((a.InterfaceC0083a) this.cYO).b(servantAppearanceData);
    }

    @Override // com.mimikko.servant.function.appearance.a.b
    public void ach() {
        if (isDestroyed()) {
            return;
        }
        axt();
        this.bXI = bfy.fU(this);
    }

    @Override // com.mimikko.servant.function.appearance.a.b
    public void axt() {
        if (this.bXI != null && this.bXI.isShowing()) {
            this.bXI.dismiss();
        }
        this.bXI = null;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void onFinish() {
        finish();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        axt();
        super.onDestroy();
    }
}
