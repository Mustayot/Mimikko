package com.mimikko.servant.service;

import android.annotation.SuppressLint;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Binder;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.RemoteCallbackList;
import android.os.RemoteException;
import android.os.SystemClock;
import android.support.annotation.NonNull;
import android.support.v4.content.LocalBroadcastManager;
import android.text.TextUtils;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.common.utils.eventbus.b;
import com.mimikko.mimikkoui.servant_library.enums.StreamType;
import com.mimikko.mimikkoui.servant_library.utils.d;
import com.mimikko.mimikkoui.servant_service.IInitCallBack;
import com.mimikko.mimikkoui.servant_service.IServantControllerService;
import com.mimikko.mimikkoui.servant_service.IUpdateServantEvent;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.mimikko.servant.beans.ServantAppearance;
import com.mimikko.servant.beans.ServantColor;
import com.mimikko.servant.beans.ServantOrderSrc;
import com.mimikko.servant.models.ActionCategory;
import com.mimikko.servant.models.ServantAction;
import com.mimikko.servant.models.ServantActionEntity;
import com.mimikko.servant.receivers.BatteryReceiver;
import com.mimikko.servant.receivers.NetworkReceiver;
import com.mimikko.servant.receivers.ServantFileReceiver;
import com.mimikko.servant.utils.ServantInitUtils;
import com.mimikko.servant.utils.f;
import com.mimikko.servant.utils.g;
import def.atf;
import def.beo;
import def.bep;
import def.bgl;
import def.bhr;
import def.bra;
import def.brc;
import io.reactivex.Observable;
import io.reactivex.Scheduler;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.requery.meta.n;
import io.requery.v;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Random;

/* loaded from: classes.dex */
public class ServantControllerService extends Service {
    public static final int INVALID_ID = -1;
    public static final String TAG = "ServantControllerService";
    public static final long diH = 20000;
    public f dhL;
    private boolean diN;
    bra<v> diP;
    private NetworkReceiver diQ;
    private BatteryReceiver diR;
    private HandlerThread diS;
    private Scheduler diT;
    private Handler mHandler;
    private long diI = 0;
    private int diJ = 0;
    private boolean bQt = false;
    private int diK = -1;
    private long diL = 0;
    private a diM = new a();
    private Random mRandom = new Random();
    private List<String> diO = new ArrayList(2);
    private Runnable cgu = new Runnable() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$1Ii6S7-09cxrLgZXf1yKqP0zi04
        @Override // java.lang.Runnable
        public final void run() {
            ServantControllerService.this.afE();
        }
    };
    private Runnable chr = new Runnable() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$UYRHypmjMqH6By0TP24tUr3NTJI
        @Override // java.lang.Runnable
        public final void run() {
            ServantControllerService.this.anW();
        }
    };
    private Binder cXQ = new IServantControllerService.Stub() { // from class: com.mimikko.servant.service.ServantControllerService.1
        @Override // com.mimikko.mimikkoui.servant_service.IServantControllerService
        public void registerUpdateServantEvent(IUpdateServantEvent iUpdateServantEvent, int i) throws RemoteException {
            if (iUpdateServantEvent != null) {
                bgl.d(ServantControllerService.TAG, "registerUpdateServantEvent " + iUpdateServantEvent + ", id=" + i);
                ServantControllerService.this.diU.register(iUpdateServantEvent, Integer.valueOf(i));
            }
        }

        @Override // com.mimikko.mimikkoui.servant_service.IServantControllerService
        public void unregisterUpdateServantEvent(IUpdateServantEvent iUpdateServantEvent, int i) throws RemoteException {
            if (iUpdateServantEvent != null) {
                bgl.d(ServantControllerService.TAG, "unregisterUpdateServantEvent " + iUpdateServantEvent + ", id=" + i);
                ServantControllerService.this.diU.unregister(iUpdateServantEvent);
            }
        }

        @Override // com.mimikko.mimikkoui.servant_service.IServantControllerService
        public void sendClientPausedNotification(int i) throws RemoteException {
            bgl.d(ServantControllerService.TAG, "sendClientPausedNotification mAliveId=" + ServantControllerService.this.diK + ", id=" + i);
            if (i == ServantControllerService.this.diK) {
                ServantControllerService.this.bQt = false;
                ServantControllerService.this.diK = -1;
            }
        }

        @Override // com.mimikko.mimikkoui.servant_service.IServantControllerService
        public void sendClientResumedNotification(int i) throws RemoteException {
            bgl.d(ServantControllerService.TAG, "sendClientResumedNotification mAliveId=" + i);
            ServantControllerService.this.bQt = true;
            ServantControllerService.this.diK = i;
            ServantControllerService.this.ayw();
        }

        @Override // com.mimikko.mimikkoui.servant_service.IServantControllerService
        public void initServant(IInitCallBack iInitCallBack) throws RemoteException {
            ServantInitUtils.ayS().a(ServantControllerService.this, bep.cNf, iInitCallBack);
        }

        @Override // com.mimikko.mimikkoui.servant_service.IServantControllerService
        public void playSound(ServantOrder servantOrder) throws RemoteException {
            g.a(ServantControllerService.this.getApplicationContext(), servantOrder);
        }
    };
    final RemoteCallbackList<IUpdateServantEvent> diU = new RemoteCallbackList<>();
    private ServantFileReceiver diV = new ServantFileReceiver();
    private BroadcastReceiver diW = new BroadcastReceiver() { // from class: com.mimikko.servant.service.ServantControllerService.2
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("android.intent.action.TIMEZONE_CHANGED".equals(intent.getAction())) {
                d.asE();
            }
        }
    };
    private BroadcastReceiver diX = new BroadcastReceiver() { // from class: com.mimikko.servant.service.ServantControllerService.3
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent != null) {
                bgl.d(ServantControllerService.TAG, "onReceive: action=" + intent.getAction());
                ServantControllerService.this.r(intent);
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        bgl.d(TAG, "mIdleRunnable mCurrentPriority=" + this.diJ);
        this.diJ = 0;
        this.diM.reset();
        ayw();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void anW() {
        bgl.d(TAG, "mResetRunnable mCurrentPriority=" + this.diJ);
        this.diJ = 0;
        this.diM.reset();
    }

    private int ayu() {
        try {
            return this.diU.beginBroadcast();
        } catch (IllegalStateException e) {
            bgl.e(TAG, "beginBroadcastSafely", e);
            this.diU.finishBroadcast();
            return this.diU.beginBroadcast();
        }
    }

    private void ayv() {
        try {
            this.diU.finishBroadcast();
        } catch (IllegalStateException e) {
            bgl.e(TAG, "finishBroadcastSafely: ", e);
        }
    }

    public void b(ServantOrder servantOrder, boolean z) {
        if (servantOrder != null) {
            int ayu = ayu();
            bgl.d(TAG, "setmNextOrder events.size=" + ayu + ", mAliveId=" + this.diK + ", isForce=" + z);
            if (ayu == 0) {
                e(servantOrder);
            } else {
                int[] iArr = new int[ayu];
                for (int i = 0; i < ayu; i++) {
                    iArr[i] = ((Integer) this.diU.getBroadcastCookie(i)).intValue();
                }
                bgl.d(TAG, "setmNextOrder ids=" + Arrays.toString(iArr));
                boolean z2 = false;
                for (int i2 = 0; i2 < ayu; i2++) {
                    try {
                        int intValue = ((Integer) this.diU.getBroadcastCookie(i2)).intValue();
                        if (this.diK < 0 || this.diK == ((Integer) this.diU.getBroadcastCookie(i2)).intValue()) {
                            if (z) {
                                this.diU.getBroadcastItem(i2).onForceUpdateNextOrder(servantOrder);
                            } else {
                                this.diU.getBroadcastItem(i2).onUpdateNextOrder(servantOrder);
                            }
                            this.diM.g(servantOrder);
                            this.diM.diZ = intValue;
                            z2 = true;
                        }
                    } catch (RemoteException e) {
                        bgl.e(TAG, "setmNextOrder", e);
                    }
                    if (z2) {
                        break;
                    }
                }
            }
            ayv();
        }
    }

    private void e(@NonNull ServantOrder servantOrder) {
        this.diM.diZ = -1;
        this.diM.g(servantOrder);
        g.a(this, servantOrder);
        this.diL = SystemClock.elapsedRealtime() + servantOrder.getDurMsec();
        this.mHandler.removeCallbacks(this.cgu);
        this.mHandler.removeCallbacks(this.chr);
        this.mHandler.postDelayed(this.chr, r5 + 10);
    }

    public void G(String str, int i) {
        b(str, i, true);
    }

    public void b(String str, int i, boolean z) {
        a(str, i, z, (String) null);
    }

    @SuppressLint({"CheckResult"})
    public void a(final String str, final int i, final boolean z, final String str2) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (this.diN) {
            bgl.i(TAG, " setupOrder isDebugMode, return");
            return;
        }
        bhr.ix("ServantControllerService#setupOrder#" + str);
        bgl.d(TAG, " in setupOrder start actionName = " + str + ", needPlaySound = " + z);
        Observable.just(str).subscribeOn(this.diT).map(new Function() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$njUBCMEtZIGp3EQbG_Qf3mVBrXU
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                List ak;
                ak = ServantControllerService.this.ak(str2, (String) obj);
                return ak;
            }
        }).filter(new Predicate() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$iqTdIoHCRAKVMqNsdvn1IRxxXj8
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean bw;
                bw = ServantControllerService.bw((List) obj);
                return bw;
            }
        }).map(new Function() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$ZRMcdviy-WLp-_0u_7S5BirBuLA
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ServantOrder a2;
                a2 = ServantControllerService.this.a(i, str, (List) obj);
                return a2;
            }
        }).subscribe(new Consumer() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$tkNSAZVNyGx5-cnqfrLmXEeFta4
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ServantControllerService.this.a(str, str2, z, (ServantOrder) obj);
            }
        }, new Consumer() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$oNDQlI8frzJ_rLgoComSa-3YzH8
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bgl.e(ServantControllerService.TAG, "setupOrder: ", (Throwable) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public /* synthetic */ List ak(String str, String str2) throws Exception {
        this.diO.clear();
        List<String> list = this.diO;
        if (!str2.contains("sleep") && d.asF()) {
            if (str2.contains("tap_") || str2.equals(beo.cMi)) {
                list.add(beo.cMi);
                this.diI = SystemClock.elapsedRealtime();
            } else {
                list.add(beo.cMZ);
            }
        } else {
            String fE = d.fE(this);
            if (TextUtils.isEmpty(fE)) {
                list.add(str2);
            } else {
                list.add(str2 + "_" + fE);
                list.add(str2);
            }
        }
        bgl.d(TAG, " setupOrder actionNames = " + list + ", mCurrentPriority = " + this.diJ);
        List list2 = null;
        Iterator<String> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            ActionCategory jO = com.mimikko.servant.utils.a.jO(it.next());
            if (jO != null && (jO.getPriority() > this.diJ || this.diL <= SystemClock.elapsedRealtime() || (this.diK >= 0 && this.diM.diZ != this.diK && !this.diM.dja))) {
                if (TextUtils.equals(axF().azd(), g.dkU)) {
                    list2 = ((brc) this.diP.a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.CATEGORY_ID.bY(jO.getId())).a(ServantActionEntity.SERVANT_ID.bY(g.azr())).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(axF().getServantLevel()))).a(ServantActionEntity.LANGUAGE.bY(axF().azc().getTag())).a(ServantActionEntity.NICKNAME.bY(axF().azd())).get()).ve();
                } else {
                    list2 = ((brc) this.diP.a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.CATEGORY_ID.bY(jO.getId())).a(ServantActionEntity.SERVANT_ID.bY(g.azr())).a(ServantActionEntity.LANGUAGE.bY(axF().azc().getTag())).a(ServantActionEntity.NICKNAME.bY(axF().azd())).get()).ve();
                }
                if (list2 == null || list2.isEmpty()) {
                    bgl.d(TAG, " setupOrder servantActionEntities == null || servantActionEntities.isEmpty() ");
                    list2 = ((brc) this.diP.a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.CATEGORY_ID.bY(jO.getId())).a(ServantActionEntity.SERVANT_ID.bY(g.azr())).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(axF().getServantLevel()))).a(ServantActionEntity.LANGUAGE.bY(axF().azc().getTag())).get()).ve();
                }
                if (list2 != null && !list2.isEmpty()) {
                    this.diJ = jO.getPriority();
                    bgl.d(TAG, " setupOrder  category  servantActionEntities.size=" + list2.size() + ", category " + jO.getName());
                    break;
                }
                bgl.d(TAG, "setupOrder category has none actions category=" + jO.getName());
                if (beo.hO(str2)) {
                    bgl.d(TAG, "has no weather voice");
                    com.mimikko.common.utils.eventbus.a.XT().h(atf.bIw, str);
                }
            }
        }
        if (list2 != null) {
            return list2;
        }
        bgl.w(TAG, " setupOrder: not found actions = " + list);
        return Collections.EMPTY_LIST;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean bw(List list) throws Exception {
        return (list == null || list.isEmpty()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ ServantOrder a(int i, String str, List list) throws Exception {
        return g.a((ServantAction) list.get(this.mRandom.nextInt(list.size())), this.diJ, i, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(String str, String str2, boolean z, ServantOrder servantOrder) throws Exception {
        boolean hN = hN(servantOrder.getActionName());
        boolean z2 = str.indexOf(46) > 0 && servantOrder.getPriority() == 2;
        bgl.d(TAG, " in setupOrder mIsL2dAlive=" + this.bQt + ", servantOrder = " + servantOrder.getActionName() + ", " + servantOrder.getSoundStr() + ", dur = " + servantOrder.getDurMsec() + ", streamType = " + servantOrder.getStreamType() + ", isIdle = " + hN + ", fromPackage = " + z2);
        servantOrder.setSrc(str2);
        boolean z3 = z && !axF().isMute() && servantOrder.isSoundExist() && !g.hf(this);
        if (str.contains("tap_")) {
            z3 &= !f.ayX().aza();
        }
        if (hN || !(!this.bQt || z2 || servantOrder.getStreamType() == StreamType.STREAM_ALARM.getType())) {
            servantOrder.setNeedPlaySound(z3);
            b(servantOrder, false);
        } else if (z) {
            servantOrder.setNeedPlaySound(z3);
            b(servantOrder, true);
        }
        bhr.end("ServantControllerService#setupOrder#" + str);
    }

    public void cM(long j) {
        bgl.d(TAG, "prepareToIdle msec=" + j);
        this.diL = SystemClock.elapsedRealtime() + j;
        this.mHandler.removeCallbacks(this.chr);
        this.mHandler.removeCallbacks(this.cgu);
        this.mHandler.postDelayed(this.cgu, j + 10);
    }

    public synchronized void ayw() {
        if (d.asF()) {
            long elapsedRealtime = SystemClock.elapsedRealtime();
            if (this.diI != 0 && elapsedRealtime - this.diI >= diH) {
                G(beo.cMZ, StreamType.STREAM_MUSIC.getType());
            } else {
                G(beo.cNb, StreamType.STREAM_MUSIC.getType());
            }
            if (this.diI == 0) {
                this.diI = SystemClock.elapsedRealtime();
            }
        } else {
            G("idle", StreamType.STREAM_MUSIC.getType());
            this.diI = 0L;
        }
    }

    private boolean hN(String str) {
        return TextUtils.equals(str, "idle") || TextUtils.equals(str, beo.cMZ) || TextUtils.equals(str, beo.cNb);
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        bgl.d(TAG, "onCreate...");
        this.diP = g.axp();
        this.dhL = f.ayX();
        this.diS = new HandlerThread("servant_control");
        this.diS.start();
        this.diT = AndroidSchedulers.from(this.diS.getLooper());
        this.mHandler = new Handler(this.diS.getLooper());
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
        this.diV.register(this);
        this.diQ = new NetworkReceiver(this);
        this.diQ.register(this);
        this.diR = new BatteryReceiver();
        this.diR.register(this);
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
        registerReceiver(this.diW, intentFilter);
        IntentFilter intentFilter2 = new IntentFilter();
        intentFilter2.addAction(g.dkZ);
        intentFilter2.addAction(g.dlb);
        intentFilter2.addAction(g.dlc);
        intentFilter2.addAction(g.dld);
        intentFilter2.addAction(g.dle);
        intentFilter2.addAction(g.dlf);
        intentFilter2.addAction(g.cLy);
        LocalBroadcastManager.getInstance(this).registerReceiver(this.diX, intentFilter2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean r(Intent intent) {
        final ServantOrder servantOrder;
        ServantOrderSrc servantOrderSrc;
        String action = intent.getAction();
        int i = 0;
        if (action == null || action.isEmpty()) {
            return false;
        }
        if (action.equals(g.dkZ) && (servantOrderSrc = (ServantOrderSrc) intent.getParcelableExtra(g.dla)) != null) {
            a(servantOrderSrc.getActionName(), servantOrderSrc.getStreamType(), servantOrderSrc.isNeedPlaySound(), servantOrderSrc.getSrc());
        }
        if (g.dlb.equals(action) && (servantOrder = (ServantOrder) intent.getParcelableExtra(g.dlb)) != null) {
            this.mHandler.post(new Runnable() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$EvYSNyRePAxNUyKGCzmOiAS51SY
                @Override // java.lang.Runnable
                public final void run() {
                    ServantControllerService.this.f(servantOrder);
                }
            });
        }
        if (g.dlc.equals(action)) {
            this.diN = intent.getBooleanExtra(g.dlc, false);
            return true;
        }
        if (g.cLy.equals(action)) {
            final long longExtra = intent.getLongExtra(g.dli, 0L);
            this.mHandler.post(new Runnable() { // from class: com.mimikko.servant.service.-$$Lambda$ServantControllerService$xIlZ8oPoxoO_i77hQrwuPfbb9H4
                @Override // java.lang.Runnable
                public final void run() {
                    ServantControllerService.this.cN(longExtra);
                }
            });
            return true;
        }
        if (action.equals(g.dld)) {
            int ayu = ayu();
            while (i < ayu) {
                try {
                    this.diU.getBroadcastItem(i).onResetPos();
                } catch (RemoteException e) {
                    bgl.e(TAG, "onStartCommand: ", e);
                }
                i++;
            }
            ayv();
            return true;
        }
        if (action.equals(g.dle)) {
            ServantAppearance servantAppearance = (ServantAppearance) intent.getParcelableExtra(g.dlg);
            ServantColor servantColor = (ServantColor) intent.getParcelableExtra("color");
            if (axF() == null || servantAppearance == null || servantColor == null) {
                return true;
            }
            int ayu2 = ayu();
            while (i < ayu2) {
                try {
                    this.diU.getBroadcastItem(i).onReload(servantAppearance.getId(), servantColor.getId());
                } catch (RemoteException e2) {
                    bgl.e(TAG, "onStartCommand: ", e2);
                }
                i++;
            }
            ayv();
            return true;
        }
        if (!g.dlf.equals(action)) {
            return true;
        }
        String appearanceId = axF().getAppearanceId();
        String colorId = axF().getColorId();
        int ayu3 = ayu();
        while (i < ayu3) {
            try {
                this.diU.getBroadcastItem(i).onReload(appearanceId, colorId);
            } catch (RemoteException e3) {
                bgl.e(TAG, "onStartCommand: ", e3);
            }
            i++;
        }
        ayv();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(ServantOrder servantOrder) {
        b(servantOrder, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cN(long j) {
        if (j > 0) {
            cM(j);
        } else {
            ayw();
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (intent != null && r(intent)) {
            return super.onStartCommand(intent, i, i2);
        }
        return 2;
    }

    @b(XV = atf.bIa, XW = EventThread.MAIN_THREAD)
    public void ff(boolean z) {
        bgl.d(TAG, "logout...");
        g.azm();
        g.a(this, bep.cNf, g.kj(bep.cNf));
        if (com.mimikko.mimikkoui.servant_library.utils.b.fz(this)) {
            com.mimikko.mimikkoui.servant_library.utils.b.o(this, false);
            com.mimikko.common.utils.eventbus.a.XT().h(atf.bIn, (Object) true);
        }
        com.mimikko.mimikkoui.task.b.asG().asH();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.cXQ;
    }

    @Override // android.app.Service
    public void onDestroy() {
        bgl.d(TAG, "onDestroy...");
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        super.onDestroy();
        try {
            if (this.diV != null) {
                this.diV.unregister(this);
            }
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
        }
        try {
            LocalBroadcastManager.getInstance(this).unregisterReceiver(this.diX);
            this.diQ.unregister(this);
            this.diR.unregister(this);
            unregisterReceiver(this.diW);
        } catch (Exception e2) {
            bgl.e(TAG, "onDestroy", e2);
        }
        this.diS.quitSafely();
    }

    private synchronized f axF() {
        if (this.dhL == null) {
            this.dhL = f.ayX();
        }
        return this.dhL;
    }

    /* loaded from: classes2.dex */
    static class a {
        String actionName;
        int diZ = -1;
        boolean dja;
        int priority;

        a() {
        }

        public void reset() {
            this.diZ = -1;
            this.dja = false;
            this.priority = 0;
            this.actionName = null;
        }

        public void g(@NonNull ServantOrder servantOrder) {
            this.dja = servantOrder.isNeedPlaySound();
            this.priority = servantOrder.getPriority();
            this.actionName = servantOrder.getActionName();
        }
    }

    @Override // android.app.Service
    protected void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        com.mimikko.servant.utils.d.hc(this).dump(fileDescriptor, printWriter, strArr);
    }
}
