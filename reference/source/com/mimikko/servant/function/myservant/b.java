package com.mimikko.servant.function.myservant;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.SparseArray;
import com.mimikko.common.bean.e;
import com.mimikko.common.config.enums.Language;
import com.mimikko.common.network.ErrorCode;
import com.mimikko.common.network.c;
import com.mimikko.servant.b;
import com.mimikko.servant.beans.PackageInfo;
import com.mimikko.servant.beans.RewardInfo;
import com.mimikko.servant.beans.ServantAppearance;
import com.mimikko.servant.beans.ServantAppearanceData;
import com.mimikko.servant.beans.ServantColor;
import com.mimikko.servant.beans.ServantFileAction;
import com.mimikko.servant.beans.ServantProduct;
import com.mimikko.servant.beans.ServantProductData;
import com.mimikko.servant.beans.VoicePackageInfo;
import com.mimikko.servant.function.appearance.AppearanceListActivity;
import com.mimikko.servant.function.myservant.a;
import com.mimikko.servant.function.myservant.b;
import com.mimikko.servant.models.ServantEntity;
import com.mimikko.servant.receivers.ServantFileReceiver;
import com.mimikko.servant.service.filesystem.FileManagerService;
import com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver;
import com.mimikko.servant.service.filesystem.task.FileTaskInfo;
import com.mimikko.servant.utils.f;
import com.mimikko.servant.utils.g;
import def.atf;
import def.bep;
import def.bgl;
import def.bgz;
import def.bhc;
import def.bhe;
import def.bhl;
import def.big;
import def.bjm;
import def.bky;
import def.ib;
import def.ij;
import def.is;
import def.jr;
import io.reactivex.Observable;
import io.reactivex.functions.Consumer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* compiled from: MyServantPresenter.java */
/* loaded from: classes.dex */
public class b extends big<a.b> implements a.InterfaceC0086a {
    private static final String TAG = "MyServantPresenter";
    private static final boolean dhp = true;
    private static final boolean dhq = true;
    private ServantAppearanceData dfT;
    private bky dfV;
    private RewardInfo dhC;
    private ServantEntity dhs;
    private boolean dht = false;
    private boolean dhu = false;
    private int dhv = 1;
    private boolean dhw = false;
    private ArrayList<ServantAppearanceData> dhx = new ArrayList<>();
    private List<VoicePackageInfo> dhy = new ArrayList();
    private List<Language> dhz = new ArrayList();
    private SparseArray<String> dhA = new SparseArray<>();
    private List<RewardInfo.NickName> dhB = new ArrayList();
    private AbstractFileTaskReceiver dhD = new AbstractFileTaskReceiver() { // from class: com.mimikko.servant.function.myservant.b.8
        @Override // com.mimikko.servant.service.filesystem.task.AbstractFileTaskReceiver
        public void a(Context context, FileTaskInfo fileTaskInfo) {
            if (fileTaskInfo != null && TextUtils.equals(fileTaskInfo.getTag(), ServantFileReceiver.TAG) && (fileTaskInfo.ayG() instanceof ServantFileAction)) {
                a(context, fileTaskInfo, (ServantFileAction) fileTaskInfo.ayG());
            }
        }

        private void a(Context context, FileTaskInfo fileTaskInfo, ServantFileAction servantFileAction) {
            bgl.d(b.TAG, " onAction action : " + servantFileAction.toString());
            if (TextUtils.equals(servantFileAction.getHandler(), "language")) {
                int level = servantFileAction.getLevel();
                String language = servantFileAction.getLanguage();
                String servantId = servantFileAction.getServantId();
                String nickName = servantFileAction.getNickName();
                VoicePackageInfo a = TextUtils.isEmpty(nickName) ? b.this.a(servantId, level, Language.from(language)) : b.this.b(b.this.ai(nickName, language), servantId, nickName, language);
                if (a == null) {
                    return;
                }
                boolean z = false;
                boolean z2 = fileTaskInfo.ayC() == FileTaskInfo.Type.DOWNLOAD;
                switch (AnonymousClass9.dfZ[fileTaskInfo.ayF().ordinal()]) {
                    case 1:
                    case 2:
                    case 3:
                        z = a.setStatus(z2 ? 7 : 8);
                        break;
                    case 4:
                    case 5:
                        z = a.setStatus(z2 ? 5 : 6);
                        break;
                    case 6:
                        if (TextUtils.isEmpty(nickName)) {
                            b.this.k(a);
                        } else {
                            b.this.l(a);
                        }
                        z = true;
                        break;
                }
                if (z) {
                    b.this.h(a);
                }
            }
        }
    };
    private f dhr = f.ayX();

    @Override // def.big, def.bih
    /* renamed from: a, reason: avoid collision after fix types in other method and merged with bridge method [inline-methods] */
    public void ar(a.b bVar) {
        super.ar((b) bVar);
        this.dfV = (bky) com.mimikko.common.network.a.cl(((a.b) this.cWJ).getContext()).create(bky.class);
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
        this.dhD.register(((a.b) this.cWJ).getContext());
        if (TextUtils.equals(bep.cNf, g.azr())) {
            ib.b(Language.values()).f(new ij() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$Wfn5hKBEYKTi3WrLFD9fwIr81vs
                @Override // def.ij
                public final void accept(Object obj) {
                    b.this.a((Language) obj);
                }
            });
        } else {
            this.dhz.add(this.dhr.azc());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Language language) {
        this.dhz.add(language);
    }

    @Override // def.big, def.bih
    public void onDestroy() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        this.dhD.unregister(((a.b) this.cWJ).getContext());
        super.onDestroy();
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void ZQ() {
        ((a.b) this.cWJ).fe(true);
        ((a.b) this.cWJ).fd(true);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void onResume() {
        this.dht = bhc.isNetworkAvailable(((a.b) this.cWJ).getContext());
        boolean ayc = ayc();
        boolean Xq = com.mimikko.common.b.Xq();
        String str = null;
        if (Xq) {
            if ((this.dhu != Xq || ayc) && this.dht) {
                ((a.b) this.cWJ).oJ(-1);
                ayl();
                ayk();
                i(a(this.dhr.getServantId(), this.dhr.getServantLevel(), this.dhr.azc()));
            }
        } else {
            this.dfT = b((ServantAppearance) null);
            this.dhv = 1;
            if (this.dhr != null) {
                this.dhr.setServantLevel(1);
            }
        }
        if (!Xq || !this.dht) {
            b(new RewardInfo());
        }
        aye();
        a.b bVar = (a.b) this.cWJ;
        if (!Xq) {
            str = ((a.b) this.cWJ).getContext().getString(b.n.servant_not_login);
        } else if (!this.dht) {
            str = ((a.b) this.cWJ).getContext().getString(b.n.servant_no_network);
        }
        bVar.js(str);
        this.dhu = Xq;
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void axU() {
        if (!com.mimikko.common.b.Xq()) {
            ((a.b) this.cWJ).fB(((a.b) this.cWJ).getContext().getString(b.n.servant_go_to_login));
        } else if (this.dhC != null && this.dhC.getEnergy() <= 0) {
            ((a.b) this.cWJ).fB(((a.b) this.cWJ).getContext().getString(b.n.servant_not_energy_values));
        } else {
            com.mimikko.common.network.a.a(this.dfV.jz(this.dhr.getServantId()), new c<RewardInfo>() { // from class: com.mimikko.servant.function.myservant.b.1
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(RewardInfo rewardInfo) {
                    bgl.d(b.TAG, " exchangeEnergy onSuccess data " + rewardInfo);
                    if (rewardInfo != null) {
                        b.this.b(rewardInfo);
                        b.this.ayh();
                    }
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z) {
                    bgl.d(b.TAG, " exchangeEnergy onEnd success " + z);
                }
            }, ((a.b) this.cWJ).agL());
        }
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void axV() {
        VoicePackageInfo a = a(this.dhr.getServantId(), this.dhv, this.dhr.azc());
        if (a.getStatus() == 0) {
            k(a);
            return;
        }
        if (a.isProcessing()) {
            return;
        }
        if (a.needDownload()) {
            ((a.b) this.cWJ).a(a);
            return;
        }
        this.dhr.setServantLevel(this.dhv);
        aye();
        k(a);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void axW() {
        VoicePackageInfo a = a(this.dhr.getServantId(), this.dhr.getServantLevel(), this.dhr.azc());
        if (TextUtils.isEmpty(a.getId())) {
            return;
        }
        ((a.b) this.cWJ).a(a);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void axX() {
        if (this.dhx.size() <= 0) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.n.msg_request_data));
            return;
        }
        Context context = ((a.b) this.cWJ).getContext();
        Intent intent = new Intent(context, (Class<?>) AppearanceListActivity.class);
        intent.putParcelableArrayListExtra(com.mimikko.servant.function.appearance.b.dfQ, this.dhx);
        intent.putExtra(com.mimikko.servant.function.appearance.b.dfR, this.dfT);
        context.startActivity(intent);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void axY() {
        if (this.dhw) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.n.msg_request_data));
            return;
        }
        if (this.dfT == null) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.n.msg_please_select_appearace));
            return;
        }
        int i = 0;
        int i2 = -1;
        Iterator<ServantColor> it = this.dfT.getAppearanceColors().iterator();
        while (it.hasNext()) {
            if (it.next().getDisplayName().equals(this.dhr.getColorName())) {
                i2 = i;
            }
            i++;
        }
        ((a.b) this.cWJ).a(this.dfT, i2);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void axZ() {
        if (!TextUtils.equals(this.dhr.azd(), g.dkU)) {
            bgl.d(TAG, " onClickSelectLanguage curretn nickname is not default" + this.dhr.azd());
            return;
        }
        if (this.dhw || this.dhy.size() <= 0) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.n.msg_request_data));
            return;
        }
        int i = -1;
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < this.dhz.size(); i2++) {
            Language language = this.dhz.get(i2);
            VoicePackageInfo a = a(this.dhr.getServantId(), this.dhr.getServantLevel(), language);
            if (a.getStatus() == 0) {
                k(a);
            }
            if (TextUtils.equals(language.getTag(), this.dhr.azc().getTag())) {
                i = i2;
            }
            arrayList.add(a);
        }
        ((a.b) this.cWJ).a(arrayList, i, 2);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void aya() {
        if (!TextUtils.equals(this.dhr.azd(), g.dkU)) {
            bgl.d(TAG, " onClickSelectLevel curretn nickname is not default" + this.dhr.azd());
            return;
        }
        if (this.dhw || this.dhA.size() <= 0) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.n.msg_request_data));
            return;
        }
        int i = -1;
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < this.dhA.size(); i2++) {
            int keyAt = this.dhA.keyAt(i2);
            VoicePackageInfo a = a(this.dhr.getServantId(), keyAt, this.dhr.azc());
            if (a.getStatus() == 0) {
                k(a);
            }
            if (keyAt == this.dhr.getServantLevel()) {
                i = i2;
            }
            arrayList.add(a);
        }
        ((a.b) this.cWJ).a(arrayList, i, 1);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void ayb() {
        VoicePackageInfo b;
        if (this.dhw || this.dhB.size() <= 0) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.n.msg_request_data));
            return;
        }
        int i = -1;
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < this.dhB.size(); i2++) {
            RewardInfo.NickName nickName = this.dhB.get(i2);
            if (TextUtils.equals(nickName.name, g.dkU)) {
                b = new VoicePackageInfo();
                b.setNickName(nickName.name);
            } else {
                b = b(nickName.id, this.dhr.getServantId(), nickName.name, nickName.language);
                if (b.getStatus() == 0) {
                    l(b);
                }
            }
            if (TextUtils.equals(this.dhr.azd(), nickName.name)) {
                i = i2;
            }
            arrayList.add(b);
        }
        ((a.b) this.cWJ).a(arrayList, i, 3);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void a(ServantColor servantColor) {
        bgl.d(TAG, " in onSelectedAppearanceColor color : " + servantColor);
        if (g.a(((a.b) this.cWJ).getContext(), this.dfT.toConvertServantAppearance(), servantColor)) {
            ((a.b) this.cWJ).m(servantColor.getDisplayName(), (this.dfT == null || this.dfT.getAppearanceColors() == null || this.dfT.getAppearanceColors().size() <= 1) ? false : true);
        }
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void d(VoicePackageInfo voicePackageInfo) {
        bgl.d(TAG, " in onSelectedVoicePackage vpk : " + voicePackageInfo);
        if (voicePackageInfo.isProcessing()) {
            return;
        }
        if (voicePackageInfo.needDownload()) {
            ((a.b) this.cWJ).a(voicePackageInfo);
            return;
        }
        this.dhr.setServantLevel(voicePackageInfo.getLevel());
        this.dhr.b(voicePackageInfo.getLanguage());
        aye();
        ayf();
        VoicePackageInfo a = a(this.dhr.getServantId(), this.dhv, voicePackageInfo.getLanguage());
        if (voicePackageInfo.getStatus() == 0) {
            k(a);
        }
        j(a);
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void e(VoicePackageInfo voicePackageInfo) {
        bgl.d(TAG, " in onSelectedNicknameVoicePkg vpk : " + voicePackageInfo);
        if (TextUtils.equals(voicePackageInfo.getNickName(), g.dkU)) {
            VoicePackageInfo a = a(this.dhr.getServantId(), this.dhr.getServantLevel(), this.dhr.azc());
            a.setLanguage(this.dhr.azc());
            if (a.getStatus() != 2) {
                int i = 0;
                while (true) {
                    if (i >= this.dhz.size()) {
                        break;
                    }
                    if (a(this.dhr.getServantId(), this.dhr.getServantLevel(), this.dhz.get(i)).getStatus() == 2) {
                        voicePackageInfo.setLanguage(this.dhz.get(i));
                        break;
                    }
                    i++;
                }
            }
        } else {
            if (voicePackageInfo.isProcessing()) {
                return;
            }
            if (voicePackageInfo.needDownload()) {
                ((a.b) this.cWJ).b(voicePackageInfo);
                return;
            }
        }
        this.dhr.jT(voicePackageInfo.getNickName());
        ayg();
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void f(final VoicePackageInfo voicePackageInfo) {
        bgl.d(TAG, " requestDownloadVoicePackage ... vpk " + voicePackageInfo);
        com.mimikko.common.network.a.a(this.dfV.F(voicePackageInfo.getId(), 2), new c<com.mimikko.common.bean.c<e>>() { // from class: com.mimikko.servant.function.myservant.b.2
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<e> cVar) {
                bgl.d(b.TAG, " requestDownloadVoicePackage onSuccess: " + cVar);
                ServantFileAction servantFileAction = new ServantFileAction();
                servantFileAction.setLevel(voicePackageInfo.getLevel());
                servantFileAction.setLanguage(voicePackageInfo.getLanguage().getTag());
                servantFileAction.setServantId(com.mimikko.mimikkoui.servant_library.utils.b.fy(((a.b) b.this.cWJ).getContext()));
                servantFileAction.setHandler("language");
                FileManagerService.a(((a.b) b.this.cWJ).getContext(), cVar.getValue().getValue(), ServantFileReceiver.TAG, servantFileAction);
            }

            @Override // com.mimikko.common.network.c
            public void a(boolean z, ErrorCode.Error error) {
                super.a(z, error);
                if (error == null || error.getCode() != 113 || b.this.cWJ == null) {
                    return;
                }
                ((a.b) b.this.cWJ).ah(b.this.dhr.getServantId(), b.this.getServantName());
            }
        }, ((a.b) this.cWJ).agL());
    }

    @Override // com.mimikko.servant.function.myservant.a.InterfaceC0086a
    public void g(final VoicePackageInfo voicePackageInfo) {
        bgl.d(TAG, " requestNicknameVoicePackage ... vpk " + voicePackageInfo);
        com.mimikko.common.network.a.a(this.dfV.jB(voicePackageInfo.getId()), new c<com.mimikko.common.bean.c<e>>() { // from class: com.mimikko.servant.function.myservant.b.3
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<e> cVar) {
                bgl.d(b.TAG, " requestNicknameVoicePackage onSuccess: " + cVar);
                ServantFileAction servantFileAction = new ServantFileAction();
                servantFileAction.setNickName(voicePackageInfo.getNickName());
                servantFileAction.setLevel(Math.max(1, voicePackageInfo.getLevel()));
                servantFileAction.setLanguage(voicePackageInfo.getLanguage().getTag());
                servantFileAction.setServantId(com.mimikko.mimikkoui.servant_library.utils.b.fy(((a.b) b.this.cWJ).getContext()));
                servantFileAction.setHandler("language");
                FileManagerService.a(((a.b) b.this.cWJ).getContext(), cVar.getValue().getValue(), ServantFileReceiver.TAG, servantFileAction);
            }

            @Override // com.mimikko.common.network.c
            public void a(boolean z, ErrorCode.Error error) {
                super.a(z, error);
                if (error == null || error.getCode() != 113 || b.this.cWJ == null) {
                    return;
                }
                ((a.b) b.this.cWJ).ah(b.this.dhr.getServantId(), b.this.getServantName());
            }
        }, ((a.b) this.cWJ).agL());
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIx)
    public void jw(final String str) {
        List ve = ib.c(this.dhy).d(new jr() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$SsXfKTiQIFnLmZpY3seq6mvJMdw
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = b.a(str, (VoicePackageInfo) obj);
                return a;
            }
        }).ve();
        bgl.d(TAG, " onDeleteServant servantId: " + str + " delete result: " + this.dhy.removeAll(ve) + " needDeleteVpk " + ve);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(String str, VoicePackageInfo voicePackageInfo) {
        return TextUtils.equals(voicePackageInfo.getServantId(), str);
    }

    private boolean ayc() {
        ServantEntity servantEntity = this.dhs;
        this.dhs = g.azo();
        ((a.b) this.cWJ).k(getServantName(), com.mimikko.common.b.Xq());
        ((a.b) this.cWJ).jr(g.azq());
        if (this.dfT == null || !TextUtils.equals(this.dfT.getAppearanceId(), this.dhr.getAppearanceId())) {
            ayi();
        }
        ayd();
        ayf();
        return servantEntity == null || !TextUtils.equals(this.dhs.getId(), servantEntity.getId());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(RewardInfo rewardInfo) {
        this.dhC = rewardInfo;
        bs(this.dhC.getLevelInfo());
        bt(this.dhC.getNickNames());
        this.dhv = Math.max(rewardInfo.getLevel(), this.dhr.getServantLevel());
        ((a.b) this.cWJ).bZ(rewardInfo.getLove(), rewardInfo.getMaxlove());
        ((a.b) this.cWJ).ca(rewardInfo.getEnergy(), rewardInfo.getMaxEnergy());
        aye();
        ayg();
        ((a.b) this.cWJ).fd(rewardInfo.getLevelInfo() != null);
        ((a.b) this.cWJ).fe(this.dhB.size() > 0);
    }

    private void ayd() {
        boolean z = false;
        ((a.b) this.cWJ).l(this.dhr.getAppearanceName(), this.dfT != null);
        a.b bVar = (a.b) this.cWJ;
        String colorName = this.dhr.getColorName();
        if (this.dfT != null && this.dfT.getAppearanceColors() != null && this.dfT.getAppearanceColors().size() > 1) {
            z = true;
        }
        bVar.m(colorName, z);
    }

    private void aye() {
        String str;
        String str2;
        int servantLevel = this.dhr.getServantLevel();
        int max = Math.max(servantLevel, this.dhv);
        String str3 = this.dhA.get(servantLevel);
        if (TextUtils.isEmpty(str3)) {
            bgl.d(TAG, " refreshServantLevel level description is empty ");
        }
        String str4 = this.dhA.get(max);
        if (TextUtils.isEmpty(str4)) {
            bgl.d(TAG, " refreshServantLevel maxLevel description is empty ");
        }
        boolean z = false;
        boolean z2 = TextUtils.isEmpty(str3) && TextUtils.isEmpty(str4);
        if (servantLevel == max) {
            a.b bVar = (a.b) this.cWJ;
            if (z2) {
                str2 = "Lv " + servantLevel;
            } else {
                str2 = str3;
            }
            bVar.jt(str2);
        } else {
            a.b bVar2 = (a.b) this.cWJ;
            if (z2) {
                str = "Lv " + servantLevel + " ——>>  Lv " + max;
            } else {
                str = str3 + " ——>> " + str4;
            }
            bVar2.jt(str);
        }
        a.b bVar3 = (a.b) this.cWJ;
        if (this.dhA.size() > 1 && com.mimikko.common.b.Xq() && this.dht) {
            z = true;
        }
        bVar3.p(str3, z);
    }

    private void ayf() {
        ((a.b) this.cWJ).n(this.dhr.azc().getDisplayName(), com.mimikko.common.b.Xq() && this.dht);
    }

    private void ayg() {
        ((a.b) this.cWJ).o(this.dhr.azd(), this.dhB.size() > 1 && com.mimikko.common.b.Xq() && this.dht);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void h(VoicePackageInfo voicePackageInfo) {
        i(voicePackageInfo);
        j(voicePackageInfo);
        ((a.b) this.cWJ).c(voicePackageInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public VoicePackageInfo a(final String str, final int i, final Language language) {
        VoicePackageInfo voicePackageInfo = (VoicePackageInfo) bgz.a((Iterable) this.dhy, new bgz.a() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$BKQg6PKr9y7aNzJHwsed6ghiGHI
            @Override // def.bgz.a
            public final boolean filter(Iterator it, Object obj) {
                boolean a;
                a = b.a(str, i, language, it, (VoicePackageInfo) obj);
                return a;
            }
        });
        if (voicePackageInfo == null) {
            voicePackageInfo = new VoicePackageInfo(str, i, language);
            voicePackageInfo.setLevelDisplayName(this.dhA.get(i));
            voicePackageInfo.setNickName(g.dkU);
            this.dhy.add(voicePackageInfo);
        }
        if (TextUtils.isEmpty(voicePackageInfo.getLevelDisplayName())) {
            voicePackageInfo.setLevelDisplayName(this.dhA.get(i));
        }
        return voicePackageInfo;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(String str, int i, Language language, Iterator it, VoicePackageInfo voicePackageInfo) {
        return TextUtils.equals(str, voicePackageInfo.getServantId()) && voicePackageInfo.getLevel() == i && TextUtils.equals(voicePackageInfo.getLanguage().getTag(), language.getTag());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public VoicePackageInfo b(final String str, final String str2, final String str3, final String str4) {
        VoicePackageInfo voicePackageInfo = (VoicePackageInfo) bgz.a((Iterable) this.dhy, new bgz.a() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$EKqqqrUSfyhw1MPKWd0R9oj1CjY
            @Override // def.bgz.a
            public final boolean filter(Iterator it, Object obj) {
                boolean a;
                a = b.a(str2, str, str4, str3, it, (VoicePackageInfo) obj);
                return a;
            }
        });
        if (voicePackageInfo != null) {
            return voicePackageInfo;
        }
        VoicePackageInfo voicePackageInfo2 = new VoicePackageInfo(str, str2, str3, Language.from(str4));
        this.dhy.add(voicePackageInfo2);
        return voicePackageInfo2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(String str, String str2, String str3, String str4, Iterator it, VoicePackageInfo voicePackageInfo) {
        return TextUtils.equals(str, voicePackageInfo.getServantId()) && TextUtils.equals(str2, voicePackageInfo.getNickNameId()) && TextUtils.equals(str3, voicePackageInfo.getLanguage().getTag()) && TextUtils.equals(str4, voicePackageInfo.getNickName());
    }

    private void i(@NonNull VoicePackageInfo voicePackageInfo) {
        String str = null;
        if (!TextUtils.equals(voicePackageInfo.getNickName(), g.dkU)) {
            ((a.b) this.cWJ).ju(null);
            return;
        }
        bgl.d(TAG, " checkNowVoickPackageStatus ... vpk " + voicePackageInfo);
        int level = voicePackageInfo.getLevel();
        String displayName = voicePackageInfo.getLanguage().getDisplayName();
        if (level == this.dhr.getServantLevel() && TextUtils.equals(voicePackageInfo.getLanguage().getTag(), this.dhr.azc().getTag()) && TextUtils.equals(voicePackageInfo.getServantId(), this.dhr.getServantId())) {
            int status = voicePackageInfo.getStatus();
            if (status != 0) {
                switch (status) {
                    case 3:
                    case 4:
                    case 5:
                    case 6:
                    case 9:
                        str = ((a.b) this.cWJ).getContext().getString(b.n.servant_file_not_complete, Integer.valueOf(level), displayName);
                        break;
                    case 7:
                        str = ((a.b) this.cWJ).getContext().getString(b.n.servant_file_downloading, Integer.valueOf(level), displayName);
                        break;
                    case 8:
                        str = ((a.b) this.cWJ).getContext().getString(b.n.servant_file_unzipping, Integer.valueOf(level), displayName);
                        break;
                    default:
                        str = "";
                        break;
                }
            } else {
                k(voicePackageInfo);
            }
            ((a.b) this.cWJ).ju(str);
        }
    }

    private void j(@NonNull VoicePackageInfo voicePackageInfo) {
        if (TextUtils.equals(voicePackageInfo.getNickName(), g.dkU)) {
            bgl.d(TAG, " checkMaxVoicePackageStatus... vpk " + voicePackageInfo);
            if (voicePackageInfo.getLevel() == this.dhv && TextUtils.equals(voicePackageInfo.getLanguage().getTag(), this.dhr.azc().getTag()) && TextUtils.equals(voicePackageInfo.getServantId(), this.dhr.getServantId())) {
                if (this.dhr.getServantLevel() == this.dhv) {
                    ((a.b) this.cWJ).oJ(-1);
                } else {
                    ((a.b) this.cWJ).oJ(voicePackageInfo.getStatus());
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ayh() {
        VoicePackageInfo a = a(this.dhr.getServantId(), Math.max(this.dhv, this.dhr.getServantLevel()), this.dhr.azc());
        if (a.getStatus() == 0) {
            k(a);
        } else {
            j(a);
        }
    }

    private void bs(List<RewardInfo.Level> list) {
        if (list == null) {
            return;
        }
        this.dhA.clear();
        for (RewardInfo.Level level : list) {
            this.dhA.put(level.level, level.description);
        }
        bgl.d(TAG, " filterLevel mLevels is " + this.dhA);
    }

    private void bt(List<RewardInfo.NickName> list) {
        this.dhB.clear();
        this.dhB.add(new RewardInfo.NickName(g.dkU, this.dhr.azc().getTag()));
        if (list != null) {
            this.dhB.addAll(list);
        }
        bgl.d(TAG, " filterNicknams mNicknameList is " + this.dhB);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bu(@Nullable List<ServantProductData> list) {
        List ve = ib.c(list).d(new jr() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$vaalVnNxD8Wl69dbLT62jFwbVaM
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean d;
                d = b.d((ServantProductData) obj);
                return d;
            }
        }).o(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$iRD652SgvaReFf0Ree0mG0nEDgg
            @Override // def.is
            public final Object apply(Object obj) {
                String c;
                c = b.c((ServantProductData) obj);
                return c;
            }
        }).j(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$6xyJfJ7T5zrgUDfLZhVS5WCIvMg
            @Override // def.is
            public final Object apply(Object obj) {
                return ((ServantProductData) obj).getAppearance();
            }
        }).d(new jr() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$UqCxpdn67dbbwE5Grx4d6HLs0yE
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean d;
                d = b.d((ServantAppearance) obj);
                return d;
            }
        }).d(new jr() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$l2wkyY_iPdS2-Uwn433pxPIEMzo
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean c;
                c = b.c((ServantAppearance) obj);
                return c;
            }
        }).j(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$tZwBjGJjLuERenUhosrWB2My0fw
            @Override // def.is
            public final Object apply(Object obj) {
                ServantAppearanceData b;
                b = b.this.b((ServantAppearance) obj);
                return b;
            }
        }).ve();
        this.dhx.clear();
        this.dhx.addAll(ve);
        ayj();
        bgl.d(TAG, " filterAppearanceList mAppearancesList Size : " + this.dhx.size() + " mData " + this.dhx);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean d(ServantProductData servantProductData) {
        return servantProductData.getAppearance() != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String c(ServantProductData servantProductData) {
        return servantProductData.getAppearance().getId();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean d(ServantAppearance servantAppearance) {
        return !TextUtils.isEmpty(servantAppearance.getDisplayName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean c(ServantAppearance servantAppearance) {
        return (servantAppearance.getColors() == null || servantAppearance.getColors().isEmpty()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bv(List<ServantProductData> list) {
        List ve = ib.c(list).d(new jr() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$GPN3vkhKCBCN03Ya8CHju6jqd80
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean b;
                b = b.b((ServantProductData) obj);
                return b;
            }
        }).j(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$MocQsMMM7SJ1pvjxynIpXgF7Ntw
            @Override // def.is
            public final Object apply(Object obj) {
                String a;
                a = b.a((ServantProductData) obj);
                return a;
            }
        }).vc().j(new is() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$KE9LIcXh6Fn36WzyTJF-5f9rp3k
            @Override // def.is
            public final Object apply(Object obj) {
                return Language.from((String) obj);
            }
        }).d(new jr() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$fYacLkt7HErYPPq6Te9U8_XkE8U
            @Override // def.jr
            public final boolean test(Object obj) {
                return bhe.nonNull((Language) obj);
            }
        }).ve();
        if (ve.size() > 1) {
            Collections.sort(ve, new Comparator() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$4CelNnmEEzlqRzMQjCkcOwA98i4
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int a;
                    a = b.a((Language) obj, (Language) obj2);
                    return a;
                }
            });
        }
        this.dhz.clear();
        this.dhz.addAll(ve);
        bgl.d(TAG, " filterLanguageList ... mLanguages : " + this.dhz);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean b(ServantProductData servantProductData) {
        return (servantProductData == null || servantProductData.getVoicePackage() == null) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String a(ServantProductData servantProductData) {
        return servantProductData.getVoicePackage().getLanguage();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int a(Language language, Language language2) {
        return Language.indexOf(language) - Language.indexOf(language2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ayi() {
        ib.d(this.dhx).d(new jr() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$jrLsk_qjIH7qC-rwkhp9GxjNDzs
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean e;
                e = b.this.e((ServantAppearanceData) obj);
                return e;
            }
        }).vc().vi().d(new ij() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$XJ1duV3rVDopPzgxJqc_qQy2rHE
            @Override // def.ij
            public final void accept(Object obj) {
                b.this.d((ServantAppearanceData) obj);
            }
        });
        ayd();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean e(ServantAppearanceData servantAppearanceData) {
        return TextUtils.equals(this.dhr.getAppearanceId(), servantAppearanceData.getAppearanceId());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(ServantAppearanceData servantAppearanceData) {
        this.dfT = servantAppearanceData;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ayj() {
        boolean z;
        ServantAppearanceData b = b((ServantAppearance) null);
        if (b != null) {
            Iterator<ServantAppearanceData> it = this.dhx.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z = false;
                    break;
                } else if (TextUtils.equals(it.next().getAppearanceId(), b.getAppearanceId())) {
                    z = true;
                    break;
                }
            }
            if (z) {
                return;
            }
            bgl.d(TAG, " in filterAppearanceList has not default skin, add it");
            this.dhx.add(0, b);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getServantName() {
        return com.mimikko.mimikkoui.servant_library.utils.b.hR(this.dhr.getServantId());
    }

    private void ayk() {
        com.mimikko.common.network.a.a(this.dfV.jy(this.dhr.getServantId()), new c<RewardInfo>() { // from class: com.mimikko.servant.function.myservant.b.4
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(RewardInfo rewardInfo) {
                bgl.d(b.TAG, " requestGetRewardInfo onSuccess RewardInfo " + rewardInfo);
                if (rewardInfo != null) {
                    b.this.b(rewardInfo);
                    b.this.ayh();
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                bgl.d(b.TAG, " requestGetRewardInfo onEnd success " + z);
            }
        }, ((a.b) this.cWJ).agL());
    }

    private void ayl() {
        com.mimikko.common.network.a.a(this.dfV.b(this.dhr.getServantId(), "", this.dhr.getServantLevel(), 2), new c<com.mimikko.common.bean.f<ServantProduct>>() { // from class: com.mimikko.servant.function.myservant.b.5
            @Override // com.mimikko.common.network.c
            public void onStart() {
                super.onStart();
                b.this.dhw = true;
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.f<ServantProduct> fVar) {
                if (fVar != null) {
                    b.this.bu(g.by(fVar.getRows()));
                    b.this.bv(g.bz(fVar.getRows()));
                    b.this.ayi();
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                bjm.d(b.TAG, "requestUserOwnCommodity onEnd success=" + z);
                b.this.dhw = false;
                if (z) {
                    return;
                }
                b.this.dhx.clear();
                b.this.ayj();
                b.this.ayi();
            }
        }, ((a.b) this.cWJ).agL());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k(VoicePackageInfo voicePackageInfo) {
        voicePackageInfo.setStatus(1);
        com.mimikko.common.network.a.a(this.dfV.a(voicePackageInfo.getServantId(), voicePackageInfo.getLevel(), voicePackageInfo.getLanguage().getTag(), 2), new AnonymousClass6(voicePackageInfo), ((a.b) this.cWJ).agL());
    }

    /* compiled from: MyServantPresenter.java */
    /* renamed from: com.mimikko.servant.function.myservant.b$6, reason: invalid class name */
    /* loaded from: classes2.dex */
    class AnonymousClass6 extends c<com.mimikko.common.bean.c<PackageInfo>> {
        final /* synthetic */ VoicePackageInfo dhG;

        AnonymousClass6(VoicePackageInfo voicePackageInfo) {
            this.dhG = voicePackageInfo;
        }

        @Override // com.mimikko.common.network.c
        @SuppressLint({"CheckResult"})
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(final com.mimikko.common.bean.c<PackageInfo> cVar) {
            this.dhG.setId(cVar.getValue().getId());
            bgl.d(b.TAG, " verifyVoicePackageFile onSuccess data " + cVar);
            bgl.d(b.TAG, " verifyVoicePackageFile onSuccess vpkInfo " + this.dhG);
            Observable<Boolean> a = g.a(this.dhG.getServantId(), cVar.getValue());
            final VoicePackageInfo voicePackageInfo = this.dhG;
            a.subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$6$yra2-3cbN5OkT6toyHZDiFr3xJE
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.AnonymousClass6.this.a(cVar, voicePackageInfo, (Boolean) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(com.mimikko.common.bean.c cVar, VoicePackageInfo voicePackageInfo, Boolean bool) throws Exception {
            bgl.d(b.TAG, " verifyVoicePackageFile valid = " + bool);
            int level = ((PackageInfo) cVar.getValue()).getLevel();
            String language = ((PackageInfo) cVar.getValue()).getLanguage();
            int servantLevel = b.this.dhr.getServantLevel();
            bgl.d(b.TAG, " verifyVoicePackageFile level = " + level + " cLevel = " + servantLevel + " lan = " + language + " cLan " + b.this.dhr.azc());
            if (bool.booleanValue()) {
                voicePackageInfo.setStatus(2);
            } else {
                voicePackageInfo.setStatus(3);
                if (level == servantLevel) {
                    voicePackageInfo.setStatus(4);
                }
            }
            b.this.h(voicePackageInfo);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            super.cE(z);
            bgl.d(b.TAG, " verifyVoicePackageFile onEnd success " + z);
            if (z) {
                return;
            }
            this.dhG.setStatus(9);
            b.this.h(this.dhG);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l(VoicePackageInfo voicePackageInfo) {
        voicePackageInfo.setStatus(1);
        com.mimikko.common.network.a.a(this.dfV.k(voicePackageInfo.getNickNameId(), 2, this.dhr.getServantLevel()), new AnonymousClass7(voicePackageInfo), ((a.b) this.cWJ).agL());
    }

    /* compiled from: MyServantPresenter.java */
    /* renamed from: com.mimikko.servant.function.myservant.b$7, reason: invalid class name */
    /* loaded from: classes2.dex */
    class AnonymousClass7 extends c<com.mimikko.common.bean.c<PackageInfo>> {
        final /* synthetic */ VoicePackageInfo dhF;

        AnonymousClass7(VoicePackageInfo voicePackageInfo) {
            this.dhF = voicePackageInfo;
        }

        @Override // com.mimikko.common.network.c
        @SuppressLint({"CheckResult"})
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(final com.mimikko.common.bean.c<PackageInfo> cVar) {
            bgl.d(b.TAG, " verfiyNicknamePackageFile onSuccess data " + cVar);
            Observable<Boolean> a = g.a(this.dhF.getServantId(), cVar.getValue());
            final VoicePackageInfo voicePackageInfo = this.dhF;
            a.subscribe(new Consumer() { // from class: com.mimikko.servant.function.myservant.-$$Lambda$b$7$XHoOO-XrvHMuvhSZtrE0iLvnw-U
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.AnonymousClass7.this.a(voicePackageInfo, cVar, (Boolean) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void a(VoicePackageInfo voicePackageInfo, com.mimikko.common.bean.c cVar, Boolean bool) throws Exception {
            bgl.d(b.TAG, " verfiyNicknamePackageFile valid = " + bool);
            voicePackageInfo.setId(((PackageInfo) cVar.getValue()).getId());
            if (bool.booleanValue()) {
                voicePackageInfo.setStatus(2);
            } else {
                voicePackageInfo.setStatus(3);
                if (TextUtils.equals(voicePackageInfo.getNickNameId(), b.this.ai(b.this.dhr.azd(), b.this.dhr.azc().getTag()))) {
                    voicePackageInfo.setStatus(4);
                }
            }
            ((a.b) b.this.cWJ).c(voicePackageInfo);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            super.cE(z);
            bgl.d(b.TAG, " verfiyNicknamePackageFile onEnd success " + z);
            if (z) {
                return;
            }
            this.dhF.setStatus(9);
            ((a.b) b.this.cWJ).c(this.dhF);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String ai(String str, String str2) {
        for (RewardInfo.NickName nickName : this.dhB) {
            if (TextUtils.equals(str, nickName.name) && TextUtils.equals(nickName.language, str2)) {
                return nickName.id;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public ServantAppearanceData b(@Nullable ServantAppearance servantAppearance) {
        if (servantAppearance == null) {
            servantAppearance = g.jZ(com.mimikko.mimikkoui.servant_library.utils.b.fy(((a.b) this.cWJ).getContext()));
        }
        return new ServantAppearanceData(servantAppearance);
    }

    /* compiled from: MyServantPresenter.java */
    /* renamed from: com.mimikko.servant.function.myservant.b$9, reason: invalid class name */
    /* loaded from: classes2.dex */
    static /* synthetic */ class AnonymousClass9 {
        static final /* synthetic */ int[] dfZ = new int[FileTaskInfo.Status.values().length];

        static {
            try {
                dfZ[FileTaskInfo.Status.PREPARE_BEGIN.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                dfZ[FileTaskInfo.Status.PREPARE_COMPLETE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                dfZ[FileTaskInfo.Status.PROGRESS.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                dfZ[FileTaskInfo.Status.ERROR.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                dfZ[FileTaskInfo.Status.CANCEL.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                dfZ[FileTaskInfo.Status.COMPLETE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }
}
