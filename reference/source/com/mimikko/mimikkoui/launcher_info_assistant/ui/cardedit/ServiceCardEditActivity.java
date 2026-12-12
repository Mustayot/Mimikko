package com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit;

import android.os.Bundle;
import android.support.annotation.Nullable;
import android.support.v7.util.DiffUtil;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.ServiceCardEditAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity;
import def.bak;
import def.bgl;
import def.bhm;
import def.ff;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

@ff(path = "/serviceCard/edit")
/* loaded from: classes2.dex */
public class ServiceCardEditActivity extends BaseActivity {
    private static final String TAG = "ServiceCardEditActivity";
    private ServiceCardEditAdapter cwi;
    TextView cwk;
    RecyclerView cwl;
    com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.b cwm;
    private ArrayList<a> cwn = new ArrayList<>();
    private List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> cwo;
    private List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> cwp;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected boolean anw() {
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return bak.l.activity_service_card_edit;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        bhm.ac(this);
        bhm.ad(this);
        super.onCreate(bundle);
        Qz();
        ZQ();
    }

    private void Qz() {
        this.cwl = (RecyclerView) findViewById(bak.i.rlv_service_card_edit);
        this.cwk = (TextView) findViewById(bak.i.btn_service_card_confirm);
    }

    private void ZQ() {
        this.cwm = com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.b.eL(this);
        this.cwn = anx();
        bgl.d(TAG, " initData generateEditModels = " + this.cwn.toString());
        this.cwi = new ServiceCardEditAdapter(this.cwn);
        this.cwl.setLayoutManager(new LinearLayoutManager(this, 1, false));
        View inflate = LayoutInflater.from(this).inflate(bak.l.item_service_card_edit_head, (ViewGroup) this.cwl, false);
        new ItemTouchHelper(new c(this.cwi)).attachToRecyclerView(this.cwl);
        this.cwi.addHeaderView(inflate, 0);
        this.cwl.setAdapter(this.cwi);
        this.cwi.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.-$$Lambda$ServiceCardEditActivity$9IyaK9AMDWR0WCpSVFRnmld0RpQ
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                ServiceCardEditActivity.this.g(baseQuickAdapter, view, i);
            }
        });
        this.cwi.a(new ServiceCardEditAdapter.a() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.-$$Lambda$ServiceCardEditActivity$A5TASzwztanlZqLzZ1Te5uMHqlM
            @Override // com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.ServiceCardEditAdapter.a
            public final void onItemMoved(int i, int i2) {
                ServiceCardEditActivity.this.bA(i, i2);
            }
        });
        this.cwk.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.cardedit.-$$Lambda$ServiceCardEditActivity$IOsX3KwqCRCr7gLBKiea_1wDMFM
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServiceCardEditActivity.this.bz(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void g(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        lX(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bA(int i, int i2) {
        Collections.swap(this.cwn, i, i2);
        any();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bz(View view) {
        finish();
    }

    private void lX(int i) {
        bgl.d(TAG, " onItemChildClick position = " + i);
        a aVar = this.cwn.get(i);
        if (aVar.anu()) {
            ArrayList arrayList = new ArrayList();
            Iterator<a> it = this.cwn.iterator();
            while (it.hasNext()) {
                a next = it.next();
                if (next.ans()) {
                    arrayList.add(next.cwe);
                }
            }
            if (aVar.ans()) {
                arrayList.remove(aVar.cwe);
            } else {
                arrayList.add(aVar.cwe);
            }
            this.cwm.bc(arrayList);
            this.cwn = anx();
            DiffUtil.calculateDiff(new b(this.cwi.getData(), this.cwn, this.cwi.getHeaderLayoutCount()), true).dispatchUpdatesTo(this.cwi);
            this.cwi.setData(this.cwn);
        }
    }

    private ArrayList<a> anx() {
        this.cwo = this.cwm.anF();
        this.cwp = this.cwm.anE();
        bgl.d(TAG, " initData added model  = " + this.cwp.toString() + " all models = " + this.cwo.toString());
        this.cwn.clear();
        this.cwn.add(new a(bak.o.service_card_edit_added_module, 16));
        ArrayList arrayList = new ArrayList(this.cwo);
        for (com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar : this.cwp) {
            a aVar = new a(bVar, 48);
            aVar.cwg = this.cwm.lY(bVar.type).a(bVar);
            this.cwn.add(aVar);
            arrayList.remove(bVar);
        }
        this.cwn.add(new a(bak.o.service_card_edit_can_add_module, 32));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            this.cwn.add(new a((com.mimikko.mimikkoui.launcher_info_assistent.providers.b) it.next(), 64));
        }
        return this.cwn;
    }

    private void any() {
        ArrayList arrayList = new ArrayList();
        Iterator<a> it = this.cwn.iterator();
        while (it.hasNext()) {
            a next = it.next();
            if (next.ans()) {
                arrayList.add(next.cwe);
            }
        }
        this.cwm.bc(arrayList);
    }
}
