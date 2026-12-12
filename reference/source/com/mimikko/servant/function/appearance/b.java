package com.mimikko.servant.function.appearance;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import com.mimikko.common.network.c;
import com.mimikko.servant.beans.ServantAppearanceData;
import com.mimikko.servant.beans.ServantFileAction;
import com.mimikko.servant.beans.VerifyAppearanceResponse;
import com.mimikko.servant.function.appearance.a;
import com.mimikko.servant.receivers.ServantFileReceiver;
import com.mimikko.servant.service.filesystem.FileManagerService;
import com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver;
import com.mimikko.servant.service.filesystem.task.FileTaskInfo;
import com.mimikko.servant.utils.f;
import com.mimikko.servant.utils.g;
import def.beo;
import def.bgl;
import def.big;
import def.bjm;
import def.bkm;
import def.bky;
import def.ib;
import java.util.List;

/* compiled from: AppearanceListPresenter.java */
/* loaded from: classes2.dex */
public class b extends big<a.b> implements a.InterfaceC0083a {
    private static final String TAG = "AppearanceListPresenter";
    public static final String dfQ = "args_key_appearance_list";
    public static final String dfR = "args_key_appearance_";
    private List<ServantAppearanceData> dfS;
    private ServantAppearanceData dfT;
    private a dfU = new a();
    private bky dfV;
    private f dfW;

    @Override // def.big, def.bih
    public void ar(a.b bVar) {
        super.ar((b) bVar);
        this.dfV = (bky) com.mimikko.common.network.a.cl(((a.b) this.cWJ).getContext()).create(bky.class);
        this.dfU.register(((a.b) this.cWJ).getContext());
        this.dfW = f.ayX();
    }

    @Override // def.big, def.bih
    public void onDestroy() {
        this.dfU.unregister(((a.b) this.cWJ).getContext());
        super.onDestroy();
    }

    @Override // com.mimikko.servant.function.appearance.a.InterfaceC0083a
    public void q(Intent intent) {
        this.dfS = intent.getParcelableArrayListExtra(dfQ);
        this.dfT = (ServantAppearanceData) intent.getParcelableExtra(dfR);
        if (this.dfS == null) {
            bgl.d(TAG, "onInitView none mAppearanceDataList= " + this.dfS);
            return;
        }
        ib.c(this.dfS).d($$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY.INSTANCE).f(new $$Lambda$b$SUWJJpNg6Gnt3QqMT84DMnV5XA(this));
        ((a.b) this.cWJ).bn(this.dfS);
    }

    @Override // com.mimikko.servant.function.appearance.a.InterfaceC0083a
    public void m(List<ServantAppearanceData> list, int i) {
        ServantAppearanceData servantAppearanceData = list.get(i);
        if (servantAppearanceData == null) {
            return;
        }
        if (servantAppearanceData.needDownload()) {
            ((a.b) this.cWJ).a(servantAppearanceData);
        } else {
            if (servantAppearanceData.isProcessing() || servantAppearanceData.getStatus() == 1) {
                return;
            }
            this.dfT = servantAppearanceData;
            ib.c(list).d($$Lambda$voU29KX_jUGzvGTAhSv_FnFAuqY.INSTANCE).f(new $$Lambda$b$SUWJJpNg6Gnt3QqMT84DMnV5XA(this));
            ((a.b) this.cWJ).bn(this.dfS);
        }
    }

    @Override // com.mimikko.servant.function.appearance.a.InterfaceC0083a
    public void b(final ServantAppearanceData servantAppearanceData) {
        if (this.cWJ != 0) {
            ((a.b) this.cWJ).ach();
        }
        com.mimikko.common.network.a.a(this.dfV.jF(servantAppearanceData.getAppearanceId()), new c<VerifyAppearanceResponse>(((a.b) this.cWJ).getContext()) { // from class: com.mimikko.servant.function.appearance.b.1
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(VerifyAppearanceResponse verifyAppearanceResponse) {
                bjm.d(b.TAG, " requestServantAppearance  data is " + verifyAppearanceResponse.toString());
                ServantFileAction servantFileAction = new ServantFileAction();
                servantFileAction.setServantId(com.mimikko.mimikkoui.servant_library.utils.b.fy(((a.b) b.this.cWJ).getContext()));
                servantFileAction.setTag(servantAppearanceData.getAppearanceId() + bkm.dbu + servantAppearanceData.getAppearanceName());
                servantFileAction.setHandler(ServantFileAction.HANDLER_SERVANT_APPEARANCE);
                servantFileAction.setMd5(verifyAppearanceResponse.getMd5Value());
                FileManagerService.a(((a.b) b.this.cWJ).getContext(), verifyAppearanceResponse.getPath(), ServantFileReceiver.TAG, servantFileAction, verifyAppearanceResponse.getMd5Value());
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                ((a.b) b.this.cWJ).axt();
            }
        }, ((a.b) this.cWJ).agL());
    }

    @Override // com.mimikko.servant.function.appearance.a.InterfaceC0083a
    public void axu() {
        if (TextUtils.equals(this.dfT.getAppearanceId(), this.dfW.getAppearanceId())) {
            ((a.b) this.cWJ).onFinish();
            return;
        }
        if (g.a(((a.b) this.cWJ).getContext(), this.dfT.toConvertServantAppearance()) && f.ayX().azi()) {
            com.mimikko.mimikkoui.servant_library.utils.b.Q(((a.b) this.cWJ).getContext(), beo.cMY);
        }
        ((a.b) this.cWJ).onFinish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean c(ServantAppearanceData servantAppearanceData) {
        boolean a2 = g.a(this.dfW.getServantId(), servantAppearanceData.toConvertServantAppearance());
        String appearanceId = this.dfT.getAppearanceId();
        if (!a2) {
            bgl.d(TAG, " verifyAppearance do not exist data " + servantAppearanceData);
            return servantAppearanceData.setStatus(3);
        }
        if (!g.k(((a.b) this.cWJ).getContext(), servantAppearanceData.getAppearanceId(), servantAppearanceData.getHash())) {
            servantAppearanceData.setStatus(4);
        }
        if (TextUtils.equals(servantAppearanceData.getAppearanceId(), appearanceId)) {
            return servantAppearanceData.setStatus(1);
        }
        return servantAppearanceData.setStatus(2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Nullable
    public ServantAppearanceData jh(String str) {
        for (ServantAppearanceData servantAppearanceData : this.dfS) {
            if (TextUtils.equals(str, servantAppearanceData.getAppearanceId())) {
                return servantAppearanceData;
            }
        }
        return null;
    }

    /* compiled from: AppearanceListPresenter.java */
    private class a extends AbstractFileTaskReceiver {
        private a() {
        }

        @Override // com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver
        @SuppressLint({"CheckResult"})
        public void a(Context context, FileTaskInfo fileTaskInfo) {
            if (fileTaskInfo != null && TextUtils.equals(fileTaskInfo.getTag(), ServantFileReceiver.TAG) && (fileTaskInfo.ayG() instanceof ServantFileAction)) {
                a(context, fileTaskInfo, (ServantFileAction) fileTaskInfo.ayG());
            }
        }

        private void a(Context context, FileTaskInfo fileTaskInfo, ServantFileAction servantFileAction) {
            bgl.d(b.TAG, " onAction action : " + servantFileAction.toString());
            if (TextUtils.equals(servantFileAction.getHandler(), ServantFileAction.HANDLER_SERVANT_APPEARANCE)) {
                String[] split = servantFileAction.getTag().split(bkm.dbu);
                boolean z = false;
                ServantAppearanceData jh = b.this.jh(split[0]);
                if (jh == null) {
                    return;
                }
                boolean z2 = FileTaskInfo.Type.DOWNLOAD == fileTaskInfo.ayC();
                switch (fileTaskInfo.ayF()) {
                    case PROGRESS:
                    case PREPARE_BEGIN:
                    case PREPARE_COMPLETE:
                    case PAUSE:
                        z = jh.setStatus(z2 ? 5 : 6);
                        break;
                    case CANCEL:
                    case ERROR:
                        z = jh.setStatus(z2 ? 7 : 8);
                        break;
                    case COMPLETE:
                        b.this.c(jh);
                        z = true;
                        break;
                }
                if (z) {
                    ((a.b) b.this.cWJ).bn(b.this.dfS);
                }
            }
        }
    }
}
