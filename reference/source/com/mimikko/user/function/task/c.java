package com.mimikko.user.function.task;

import android.app.Dialog;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.common.network.ErrorCode;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.f;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.j;
import com.mimikko.user.b;
import com.mimikko.user.beans.AwardExchangeModel;
import com.mimikko.user.function.task.a;
import com.trello.rxlifecycle2.android.FragmentEvent;
import def.bfy;
import def.bgl;
import def.bgt;
import def.bht;
import def.bja;
import def.bjq;
import def.blo;
import def.ga;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: TaskListFragment.java */
/* loaded from: classes2.dex */
public class c extends bjq implements View.OnClickListener {
    private static final int PAGE_SIZE = 50;
    private static final String TAG = "TaskListFragment";
    public static final String cOW = "6d0ae58a-e803-11e8-8998-00163e005af0";
    public static final String dtJ = "7dfc795e-ec88-11e8-8998-00163e005af0";
    public static final String dtK = null;
    private static final String dtL = "args_task_tag_id";
    private Dialog bXI;
    private blo dmn;
    RecyclerView dtM;
    TextView dtN;
    TextView dtO;
    TextView dtP;
    TextView dtQ;
    private TaskListAdapter dtR;
    private a.InterfaceC0102a dtS;
    private String dtT;
    private List<d> cCD = new ArrayList();
    private int page = 0;
    private boolean dpa = false;

    public static c la(String str) {
        c cVar = new c();
        Bundle bundle = new Bundle();
        bundle.putString(dtL, str);
        cVar.setArguments(bundle);
        return cVar;
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return b.l.fragment_task_list;
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        this.dtR = new TaskListAdapter(this.cCD);
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.dtM = (RecyclerView) view.findViewById(b.i.rlv_task_list);
        this.dtN = (TextView) view.findViewById(b.i.tv_task_type_newbie);
        this.dtO = (TextView) view.findViewById(b.i.tv_task_type_everyday);
        this.dtP = (TextView) view.findViewById(b.i.tv_task_type_finished);
        this.dtQ = (TextView) view.findViewById(b.i.tv_task_type_desc);
        this.dtM.setHasFixedSize(true);
        this.dtM.setLayoutManager(new LinearLayoutManager(getActivity(), 1, false));
        this.dtM.setItemAnimator(new DefaultItemAnimator());
        this.dtN.setOnClickListener(this);
        this.dtO.setOnClickListener(this);
        this.dtP.setOnClickListener(this);
        this.dtM.setVerticalFadingEdgeEnabled(true);
        this.dtM.setFadingEdgeLength(bgt.dip2px(getActivity(), 20.0f));
        this.dmn = (blo) com.mimikko.common.network.a.cl(getActivity()).create(blo.class);
        this.dtT = aCh();
        this.dtM.setAdapter(this.dtR);
        bgl.d(TAG, " mTaskType = " + this.dtT);
        this.dtO.setVisibility(8);
        if (TextUtils.equals(this.dtT, "6d0ae58a-e803-11e8-8998-00163e005af0")) {
            s(this.dtN);
            this.dtQ.setText(getString(b.q.task_center_new_task_tip));
        } else if (TextUtils.equals(this.dtT, "7dfc795e-ec88-11e8-8998-00163e005af0")) {
            s(this.dtO);
        } else if (TextUtils.equals(this.dtT, dtK)) {
            s(this.dtP);
            this.dtQ.setText(getString(b.q.task_center_finished_task_tip));
        }
        this.dtS = (a.InterfaceC0102a) getParentFragment();
        this.dtR.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.user.function.task.-$$Lambda$c$0aHgIOGLxcI6tFyxaS8gg2n1538
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view2, int i) {
                c.this.r(baseQuickAdapter, view2, i);
            }
        });
        this.dtR.a(new j() { // from class: com.mimikko.user.function.task.-$$Lambda$c$QrVwtUcDJlP4RdxCPaNBk_h5-50
            @Override // com.mimikko.mimikkoui.ui_toolkit_library.adapter.j
            public final void onRefreshed() {
                c.this.aBd();
            }
        });
        this.dtR.co(getContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void r(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        bgl.d(TAG, " setOnItemChildClickListener position = " + i);
        List data = baseQuickAdapter.getData();
        if (i < data.size()) {
            c((d) data.get(i));
        }
    }

    @Override // def.bfw
    /* renamed from: ahz */
    public void and() {
        bgl.d(TAG, "fetchData: mTaskType=" + this.dtT + ", hash=" + hashCode());
        aBd();
    }

    private void c(d dVar) {
        boolean nu = com.mimikko.mimikkoui.task.b.asG().nu(dVar.taskId);
        if (dVar.exchanged || !nu) {
            d(dVar);
        } else {
            lb(dVar.dtV);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.dtN) {
            this.dtS.kZ("6d0ae58a-e803-11e8-8998-00163e005af0");
        } else if (view == this.dtO) {
            this.dtS.kZ("7dfc795e-ec88-11e8-8998-00163e005af0");
        } else if (view == this.dtP) {
            this.dtS.kZ(dtK);
        }
    }

    private void d(d dVar) {
        TaskEvent a = com.mimikko.mimikkoui.task.b.asG().a(dVar.dtV, dVar.taskId, !dVar.exchanged);
        if (a == null) {
            bgl.d(TAG, "doTask not found Task model=" + dVar);
            return;
        }
        bgl.d(TAG, " onItemChildClick path = " + a.path);
        if (TextUtils.equals(a.path, f.cPt)) {
            com.mimikko.common.utils.b.y(this.mContext, com.mimikko.common.utils.b.bLU);
        } else if (TextUtils.equals(a.path, f.cPu)) {
            com.mimikko.common.utils.b.y(this.mContext, com.mimikko.common.utils.b.bLW);
        } else {
            ga.ff().R(a.path).C(getActivity());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bF(List<d> list) {
        this.cCD.clear();
        for (d dVar : list) {
            if (com.mimikko.mimikkoui.task.b.asG().nt(dVar.taskId)) {
                this.cCD.add(dVar);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: aCg, reason: merged with bridge method [inline-methods] */
    public void aBd() {
        if (this.dpa) {
            return;
        }
        if (this.cCD.size() == 0) {
            this.dtR.showLoading();
        }
        com.mimikko.common.network.a.a(this.dmn.a(this.dtT, this.page, 50, Boolean.valueOf(TextUtils.equals(this.dtT, dtK))), new com.mimikko.common.network.c<com.mimikko.common.bean.f<d>>(getActivity()) { // from class: com.mimikko.user.function.task.c.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                c.this.dpa = true;
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.f<d> fVar) {
                bgl.d(c.TAG, " requestTaskListByTypeId onSuccess typeId = " + c.this.dtT + " size = " + fVar.getRows().size() + "data " + fVar.getRows());
                c.this.bF(fVar.getRows());
                c.this.dtR.setData(c.this.cCD);
                c.this.arB();
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                c.this.dpa = false;
                if (!z) {
                    c.this.dtR.auu();
                }
                bgl.d(c.TAG, " requestTaskListByTypeId onEnd " + z);
            }
        }, az(FragmentEvent.DESTROY));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void arB() {
        if (this.cCD.size() == 0) {
            this.dtR.auv();
        } else {
            this.dtR.loadMoreEnd(true);
        }
    }

    private void lb(final String str) {
        com.mimikko.common.network.a.a(this.dmn.lw(str), new com.mimikko.common.network.c<com.mimikko.common.bean.c<AwardExchangeModel>>(getActivity()) { // from class: com.mimikko.user.function.task.c.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                c.this.acz();
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<AwardExchangeModel> cVar) {
                bgl.d(c.TAG, "requestExchangeAward onSuccess = " + cVar.getValue().id + " success = " + cVar.getValue().success);
                if (cVar == null || cVar.getValue() == null || !TextUtils.equals(cVar.getValue().id, str)) {
                    c.this.gW("阁下,兑换失败了呢~");
                    return;
                }
                AwardExchangeModel value = cVar.getValue();
                c.this.lc(str);
                c.this.dtS.aCd();
                com.mimikko.mimikkoui.task.b.asG().hT(str);
                c.this.gW(value.success ? "兑换成功" : value.message);
            }

            @Override // com.mimikko.common.network.c
            public void a(boolean z, ErrorCode.Error error) {
                bgl.d(c.TAG, "requestExchangeAward onEnd = " + z);
                c.this.acy();
                if (z) {
                    return;
                }
                c.this.gW("阁下,兑换失败了呢~");
            }
        }, agL());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lc(String str) {
        d dVar;
        List<d> data = this.dtR.getData();
        Iterator<d> it = data.iterator();
        while (true) {
            if (!it.hasNext()) {
                dVar = null;
                break;
            }
            dVar = it.next();
            if (TextUtils.equals(dVar.dtV, str)) {
                dVar.exchanged = true;
                break;
            }
        }
        if (dVar != null && this.dtS != null) {
            this.dtS.a(dVar);
            data.remove(dVar);
        }
        this.dtR.notifyDataSetChanged();
    }

    public void e(d dVar) {
        bgl.d(TAG, " addExchangedTask model = " + dVar.toString() + " isDataInitiated = " + this.cRX);
        if (!this.cRX || this.dtR.aux()) {
            return;
        }
        List<d> data = this.dtR.getData();
        boolean z = false;
        Iterator<d> it = data.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            if (TextUtils.equals(dVar.dtV, it.next().dtV)) {
                z = true;
                break;
            }
        }
        if (z) {
            return;
        }
        data.add(dVar);
        this.dtR.notifyDataSetChanged();
        this.cCD.clear();
        this.cCD.addAll(data);
    }

    private String aCh() {
        return getArguments().getString(dtL);
    }

    private void s(TextView textView) {
        int color;
        textView.setTextSize(18.0f);
        if (bja.auY().avd()) {
            color = getResources().getColor(b.f.textColorBlackTint_custom);
        } else {
            color = getResources().getColor(b.f.textColorBlackTint);
        }
        textView.setTextColor(color);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void acz() {
        if (this.bXI == null) {
            this.bXI = bfy.fU(getActivity());
        }
        this.bXI.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void acy() {
        if (this.bXI == null || !this.bXI.isShowing()) {
            return;
        }
        this.bXI.dismiss();
        this.bXI = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void gW(String str) {
        bht.a(getContext(), str);
    }

    @Override // def.bjq, def.bfw, android.support.v4.app.Fragment
    public void onDestroyView() {
        bgl.d(TAG, "onDestroyView: ");
        acy();
        super.onDestroyView();
    }

    @Override // def.bjq, android.support.v4.app.Fragment
    public void onDestroy() {
        bgl.d(TAG, "onDestroy: ");
        super.onDestroy();
    }

    @Override // def.bjq, android.support.v4.app.Fragment
    public void onDetach() {
        bgl.d(TAG, "onDetach: ");
        super.onDetach();
    }
}
