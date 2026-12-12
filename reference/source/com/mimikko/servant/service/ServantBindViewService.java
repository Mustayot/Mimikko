package com.mimikko.servant.service;

import android.content.Context;
import android.util.Log;
import android.view.View;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.common.utils.eventbus.b;
import com.mimikko.mimikkoui.servant_service.IServantBindViewCallBack;
import com.mimikko.mimikkoui.servant_service.IServantBindViewService;
import def.atf;
import def.bjm;
import def.bkz;

/* loaded from: classes.dex */
public class ServantBindViewService implements IServantBindViewService {
    private static final String TAG = "ServantBindViewService";
    private bkz diG;

    @Override // com.mimikko.mimikkoui.servant_service.IServantBindViewService
    public View getServantView(Context context, IServantBindViewCallBack iServantBindViewCallBack) {
        Log.i(TAG, "in ServantUIService getOverlayView");
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
        this.diG = hb(context);
        return this.diG.a(iServantBindViewCallBack);
    }

    @Override // com.mimikko.mimikkoui.servant_service.IServantBindViewService
    public void onResume() {
        bjm.d(TAG, "onResume...");
        if (this.diG == null) {
            return;
        }
        this.diG.onResume();
    }

    @Override // com.mimikko.mimikkoui.servant_service.IServantBindViewService
    public void onPause() {
        bjm.d(TAG, "onPause...");
        if (this.diG == null) {
            return;
        }
        this.diG.onPause();
    }

    @Override // com.mimikko.mimikkoui.servant_service.IServantBindViewService
    public void onDestroy() {
        if (this.diG == null) {
            return;
        }
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        this.diG.atu();
    }

    @Override // com.mimikko.mimikkoui.servant_service.IServantBindViewService
    public void setDefault() {
        this.diG.setDefault();
    }

    @b(XV = atf.bIq, XW = EventThread.MAIN_THREAD)
    private void i(Boolean bool) {
        this.diG.h(bool);
    }

    private bkz hb(Context context) {
        if (this.diG == null) {
            this.diG = new bkz(context);
        }
        return this.diG;
    }
}
