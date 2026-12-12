package com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui;

import android.content.res.Resources;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.model.BanTabModel;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import def.bak;
import def.bfw;
import def.bgm;
import def.bjm;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: FollowBangumiPageFragment.java */
/* loaded from: classes2.dex */
public class e extends bfw implements BaseQuickAdapter.OnItemClickListener, c.InterfaceC0065c {
    private static final String TAG = "FollowBangumiPageFragme";
    public static final String cvh = "tab_model";
    private BangumiListAdapter cvJ;
    private c.d cvZ;
    BanTabModel cvi;
    RecyclerView.ItemDecoration cvk;
    private RecyclerView mRecyclerView;

    @Override // def.bfw
    public void ahz() {
    }

    public static e c(@NonNull BanTabModel banTabModel) {
        e eVar = new e();
        Bundle bundle = new Bundle();
        bundle.putParcelable("tab_model", banTabModel);
        eVar.setArguments(bundle);
        return eVar;
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return bak.l.layout_common_list;
    }

    @Override // def.bfw, android.support.v4.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.cvi = getArguments() != null ? (BanTabModel) getArguments().getParcelable("tab_model") : null;
        bjm.d(TAG, "onCrate=" + this.cvi);
        if (this.cvi == null) {
            throw new IllegalArgumentException("null args BanTabModel");
        }
        Resources resources = getResources();
        this.cvZ = (c.d) getParentFragment();
        this.cvk = new bgm(resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_item_h), resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_item_v));
        this.cvJ = new BangumiListAdapter(this.mContext);
        this.cvJ.a(new j() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.-$$Lambda$e$ppw4mCAMuYBv_pXghktYYVPPaWg
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                e.this.agD();
            }
        });
        this.cvJ.setOnItemClickListener(this);
        if (this.cvZ.ana()) {
            amP();
        } else {
            aR(this.cvZ.amQ());
        }
        this.cvZ.a(this.cvi.weekDay, this);
        if (this.cvZ.ane()) {
            this.cvJ.eb(true);
            this.cvJ.aV(this.cvZ.anf());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void agD() {
        this.cvZ.refresh();
    }

    @Override // def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.mRecyclerView = (RecyclerView) view.findViewById(bak.i.recycler_view);
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(this.mContext, 2));
        this.mRecyclerView.addItemDecoration(this.cvk);
        this.mRecyclerView.setClipToPadding(false);
        Resources resources = this.mContext.getResources();
        this.mRecyclerView.setPadding(resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_h), resources.getDimensionPixelOffset(bak.g.all_bangumi_list_padding_top), resources.getDimensionPixelOffset(bak.g.bangumi_list_padding_h), resources.getDimensionPixelOffset(bak.g.all_bangumi_list_padding_bottom));
        this.mRecyclerView.setAdapter(this.cvJ);
    }

    private void aR(@NonNull List<com.mimikko.common.bean.a> list) {
        ArrayList arrayList = new ArrayList();
        for (com.mimikko.common.bean.a aVar : list) {
            if (this.cvi.weekDay == 0 || aVar.Xs() + 1 == this.cvi.weekDay) {
                arrayList.add(aVar);
            }
        }
        bjm.d(TAG, "refreshData .." + this.cvi.title + "weekList.size=" + arrayList.size());
        this.cvJ.clearAll();
        if (arrayList.isEmpty()) {
            this.cvJ.auv();
        } else {
            this.cvJ.addAll(arrayList);
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.a
    public void amO() {
        this.cvJ.auw();
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.a
    public void aS(@NonNull List<com.mimikko.common.bean.a> list) {
        aR(list);
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.a
    public void amP() {
        bjm.d(TAG, "onLoadError");
        if (this.cvJ.aut() == 0) {
            this.cvJ.auu();
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.a
    @NonNull
    public List<com.mimikko.common.bean.a> amQ() {
        return this.cvJ.getData().isEmpty() ? Collections.EMPTY_LIST : new ArrayList(this.cvJ.getData());
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
    public void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        com.mimikko.common.bean.a item = this.cvJ.getItem(i);
        if (item == null) {
            return;
        }
        if (this.cvZ.ane()) {
            this.cvZ.gG(item.getId());
        } else {
            com.mimikko.mimikkoui.launcher_info_assistant.bangumi.a.h(this.mContext, item.getSource(), item.getUrl());
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.InterfaceC0065c
    public void ec(boolean z) {
        if (this.cvJ != null) {
            this.cvJ.eb(z);
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistant.bangumi.ui.c.InterfaceC0065c
    public void aW(@NonNull List<String> list) {
        if (this.cvJ != null) {
            this.cvJ.aV(list);
        }
    }
}
