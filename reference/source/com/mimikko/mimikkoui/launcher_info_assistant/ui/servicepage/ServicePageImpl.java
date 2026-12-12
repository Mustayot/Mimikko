package com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage;

import android.content.Context;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.IServicePage;
import def.atf;
import def.bak;
import def.bgl;

/* loaded from: classes.dex */
public class ServicePageImpl implements IServicePage {
    private static final String TAG = "ServicePageImpl";
    public static final String cjB = "com.mimikko.mimikkoui.servicepage_service.ServicePageService";
    private ServicePageView cwS;
    a cwT;
    private Context mContext;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServicePage
    public void onPause() {
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServicePage
    public ViewGroup f(Context context, ViewGroup viewGroup) {
        this.mContext = context;
        this.cwS = (ServicePageView) LayoutInflater.from(context).inflate(bak.l.service_page, viewGroup, false);
        Qz();
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
        return this.cwS;
    }

    private void Qz() {
        this.mRecyclerView = (RecyclerView) this.cwS.findViewById(bak.i.recycler_view);
        this.cwT = new a(this.mContext);
        this.mRecyclerView.setLayoutManager(this.cwT.getLayoutManager());
        this.mRecyclerView.addItemDecoration(this.cwT.anB());
        this.mRecyclerView.setAdapter(this.cwT);
        this.cwT.anz();
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServicePage
    public void onResume() {
        if (this.mContext != null) {
            if (b.eL(this.mContext).anG()) {
                bgl.d(TAG, "onResume: cards changed");
                this.cwT.anz();
                b.eL(this.mContext).anH();
            }
            if (this.mRecyclerView != null) {
                this.mRecyclerView.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.-$$Lambda$ServicePageImpl$uqElqUWyLoxa1-AOL1HMfOWInPY
                    @Override // java.lang.Runnable
                    public final void run() {
                        ServicePageImpl.this.anK();
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void anK() {
        c.d(this.mContext, this.mRecyclerView);
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServicePage
    public void onDestroy() {
        if (this.mContext != null) {
            b.eL(this.mContext).anI();
        }
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIh, XW = EventThread.MAIN_THREAD)
    public void gK(String str) {
        if (TextUtils.equals(str, "com.mimikko.mimikkoui.servicepage_service.ServicePageService")) {
            bgl.d(TAG, "scrollInAction: service page");
            if (this.mContext != null) {
                b.eL(this.mContext).ahi();
            }
        }
    }
}
