package com.mimikko.mimikkoui.ui_toolkit_library.skin.service;

import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import android.os.RemoteException;
import android.support.annotation.Nullable;
import com.mimikko.common.bean.SkinInfo;
import def.bib;
import def.bja;

/* loaded from: classes2.dex */
public class UpdateMimikkoProcessSkinDataService extends Service implements bib {
    public static final String TAG = "UpdateWallPaperSkinDataService";
    private Binder cXQ = new bib.a() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.skin.service.UpdateMimikkoProcessSkinDataService.1
        @Override // def.bib
        public void aus() throws RemoteException {
            UpdateMimikkoProcessSkinDataService.this.aus();
        }
    };

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return null;
    }

    @Override // android.app.Service
    @Nullable
    public IBinder onBind(Intent intent) {
        return this.cXQ;
    }

    @Override // def.bib
    public void aus() {
        bja.auY().avf();
        bja.auY().gB(getApplicationContext());
        if (!bja.auY().avd() || bja.auY().gC(getApplicationContext())) {
            return;
        }
        SkinInfo ave = bja.auY().ave();
        bja.auY().a(getApplicationContext(), ave.getSkinThemeColor(), ave.getSkinAlpha(), ave.getSkinFuzzy(), ave.getSkinImgUrl());
    }
}
