package com.android.launcher3.model;

import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import android.util.LongSparseArray;
import android.util.MutableInt;
import com.android.launcher3.InstallShortcutReceiver;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.aa;
import com.android.launcher3.ab;
import com.android.launcher3.ad;
import com.android.launcher3.af;
import com.android.launcher3.al;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import com.android.launcher3.compat.s;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.graphics.LauncherIcons;
import com.android.launcher3.t;
import com.android.launcher3.util.r;
import com.android.launcher3.util.w;
import def.hc;
import def.hg;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;

/* compiled from: LoaderTask.java */
/* loaded from: classes.dex */
public class i implements Runnable {
    protected static final String TAG = "LoaderTask";
    protected static final boolean aex = false;
    protected final ad CG;
    protected final com.android.launcher3.b CN;
    protected final com.android.launcher3.compat.m aeA;
    protected final c aei;
    protected final h aey;
    protected final com.android.launcher3.shortcuts.a aez;
    protected boolean mStopped;
    protected final t pk;
    protected final s xn;
    protected final com.android.launcher3.compat.i xo;
    protected final com.android.launcher3.compat.b zU;

    public i(ad adVar, com.android.launcher3.b bVar, c cVar, h hVar) {
        this.CG = adVar;
        this.CN = bVar;
        this.aei = cVar;
        this.aey = hVar;
        this.xo = com.android.launcher3.compat.i.an(this.CG.getContext());
        this.xn = s.ap(this.CG.getContext());
        this.aez = com.android.launcher3.shortcuts.a.aM(this.CG.getContext());
        this.aeA = com.android.launcher3.compat.m.ao(this.CG.getContext());
        this.zU = com.android.launcher3.compat.b.am(this.CG.getContext());
        this.pk = this.CG.kw();
    }

    protected synchronized void rA() {
        com.android.launcher3.util.p r = this.aey.r(this);
        while (!this.mStopped && r.D(1000L)) {
        }
    }

    private synchronized void rB() throws CancellationException {
        if (this.mStopped) {
            throw new CancellationException("Loader stopped");
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        synchronized (this) {
            if (this.mStopped) {
                return;
            }
            try {
                LauncherModel.c a = this.CG.kx().a(this);
                try {
                    this.CG.kC();
                    rD();
                    rB();
                    this.aey.rw();
                    rA();
                    rB();
                    rF();
                    rB();
                    this.aey.ry();
                    rB();
                    rE();
                    rA();
                    rB();
                    rG();
                    rB();
                    this.aey.rx();
                    rA();
                    rB();
                    this.aei.adb.a(this.CG, null);
                    rB();
                    this.aey.rz();
                    rA();
                    rB();
                    a.commit();
                    if (a != null) {
                        a.close();
                    }
                } finally {
                }
            } catch (CancellationException unused) {
            }
        }
    }

    public synchronized void rC() {
        this.mStopped = true;
        notify();
    }

    /* JADX WARN: Can't wrap try/catch for region: R(13:(4:91|(1:94)|95|96)(9:136|137|138|139|140|141|(1:(1:149)(1:(5:151|152|112|113|82)))(1:143)|(1:145)(1:147)|146)|97|98|99|(1:101)|102|103|104|105|106|107|108|(5:110|111|112|113|82)(5:114|(2:116|(1:120))|121|(1:123)|124)) */
    /* JADX WARN: Can't wrap try/catch for region: R(27:230|(1:466)(1:234)|(1:465)(6:237|238|239|240|241|(2:453|454)(5:243|244|(2:246|(26:248|249|250|251|252|(3:255|256|(3:429|430|(2:433|(1:435)(2:436|437))(1:432))(22:258|(1:260)(1:(3:423|424|425)(4:426|427|428|219))|261|262|263|264|(1:266)|(2:413|414)|268|(7:270|271|272|273|274|275|(12:277|278|279|(2:395|396)(2:281|(2:392|393)(10:283|284|(9:286|287|288|289|290|291|292|293|(4:295|296|297|(3:299|300|302)(13:307|308|309|310|311|312|313|314|315|316|317|(1:319)|320))(2:365|366))(6:376|377|378|(1:382)|383|(1:391))|(10:329|330|(1:347)(4:334|335|336|337)|338|(2:342|(1:344)(1:345))|346|183|80|81|82)(3:322|323|327)|325|326|89|80|81|82))|394|(0)(0)|325|326|89|80|81|82))(1:412)|404|278|279|(0)(0)|394|(0)(0)|325|326|89|80|81|82))|445|262|263|264|(0)|(0)|268|(0)(0)|404|278|279|(0)(0)|394|(0)(0)|325|326|89|80|81|82)(2:449|450))(2:451|452)|218|219))|455|251|252|(3:255|256|(0)(0))|445|262|263|264|(0)|(0)|268|(0)(0)|404|278|279|(0)(0)|394|(0)(0)|325|326|89|80|81|82) */
    /* JADX WARN: Code restructure failed: missing block: B:126:0x0394, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:127:0x0395, code lost:
    
        r38 = r2;
        r39 = r4;
        r40 = r5;
        r6 = r22;
        r9 = r23;
        r4 = r24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x03a3, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:131:0x03a4, code lost:
    
        r38 = r2;
        r39 = r4;
        r6 = r22;
        r9 = r23;
        r4 = r24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:134:0x03af, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:402:0x083d, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:403:0x083e, code lost:
    
        r41 = r6;
        r43 = r15;
        r6 = r22;
        r5 = r34;
        r42 = r35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:419:0x0849, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:420:0x084a, code lost:
    
        r40 = r5;
        r41 = r6;
        r6 = r22;
        r9 = r23;
     */
    /* JADX WARN: Code restructure failed: missing block: B:421:0x0864, code lost:
    
        r5 = r34;
        r42 = r35;
        r43 = r36;
     */
    /* JADX WARN: Code restructure failed: missing block: B:447:0x0853, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:448:0x085a, code lost:
    
        r40 = r5;
        r41 = r6;
        r6 = r22;
        r9 = r23;
        r4 = r24;
     */
    /* JADX WARN: Removed duplicated region for block: B:258:0x060d A[Catch: Exception -> 0x0659, all -> 0x0a18, TRY_ENTER, TryCatch #37 {all -> 0x0a18, blocks: (B:20:0x008d, B:21:0x00cf, B:23:0x00d7, B:25:0x0103, B:27:0x0116, B:28:0x011a, B:30:0x0120, B:32:0x0135, B:38:0x0147, B:39:0x0157, B:41:0x015b, B:44:0x0161, B:475:0x0165, B:46:0x0195, B:49:0x01b8, B:52:0x01c0, B:55:0x01ca, B:58:0x01d1, B:63:0x01e4, B:66:0x0209, B:69:0x020d, B:72:0x0213, B:78:0x022a, B:89:0x08aa, B:91:0x024a, B:94:0x025b, B:95:0x025d, B:99:0x02ea, B:101:0x02f0, B:102:0x02f6, B:105:0x02fb, B:108:0x0303, B:111:0x0313, B:116:0x032e, B:118:0x033a, B:120:0x0340, B:121:0x0359, B:123:0x035d, B:124:0x0378, B:136:0x0270, B:139:0x027e, B:141:0x02ab, B:146:0x02e5, B:147:0x02e1, B:149:0x02bc, B:152:0x02c4, B:187:0x0427, B:190:0x0441, B:201:0x0491, B:470:0x0497, B:203:0x04c9, B:206:0x04db, B:208:0x04e1, B:209:0x04ea, B:211:0x04f6, B:223:0x04fb, B:213:0x0501, B:216:0x0505, B:224:0x050b, B:226:0x0511, B:229:0x0516, B:230:0x051c, B:232:0x0522, B:238:0x0534, B:241:0x0538, B:454:0x0540, B:252:0x05b5, B:256:0x05bd, B:430:0x05c1, B:433:0x05e1, B:435:0x05e7, B:437:0x05f5, B:258:0x060d, B:260:0x0615, B:263:0x066a, B:414:0x0673, B:268:0x0679, B:272:0x0681, B:275:0x0687, B:279:0x06b4, B:396:0x06b8, B:330:0x07e5, B:332:0x07fc, B:334:0x0802, B:337:0x0806, B:338:0x080a, B:340:0x080e, B:342:0x0814, B:344:0x081c, B:345:0x0824, B:346:0x082a, B:322:0x0832, B:323:0x083a, B:281:0x06cb, B:393:0x06cf, B:283:0x06d4, B:287:0x06d9, B:290:0x06e1, B:293:0x06e5, B:297:0x06f3, B:300:0x06fb, B:308:0x0726, B:311:0x072a, B:314:0x072f, B:317:0x0737, B:319:0x0749, B:320:0x074f, B:366:0x0768, B:378:0x07a3, B:380:0x07ad, B:383:0x07ba, B:385:0x07c0, B:387:0x07c6, B:389:0x07d2, B:391:0x07de, B:423:0x061d, B:425:0x0637, B:427:0x063b, B:244:0x054b, B:246:0x0551, B:248:0x0559, B:250:0x0564, B:450:0x0573, B:452:0x057c, B:467:0x04e6), top: B:19:0x008d, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:266:0x0670  */
    /* JADX WARN: Removed duplicated region for block: B:270:0x067f  */
    /* JADX WARN: Removed duplicated region for block: B:281:0x06cb A[Catch: Exception -> 0x083d, all -> 0x0a18, TRY_ENTER, TRY_LEAVE, TryCatch #37 {all -> 0x0a18, blocks: (B:20:0x008d, B:21:0x00cf, B:23:0x00d7, B:25:0x0103, B:27:0x0116, B:28:0x011a, B:30:0x0120, B:32:0x0135, B:38:0x0147, B:39:0x0157, B:41:0x015b, B:44:0x0161, B:475:0x0165, B:46:0x0195, B:49:0x01b8, B:52:0x01c0, B:55:0x01ca, B:58:0x01d1, B:63:0x01e4, B:66:0x0209, B:69:0x020d, B:72:0x0213, B:78:0x022a, B:89:0x08aa, B:91:0x024a, B:94:0x025b, B:95:0x025d, B:99:0x02ea, B:101:0x02f0, B:102:0x02f6, B:105:0x02fb, B:108:0x0303, B:111:0x0313, B:116:0x032e, B:118:0x033a, B:120:0x0340, B:121:0x0359, B:123:0x035d, B:124:0x0378, B:136:0x0270, B:139:0x027e, B:141:0x02ab, B:146:0x02e5, B:147:0x02e1, B:149:0x02bc, B:152:0x02c4, B:187:0x0427, B:190:0x0441, B:201:0x0491, B:470:0x0497, B:203:0x04c9, B:206:0x04db, B:208:0x04e1, B:209:0x04ea, B:211:0x04f6, B:223:0x04fb, B:213:0x0501, B:216:0x0505, B:224:0x050b, B:226:0x0511, B:229:0x0516, B:230:0x051c, B:232:0x0522, B:238:0x0534, B:241:0x0538, B:454:0x0540, B:252:0x05b5, B:256:0x05bd, B:430:0x05c1, B:433:0x05e1, B:435:0x05e7, B:437:0x05f5, B:258:0x060d, B:260:0x0615, B:263:0x066a, B:414:0x0673, B:268:0x0679, B:272:0x0681, B:275:0x0687, B:279:0x06b4, B:396:0x06b8, B:330:0x07e5, B:332:0x07fc, B:334:0x0802, B:337:0x0806, B:338:0x080a, B:340:0x080e, B:342:0x0814, B:344:0x081c, B:345:0x0824, B:346:0x082a, B:322:0x0832, B:323:0x083a, B:281:0x06cb, B:393:0x06cf, B:283:0x06d4, B:287:0x06d9, B:290:0x06e1, B:293:0x06e5, B:297:0x06f3, B:300:0x06fb, B:308:0x0726, B:311:0x072a, B:314:0x072f, B:317:0x0737, B:319:0x0749, B:320:0x074f, B:366:0x0768, B:378:0x07a3, B:380:0x07ad, B:383:0x07ba, B:385:0x07c0, B:387:0x07c6, B:389:0x07d2, B:391:0x07de, B:423:0x061d, B:425:0x0637, B:427:0x063b, B:244:0x054b, B:246:0x0551, B:248:0x0559, B:250:0x0564, B:450:0x0573, B:452:0x057c, B:467:0x04e6), top: B:19:0x008d, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:322:0x0832 A[Catch: Exception -> 0x083b, all -> 0x0a18, TryCatch #37 {all -> 0x0a18, blocks: (B:20:0x008d, B:21:0x00cf, B:23:0x00d7, B:25:0x0103, B:27:0x0116, B:28:0x011a, B:30:0x0120, B:32:0x0135, B:38:0x0147, B:39:0x0157, B:41:0x015b, B:44:0x0161, B:475:0x0165, B:46:0x0195, B:49:0x01b8, B:52:0x01c0, B:55:0x01ca, B:58:0x01d1, B:63:0x01e4, B:66:0x0209, B:69:0x020d, B:72:0x0213, B:78:0x022a, B:89:0x08aa, B:91:0x024a, B:94:0x025b, B:95:0x025d, B:99:0x02ea, B:101:0x02f0, B:102:0x02f6, B:105:0x02fb, B:108:0x0303, B:111:0x0313, B:116:0x032e, B:118:0x033a, B:120:0x0340, B:121:0x0359, B:123:0x035d, B:124:0x0378, B:136:0x0270, B:139:0x027e, B:141:0x02ab, B:146:0x02e5, B:147:0x02e1, B:149:0x02bc, B:152:0x02c4, B:187:0x0427, B:190:0x0441, B:201:0x0491, B:470:0x0497, B:203:0x04c9, B:206:0x04db, B:208:0x04e1, B:209:0x04ea, B:211:0x04f6, B:223:0x04fb, B:213:0x0501, B:216:0x0505, B:224:0x050b, B:226:0x0511, B:229:0x0516, B:230:0x051c, B:232:0x0522, B:238:0x0534, B:241:0x0538, B:454:0x0540, B:252:0x05b5, B:256:0x05bd, B:430:0x05c1, B:433:0x05e1, B:435:0x05e7, B:437:0x05f5, B:258:0x060d, B:260:0x0615, B:263:0x066a, B:414:0x0673, B:268:0x0679, B:272:0x0681, B:275:0x0687, B:279:0x06b4, B:396:0x06b8, B:330:0x07e5, B:332:0x07fc, B:334:0x0802, B:337:0x0806, B:338:0x080a, B:340:0x080e, B:342:0x0814, B:344:0x081c, B:345:0x0824, B:346:0x082a, B:322:0x0832, B:323:0x083a, B:281:0x06cb, B:393:0x06cf, B:283:0x06d4, B:287:0x06d9, B:290:0x06e1, B:293:0x06e5, B:297:0x06f3, B:300:0x06fb, B:308:0x0726, B:311:0x072a, B:314:0x072f, B:317:0x0737, B:319:0x0749, B:320:0x074f, B:366:0x0768, B:378:0x07a3, B:380:0x07ad, B:383:0x07ba, B:385:0x07c0, B:387:0x07c6, B:389:0x07d2, B:391:0x07de, B:423:0x061d, B:425:0x0637, B:427:0x063b, B:244:0x054b, B:246:0x0551, B:248:0x0559, B:250:0x0564, B:450:0x0573, B:452:0x057c, B:467:0x04e6), top: B:19:0x008d, outer: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:329:0x07e5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:395:0x06b8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:412:0x06ad  */
    /* JADX WARN: Removed duplicated region for block: B:413:0x0673 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:429:0x05c1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void rD() {
        boolean z;
        c cVar;
        boolean z2;
        LongSparseArray longSparseArray;
        int i;
        int i2;
        com.android.launcher3.folder.c cVar2;
        LongSparseArray longSparseArray2;
        int i3;
        HashMap hashMap;
        HashMap<String, Integer> hashMap2;
        Context context;
        int i4;
        r rVar;
        int i5;
        int i6;
        Exception exc;
        LongSparseArray longSparseArray3;
        HashMap<com.android.launcher3.util.b, AppWidgetProviderInfo> hashMap3;
        com.android.launcher3.folder.c cVar3;
        Intent rp;
        Exception e;
        boolean z3;
        Exception e2;
        boolean z4;
        bb f;
        com.android.launcher3.shortcuts.f c;
        final bb bbVar;
        com.android.launcher3.folder.c cVar4;
        LongSparseArray longSparseArray4;
        int i7;
        HashMap hashMap4;
        boolean z5;
        int i8;
        String string;
        ComponentName unflattenFromString;
        boolean z6;
        boolean z7;
        AppWidgetProviderInfo appWidgetProviderInfo;
        boolean a;
        af afVar;
        Integer num;
        int i9;
        int i10;
        af afVar2;
        LongSparseArray<UserHandle> longSparseArray5;
        boolean z8;
        Context context2 = this.CG.getContext();
        ContentResolver contentResolver = context2.getContentResolver();
        com.android.launcher3.util.t tVar = new com.android.launcher3.util.t(context2);
        boolean isSafeMode = tVar.isSafeMode();
        boolean mx = bf.mx();
        r rVar2 = new r();
        try {
            hg.aH(context2);
            z = false;
        } catch (Exception unused) {
            z = true;
        }
        if (!z && f.aci && !f.aC(context2)) {
            z = true;
        }
        if (z) {
            Log.d(TAG, "loadWorkspace: resetting launcher database");
            al.e.a(contentResolver, al.e.ET);
        }
        Log.d(TAG, "loadWorkspace: loading default favorites");
        al.e.a(contentResolver, al.e.EU);
        c cVar5 = this.aei;
        synchronized (cVar5) {
            try {
                try {
                    this.aei.clear();
                    HashMap<String, Integer> oP = this.aeA.oP();
                    this.aei.acX.addAll(LauncherModel.Y(context2));
                    HashMap hashMap5 = new HashMap();
                    HashMap<String, Integer> hashMap6 = oP;
                    cVar = cVar5;
                    final g gVar = new g(contentResolver.query(al.d.CONTENT_URI, null, null, null, null), this.CG);
                    try {
                        int columnIndexOrThrow = gVar.getColumnIndexOrThrow(al.d.EH);
                        int columnIndexOrThrow2 = gVar.getColumnIndexOrThrow(al.d.EI);
                        int columnIndexOrThrow3 = gVar.getColumnIndexOrThrow(al.d.Ey);
                        int columnIndexOrThrow4 = gVar.getColumnIndexOrThrow(al.d.Ez);
                        int columnIndexOrThrow5 = gVar.getColumnIndexOrThrow(al.d.EJ);
                        int columnIndexOrThrow6 = gVar.getColumnIndexOrThrow(al.d.EK);
                        LongSparseArray<UserHandle> longSparseArray6 = gVar.adN;
                        Context context3 = context2;
                        LongSparseArray longSparseArray7 = new LongSparseArray();
                        int i11 = columnIndexOrThrow5;
                        LongSparseArray longSparseArray8 = new LongSparseArray();
                        r rVar3 = rVar2;
                        Iterator<UserHandle> it = this.xn.getUserProfiles().iterator();
                        while (true) {
                            z2 = mx;
                            if (!it.hasNext()) {
                                break;
                            }
                            UserHandle next = it.next();
                            Iterator<UserHandle> it2 = it;
                            int i12 = columnIndexOrThrow3;
                            int i13 = columnIndexOrThrow4;
                            long serialNumberForUser = this.xn.getSerialNumberForUser(next);
                            longSparseArray6.put(serialNumberForUser, next);
                            longSparseArray7.put(serialNumberForUser, Boolean.valueOf(this.xn.isQuietModeEnabled(next)));
                            boolean isUserUnlocked = this.xn.isUserUnlocked(next);
                            if (isUserUnlocked) {
                                longSparseArray5 = longSparseArray6;
                                z8 = isUserUnlocked;
                                List<com.android.launcher3.shortcuts.e> h = this.aez.h(null, next);
                                if (this.aez.sn()) {
                                    for (com.android.launcher3.shortcuts.e eVar : h) {
                                        hashMap5.put(com.android.launcher3.shortcuts.f.a(eVar), eVar);
                                    }
                                } else {
                                    z8 = false;
                                }
                            } else {
                                longSparseArray5 = longSparseArray6;
                                z8 = isUserUnlocked;
                            }
                            longSparseArray8.put(serialNumberForUser, Boolean.valueOf(z8));
                            mx = z2;
                            it = it2;
                            columnIndexOrThrow3 = i12;
                            columnIndexOrThrow4 = i13;
                            longSparseArray6 = longSparseArray5;
                        }
                        int i14 = columnIndexOrThrow3;
                        int i15 = columnIndexOrThrow4;
                        com.android.launcher3.folder.c cVar6 = new com.android.launcher3.folder.c(this.CG.kA());
                        HashMap<com.android.launcher3.util.b, AppWidgetProviderInfo> hashMap7 = null;
                        while (!this.mStopped && gVar.moveToNext()) {
                            try {
                            } catch (Exception e3) {
                                e = e3;
                                longSparseArray = longSparseArray7;
                                i = columnIndexOrThrow;
                                i2 = columnIndexOrThrow2;
                                cVar2 = cVar6;
                                longSparseArray2 = longSparseArray8;
                                i3 = columnIndexOrThrow6;
                            }
                            if (gVar.yl == null) {
                                try {
                                    gVar.aM("User has been deleted");
                                    longSparseArray = longSparseArray7;
                                    i = columnIndexOrThrow;
                                    i2 = columnIndexOrThrow2;
                                    longSparseArray3 = longSparseArray8;
                                    i3 = columnIndexOrThrow6;
                                    hashMap3 = hashMap7;
                                    hashMap2 = hashMap6;
                                    i4 = i11;
                                    rVar = rVar3;
                                    i5 = i14;
                                    i6 = i15;
                                    HashMap hashMap8 = hashMap5;
                                    cVar3 = cVar6;
                                    hashMap = hashMap8;
                                } catch (Exception e4) {
                                    e = e4;
                                    longSparseArray = longSparseArray7;
                                    i = columnIndexOrThrow;
                                    i2 = columnIndexOrThrow2;
                                    cVar2 = cVar6;
                                    longSparseArray2 = longSparseArray8;
                                    i3 = columnIndexOrThrow6;
                                    hashMap = hashMap5;
                                    hashMap2 = hashMap6;
                                    context = context3;
                                    i4 = i11;
                                    rVar = rVar3;
                                    i5 = i14;
                                    i6 = i15;
                                    exc = e;
                                    Log.e(TAG, "Desktop items loading interrupted", exc);
                                    rVar3 = rVar;
                                    hashMap5 = hashMap;
                                    context3 = context;
                                    hashMap6 = hashMap2;
                                    i11 = i4;
                                    columnIndexOrThrow = i;
                                    columnIndexOrThrow2 = i2;
                                    longSparseArray7 = longSparseArray;
                                    i14 = i5;
                                    i15 = i6;
                                    columnIndexOrThrow6 = i3;
                                    longSparseArray8 = longSparseArray2;
                                    cVar6 = cVar2;
                                }
                            } else {
                                switch (gVar.ze) {
                                    case 0:
                                    case 1:
                                    case 6:
                                        i = columnIndexOrThrow;
                                        i2 = columnIndexOrThrow2;
                                        com.android.launcher3.folder.c cVar7 = cVar6;
                                        LongSparseArray longSparseArray9 = longSparseArray8;
                                        int i16 = columnIndexOrThrow6;
                                        hashMap3 = hashMap7;
                                        HashMap hashMap9 = hashMap5;
                                        hashMap2 = hashMap6;
                                        int i17 = i14;
                                        int i18 = i15;
                                        try {
                                            rp = gVar.rp();
                                        } catch (Exception e5) {
                                            e = e5;
                                            longSparseArray = longSparseArray7;
                                            i5 = i17;
                                            break;
                                        }
                                        if (rp == null) {
                                            gVar.aM("Invalid or null intent");
                                        } else {
                                            int i19 = ((Boolean) longSparseArray7.get(gVar.aee)).booleanValue() ? 8 : 0;
                                            ComponentName component = rp.getComponent();
                                            String str = component == null ? rp.getPackage() : component.getPackageName();
                                            if (!Process.myUserHandle().equals(gVar.yl)) {
                                                if (gVar.ze == 1) {
                                                    gVar.aM("Legacy shortcuts are only allowed for default user");
                                                } else if (gVar.aef != 0) {
                                                    gVar.aM("Restore from managed profile not supported");
                                                }
                                            }
                                            if (TextUtils.isEmpty(str) && gVar.ze != 1) {
                                                gVar.aM("Only legacy shortcuts can have null package");
                                            } else {
                                                boolean z9 = TextUtils.isEmpty(str) || this.xo.g(str, gVar.yl);
                                                if (component == null || !z9) {
                                                    longSparseArray = longSparseArray7;
                                                } else {
                                                    try {
                                                        longSparseArray = longSparseArray7;
                                                    } catch (Exception e6) {
                                                        e = e6;
                                                        longSparseArray = longSparseArray7;
                                                    }
                                                    try {
                                                    } catch (Exception e7) {
                                                        e = e7;
                                                        i5 = i17;
                                                        exc = e;
                                                        i6 = i18;
                                                        i3 = i16;
                                                        context = context3;
                                                        i4 = i11;
                                                        rVar = rVar3;
                                                        hashMap7 = hashMap3;
                                                        hashMap = hashMap9;
                                                        longSparseArray2 = longSparseArray9;
                                                        cVar2 = cVar7;
                                                        Log.e(TAG, "Desktop items loading interrupted", exc);
                                                        rVar3 = rVar;
                                                        hashMap5 = hashMap;
                                                        context3 = context;
                                                        hashMap6 = hashMap2;
                                                        i11 = i4;
                                                        columnIndexOrThrow = i;
                                                        columnIndexOrThrow2 = i2;
                                                        longSparseArray7 = longSparseArray;
                                                        i14 = i5;
                                                        i15 = i6;
                                                        columnIndexOrThrow6 = i3;
                                                        longSparseArray8 = longSparseArray2;
                                                        cVar6 = cVar2;
                                                    }
                                                    if (this.xo.d(component, gVar.yl)) {
                                                        try {
                                                            gVar.rt();
                                                        } catch (Exception e8) {
                                                            exc = e8;
                                                            i5 = i17;
                                                            i6 = i18;
                                                            i3 = i16;
                                                            context = context3;
                                                            i4 = i11;
                                                            rVar = rVar3;
                                                            hashMap7 = hashMap3;
                                                            hashMap = hashMap9;
                                                            longSparseArray2 = longSparseArray9;
                                                            cVar2 = cVar7;
                                                            Log.e(TAG, "Desktop items loading interrupted", exc);
                                                            rVar3 = rVar;
                                                            hashMap5 = hashMap;
                                                            context3 = context;
                                                            hashMap6 = hashMap2;
                                                            i11 = i4;
                                                            columnIndexOrThrow = i;
                                                            columnIndexOrThrow2 = i2;
                                                            longSparseArray7 = longSparseArray;
                                                            i14 = i5;
                                                            i15 = i6;
                                                            columnIndexOrThrow6 = i3;
                                                            longSparseArray8 = longSparseArray2;
                                                            cVar6 = cVar2;
                                                        }
                                                    } else {
                                                        if (gVar.ac(2)) {
                                                            rp = tVar.l(str, gVar.yl);
                                                            if (rp != null) {
                                                                gVar.aef = 0;
                                                                i5 = i17;
                                                                gVar.rr().y(al.b.INTENT, rp.toUri(0)).commit();
                                                                rp.getComponent();
                                                                if (!TextUtils.isEmpty(str) && !z9) {
                                                                    try {
                                                                    } catch (Exception e9) {
                                                                        e2 = e9;
                                                                        rVar = rVar3;
                                                                        exc = e2;
                                                                        i6 = i18;
                                                                        i3 = i16;
                                                                        context = context3;
                                                                        i4 = i11;
                                                                        hashMap7 = hashMap3;
                                                                        hashMap = hashMap9;
                                                                        longSparseArray2 = longSparseArray9;
                                                                        cVar2 = cVar7;
                                                                        Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                        rVar3 = rVar;
                                                                        hashMap5 = hashMap;
                                                                        context3 = context;
                                                                        hashMap6 = hashMap2;
                                                                        i11 = i4;
                                                                        columnIndexOrThrow = i;
                                                                        columnIndexOrThrow2 = i2;
                                                                        longSparseArray7 = longSparseArray;
                                                                        i14 = i5;
                                                                        i15 = i6;
                                                                        columnIndexOrThrow6 = i3;
                                                                        longSparseArray8 = longSparseArray2;
                                                                        cVar6 = cVar2;
                                                                    }
                                                                    if (gVar.aef == 0) {
                                                                        try {
                                                                            hc.d(TAG, "package not yet restored: " + str);
                                                                            if (!gVar.ac(8)) {
                                                                                if (hashMap2.containsKey(str)) {
                                                                                    gVar.aef = 8 | gVar.aef;
                                                                                    gVar.rr().commit();
                                                                                } else {
                                                                                    gVar.aM("Unrestored app removed: " + str);
                                                                                }
                                                                            }
                                                                        } catch (Exception e10) {
                                                                            e = e10;
                                                                            exc = e;
                                                                            i6 = i18;
                                                                            i3 = i16;
                                                                            context = context3;
                                                                            i4 = i11;
                                                                            rVar = rVar3;
                                                                            hashMap7 = hashMap3;
                                                                            hashMap = hashMap9;
                                                                            longSparseArray2 = longSparseArray9;
                                                                            cVar2 = cVar7;
                                                                            Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                            rVar3 = rVar;
                                                                            hashMap5 = hashMap;
                                                                            context3 = context;
                                                                            hashMap6 = hashMap2;
                                                                            i11 = i4;
                                                                            columnIndexOrThrow = i;
                                                                            columnIndexOrThrow2 = i2;
                                                                            longSparseArray7 = longSparseArray;
                                                                            i14 = i5;
                                                                            i15 = i6;
                                                                            columnIndexOrThrow6 = i3;
                                                                            longSparseArray8 = longSparseArray2;
                                                                            cVar6 = cVar2;
                                                                        }
                                                                    } else {
                                                                        if (tVar.j(str, gVar.yl)) {
                                                                            i19 |= 2;
                                                                            rVar = rVar3;
                                                                        } else if (z2) {
                                                                            rVar = rVar3;
                                                                            gVar.aM("Invalid package removed: " + str);
                                                                            i6 = i18;
                                                                            i3 = i16;
                                                                            i4 = i11;
                                                                            hashMap = hashMap9;
                                                                            longSparseArray3 = longSparseArray9;
                                                                            cVar3 = cVar7;
                                                                            break;
                                                                        } else {
                                                                            Log.d(TAG, "Missing pkg, will check later: " + str);
                                                                            rVar = rVar3;
                                                                            rVar.addToList(gVar.yl, str);
                                                                        }
                                                                        z3 = true;
                                                                        if ((gVar.aef & 16) != 0) {
                                                                            z9 = false;
                                                                        }
                                                                        if (z9) {
                                                                            try {
                                                                                gVar.rt();
                                                                            } catch (Exception e11) {
                                                                                e2 = e11;
                                                                                exc = e2;
                                                                                i6 = i18;
                                                                                i3 = i16;
                                                                                context = context3;
                                                                                i4 = i11;
                                                                                hashMap7 = hashMap3;
                                                                                hashMap = hashMap9;
                                                                                longSparseArray2 = longSparseArray9;
                                                                                cVar2 = cVar7;
                                                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                rVar3 = rVar;
                                                                                hashMap5 = hashMap;
                                                                                context3 = context;
                                                                                hashMap6 = hashMap2;
                                                                                i11 = i4;
                                                                                columnIndexOrThrow = i;
                                                                                columnIndexOrThrow2 = i2;
                                                                                longSparseArray7 = longSparseArray;
                                                                                i14 = i5;
                                                                                i15 = i6;
                                                                                columnIndexOrThrow6 = i3;
                                                                                longSparseArray8 = longSparseArray2;
                                                                                cVar6 = cVar2;
                                                                            }
                                                                        }
                                                                        if (gVar.rv()) {
                                                                            i4 = i11;
                                                                            cVar3 = cVar7;
                                                                        } else {
                                                                            i4 = i11;
                                                                            try {
                                                                                cVar3 = cVar7;
                                                                            } catch (Exception e12) {
                                                                                exc = e12;
                                                                                i6 = i18;
                                                                                i3 = i16;
                                                                                context = context3;
                                                                                hashMap7 = hashMap3;
                                                                                hashMap = hashMap9;
                                                                                longSparseArray2 = longSparseArray9;
                                                                                cVar2 = cVar7;
                                                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                rVar3 = rVar;
                                                                                hashMap5 = hashMap;
                                                                                context3 = context;
                                                                                hashMap6 = hashMap2;
                                                                                i11 = i4;
                                                                                columnIndexOrThrow = i;
                                                                                columnIndexOrThrow2 = i2;
                                                                                longSparseArray7 = longSparseArray;
                                                                                i14 = i5;
                                                                                i15 = i6;
                                                                                columnIndexOrThrow6 = i3;
                                                                                longSparseArray8 = longSparseArray2;
                                                                                cVar6 = cVar2;
                                                                            }
                                                                            try {
                                                                            } catch (Exception e13) {
                                                                                exc = e13;
                                                                                i6 = i18;
                                                                                i3 = i16;
                                                                                cVar2 = cVar3;
                                                                                context = context3;
                                                                                hashMap7 = hashMap3;
                                                                                hashMap = hashMap9;
                                                                                longSparseArray2 = longSparseArray9;
                                                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                rVar3 = rVar;
                                                                                hashMap5 = hashMap;
                                                                                context3 = context;
                                                                                hashMap6 = hashMap2;
                                                                                i11 = i4;
                                                                                columnIndexOrThrow = i;
                                                                                columnIndexOrThrow2 = i2;
                                                                                longSparseArray7 = longSparseArray;
                                                                                i14 = i5;
                                                                                i15 = i6;
                                                                                columnIndexOrThrow6 = i3;
                                                                                longSparseArray8 = longSparseArray2;
                                                                                cVar6 = cVar2;
                                                                            }
                                                                            if (!cVar3.bi(gVar.getInt(i4))) {
                                                                                i6 = i18;
                                                                                z4 = true;
                                                                                if (gVar.aef == 0) {
                                                                                    try {
                                                                                        f = gVar.f(rp);
                                                                                    } catch (Exception e14) {
                                                                                        exc = e14;
                                                                                        i3 = i16;
                                                                                        cVar2 = cVar3;
                                                                                        context = context3;
                                                                                        hashMap7 = hashMap3;
                                                                                        hashMap = hashMap9;
                                                                                        longSparseArray2 = longSparseArray9;
                                                                                        Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                        rVar3 = rVar;
                                                                                        hashMap5 = hashMap;
                                                                                        context3 = context;
                                                                                        hashMap6 = hashMap2;
                                                                                        i11 = i4;
                                                                                        columnIndexOrThrow = i;
                                                                                        columnIndexOrThrow2 = i2;
                                                                                        longSparseArray7 = longSparseArray;
                                                                                        i14 = i5;
                                                                                        i15 = i6;
                                                                                        columnIndexOrThrow6 = i3;
                                                                                        longSparseArray8 = longSparseArray2;
                                                                                        cVar6 = cVar2;
                                                                                    }
                                                                                } else if (gVar.ze == 0) {
                                                                                    f = gVar.a(rp, z3, z4);
                                                                                } else {
                                                                                    if (gVar.ze == 6) {
                                                                                        try {
                                                                                            c = com.android.launcher3.shortcuts.f.c(rp, gVar.yl);
                                                                                            i3 = i16;
                                                                                        } catch (Exception e15) {
                                                                                            e = e15;
                                                                                            i3 = i16;
                                                                                        }
                                                                                        try {
                                                                                            longSparseArray3 = longSparseArray9;
                                                                                            try {
                                                                                                if (((Boolean) longSparseArray3.get(gVar.aee)).booleanValue()) {
                                                                                                    hashMap = hashMap9;
                                                                                                    try {
                                                                                                        com.android.launcher3.shortcuts.e eVar2 = (com.android.launcher3.shortcuts.e) hashMap.get(c);
                                                                                                        if (eVar2 == null) {
                                                                                                            try {
                                                                                                                gVar.aM("Pinned shortcut not found");
                                                                                                                break;
                                                                                                            } catch (Exception e16) {
                                                                                                                exc = e16;
                                                                                                                longSparseArray2 = longSparseArray3;
                                                                                                                cVar2 = cVar3;
                                                                                                                context = context3;
                                                                                                                hashMap7 = hashMap3;
                                                                                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                                                rVar3 = rVar;
                                                                                                                hashMap5 = hashMap;
                                                                                                                context3 = context;
                                                                                                                hashMap6 = hashMap2;
                                                                                                                i11 = i4;
                                                                                                                columnIndexOrThrow = i;
                                                                                                                columnIndexOrThrow2 = i2;
                                                                                                                longSparseArray7 = longSparseArray;
                                                                                                                i14 = i5;
                                                                                                                i15 = i6;
                                                                                                                columnIndexOrThrow6 = i3;
                                                                                                                longSparseArray8 = longSparseArray2;
                                                                                                                cVar6 = cVar2;
                                                                                                            }
                                                                                                        } else {
                                                                                                            context = context3;
                                                                                                            try {
                                                                                                                bbVar = new bb(eVar2, context);
                                                                                                                longSparseArray2 = longSparseArray3;
                                                                                                            } catch (Exception e17) {
                                                                                                                e = e17;
                                                                                                                longSparseArray2 = longSparseArray3;
                                                                                                            }
                                                                                                            try {
                                                                                                                cVar2 = cVar3;
                                                                                                                try {
                                                                                                                    bbVar.zi = LauncherIcons.createShortcutIcon(eVar2, context, true, new w<Bitmap>() { // from class: com.android.launcher3.model.i.1
                                                                                                                        /* JADX WARN: Can't rename method to resolve collision */
                                                                                                                        @Override // com.android.launcher3.util.w
                                                                                                                        public Bitmap get() {
                                                                                                                            return gVar.j(bbVar);
                                                                                                                        }
                                                                                                                    });
                                                                                                                    if (tVar.k(eVar2.getPackage(), bbVar.yl)) {
                                                                                                                        bbVar.pt |= 4;
                                                                                                                    }
                                                                                                                    rp = bbVar.intent;
                                                                                                                    f = bbVar;
                                                                                                                } catch (Exception e18) {
                                                                                                                    e = e18;
                                                                                                                    exc = e;
                                                                                                                    hashMap7 = hashMap3;
                                                                                                                    Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                                                    rVar3 = rVar;
                                                                                                                    hashMap5 = hashMap;
                                                                                                                    context3 = context;
                                                                                                                    hashMap6 = hashMap2;
                                                                                                                    i11 = i4;
                                                                                                                    columnIndexOrThrow = i;
                                                                                                                    columnIndexOrThrow2 = i2;
                                                                                                                    longSparseArray7 = longSparseArray;
                                                                                                                    i14 = i5;
                                                                                                                    i15 = i6;
                                                                                                                    columnIndexOrThrow6 = i3;
                                                                                                                    longSparseArray8 = longSparseArray2;
                                                                                                                    cVar6 = cVar2;
                                                                                                                }
                                                                                                            } catch (Exception e19) {
                                                                                                                e = e19;
                                                                                                                cVar2 = cVar3;
                                                                                                                exc = e;
                                                                                                                hashMap7 = hashMap3;
                                                                                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                                                rVar3 = rVar;
                                                                                                                hashMap5 = hashMap;
                                                                                                                context3 = context;
                                                                                                                hashMap6 = hashMap2;
                                                                                                                i11 = i4;
                                                                                                                columnIndexOrThrow = i;
                                                                                                                columnIndexOrThrow2 = i2;
                                                                                                                longSparseArray7 = longSparseArray;
                                                                                                                i14 = i5;
                                                                                                                i15 = i6;
                                                                                                                columnIndexOrThrow6 = i3;
                                                                                                                longSparseArray8 = longSparseArray2;
                                                                                                                cVar6 = cVar2;
                                                                                                            }
                                                                                                        }
                                                                                                    } catch (Exception e20) {
                                                                                                        e = e20;
                                                                                                        longSparseArray2 = longSparseArray3;
                                                                                                        cVar2 = cVar3;
                                                                                                        context = context3;
                                                                                                    }
                                                                                                } else {
                                                                                                    longSparseArray2 = longSparseArray3;
                                                                                                    cVar2 = cVar3;
                                                                                                    context = context3;
                                                                                                    hashMap = hashMap9;
                                                                                                    f = gVar.rq();
                                                                                                    f.pt |= 32;
                                                                                                }
                                                                                            } catch (Exception e21) {
                                                                                                e = e21;
                                                                                                longSparseArray2 = longSparseArray3;
                                                                                                cVar2 = cVar3;
                                                                                                context = context3;
                                                                                                hashMap = hashMap9;
                                                                                            }
                                                                                        } catch (Exception e22) {
                                                                                            e = e22;
                                                                                            cVar2 = cVar3;
                                                                                            context = context3;
                                                                                            hashMap = hashMap9;
                                                                                            longSparseArray2 = longSparseArray9;
                                                                                            exc = e;
                                                                                            hashMap7 = hashMap3;
                                                                                            Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                            rVar3 = rVar;
                                                                                            hashMap5 = hashMap;
                                                                                            context3 = context;
                                                                                            hashMap6 = hashMap2;
                                                                                            i11 = i4;
                                                                                            columnIndexOrThrow = i;
                                                                                            columnIndexOrThrow2 = i2;
                                                                                            longSparseArray7 = longSparseArray;
                                                                                            i14 = i5;
                                                                                            i15 = i6;
                                                                                            columnIndexOrThrow6 = i3;
                                                                                            longSparseArray8 = longSparseArray2;
                                                                                            cVar6 = cVar2;
                                                                                        }
                                                                                    } else {
                                                                                        i3 = i16;
                                                                                        cVar2 = cVar3;
                                                                                        context = context3;
                                                                                        hashMap = hashMap9;
                                                                                        longSparseArray2 = longSparseArray9;
                                                                                        f = gVar.rq();
                                                                                        if (!TextUtils.isEmpty(str) && tVar.k(str, gVar.yl)) {
                                                                                            i19 |= 4;
                                                                                        }
                                                                                        if (rp.getAction() != null && rp.getCategories() != null && rp.getAction().equals("android.intent.action.MAIN") && rp.getCategories().contains("android.intent.category.LAUNCHER")) {
                                                                                            rp.addFlags(270532608);
                                                                                        }
                                                                                    }
                                                                                    if (f != null) {
                                                                                        try {
                                                                                            gVar.l(f);
                                                                                            f.intent = rp;
                                                                                            f.zh = gVar.getInt(i4);
                                                                                            f.spanX = 1;
                                                                                            f.spanY = 1;
                                                                                            f.pt = i19 | f.pt;
                                                                                            if (isSafeMode && !bf.f(context, rp)) {
                                                                                                try {
                                                                                                    f.pt |= 1;
                                                                                                } catch (Exception e23) {
                                                                                                    e = e23;
                                                                                                }
                                                                                            }
                                                                                            if (gVar.aef != 0 && !TextUtils.isEmpty(str)) {
                                                                                                Integer num2 = hashMap2.get(str);
                                                                                                if (num2 != null) {
                                                                                                    f.aw(num2.intValue());
                                                                                                } else {
                                                                                                    f.status &= -5;
                                                                                                }
                                                                                            }
                                                                                            gVar.a(f, this.aei);
                                                                                            hashMap7 = hashMap3;
                                                                                        } catch (Exception e24) {
                                                                                            e = e24;
                                                                                            exc = e;
                                                                                            hashMap7 = hashMap3;
                                                                                            Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                            rVar3 = rVar;
                                                                                            hashMap5 = hashMap;
                                                                                            context3 = context;
                                                                                            hashMap6 = hashMap2;
                                                                                            i11 = i4;
                                                                                            columnIndexOrThrow = i;
                                                                                            columnIndexOrThrow2 = i2;
                                                                                            longSparseArray7 = longSparseArray;
                                                                                            i14 = i5;
                                                                                            i15 = i6;
                                                                                            columnIndexOrThrow6 = i3;
                                                                                            longSparseArray8 = longSparseArray2;
                                                                                            cVar6 = cVar2;
                                                                                        }
                                                                                        rVar3 = rVar;
                                                                                        hashMap5 = hashMap;
                                                                                        context3 = context;
                                                                                        hashMap6 = hashMap2;
                                                                                        i11 = i4;
                                                                                        columnIndexOrThrow = i;
                                                                                        columnIndexOrThrow2 = i2;
                                                                                        longSparseArray7 = longSparseArray;
                                                                                        i14 = i5;
                                                                                        i15 = i6;
                                                                                        columnIndexOrThrow6 = i3;
                                                                                        longSparseArray8 = longSparseArray2;
                                                                                        cVar6 = cVar2;
                                                                                    } else {
                                                                                        throw new RuntimeException("Unexpected null ShortcutInfo");
                                                                                        break;
                                                                                    }
                                                                                    e = e23;
                                                                                    exc = e;
                                                                                    hashMap7 = hashMap3;
                                                                                    Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                    rVar3 = rVar;
                                                                                    hashMap5 = hashMap;
                                                                                    context3 = context;
                                                                                    hashMap6 = hashMap2;
                                                                                    i11 = i4;
                                                                                    columnIndexOrThrow = i;
                                                                                    columnIndexOrThrow2 = i2;
                                                                                    longSparseArray7 = longSparseArray;
                                                                                    i14 = i5;
                                                                                    i15 = i6;
                                                                                    columnIndexOrThrow6 = i3;
                                                                                    longSparseArray8 = longSparseArray2;
                                                                                    cVar6 = cVar2;
                                                                                }
                                                                                i3 = i16;
                                                                                cVar2 = cVar3;
                                                                                context = context3;
                                                                                hashMap = hashMap9;
                                                                                longSparseArray2 = longSparseArray9;
                                                                                if (f != null) {
                                                                                }
                                                                                e = e23;
                                                                                exc = e;
                                                                                hashMap7 = hashMap3;
                                                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                                rVar3 = rVar;
                                                                                hashMap5 = hashMap;
                                                                                context3 = context;
                                                                                hashMap6 = hashMap2;
                                                                                i11 = i4;
                                                                                columnIndexOrThrow = i;
                                                                                columnIndexOrThrow2 = i2;
                                                                                longSparseArray7 = longSparseArray;
                                                                                i14 = i5;
                                                                                i15 = i6;
                                                                                columnIndexOrThrow6 = i3;
                                                                                longSparseArray8 = longSparseArray2;
                                                                                cVar6 = cVar2;
                                                                            }
                                                                        }
                                                                        i6 = i18;
                                                                        z4 = false;
                                                                        if (gVar.aef == 0) {
                                                                        }
                                                                        i3 = i16;
                                                                        cVar2 = cVar3;
                                                                        context = context3;
                                                                        hashMap = hashMap9;
                                                                        longSparseArray2 = longSparseArray9;
                                                                        if (f != null) {
                                                                        }
                                                                        e = e23;
                                                                        exc = e;
                                                                        hashMap7 = hashMap3;
                                                                        Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                        rVar3 = rVar;
                                                                        hashMap5 = hashMap;
                                                                        context3 = context;
                                                                        hashMap6 = hashMap2;
                                                                        i11 = i4;
                                                                        columnIndexOrThrow = i;
                                                                        columnIndexOrThrow2 = i2;
                                                                        longSparseArray7 = longSparseArray;
                                                                        i14 = i5;
                                                                        i15 = i6;
                                                                        columnIndexOrThrow6 = i3;
                                                                        longSparseArray8 = longSparseArray2;
                                                                        cVar6 = cVar2;
                                                                    }
                                                                }
                                                                rVar = rVar3;
                                                                z3 = false;
                                                                if ((gVar.aef & 16) != 0) {
                                                                }
                                                                if (z9) {
                                                                }
                                                                if (gVar.rv()) {
                                                                }
                                                                i6 = i18;
                                                                z4 = false;
                                                                if (gVar.aef == 0) {
                                                                }
                                                                i3 = i16;
                                                                cVar2 = cVar3;
                                                                context = context3;
                                                                hashMap = hashMap9;
                                                                longSparseArray2 = longSparseArray9;
                                                                if (f != null) {
                                                                }
                                                                e = e23;
                                                                exc = e;
                                                                hashMap7 = hashMap3;
                                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                                rVar3 = rVar;
                                                                hashMap5 = hashMap;
                                                                context3 = context;
                                                                hashMap6 = hashMap2;
                                                                i11 = i4;
                                                                columnIndexOrThrow = i;
                                                                columnIndexOrThrow2 = i2;
                                                                longSparseArray7 = longSparseArray;
                                                                i14 = i5;
                                                                i15 = i6;
                                                                columnIndexOrThrow6 = i3;
                                                                longSparseArray8 = longSparseArray2;
                                                                cVar6 = cVar2;
                                                            } else {
                                                                i5 = i17;
                                                                gVar.aM("Unable to find a launch target");
                                                            }
                                                        } else {
                                                            i5 = i17;
                                                            gVar.aM("Invalid component removed: " + component);
                                                        }
                                                        i6 = i18;
                                                        i3 = i16;
                                                        i4 = i11;
                                                        rVar = rVar3;
                                                        hashMap = hashMap9;
                                                        longSparseArray3 = longSparseArray9;
                                                        cVar3 = cVar7;
                                                    }
                                                }
                                                i5 = i17;
                                                if (!TextUtils.isEmpty(str)) {
                                                    if (gVar.aef == 0) {
                                                    }
                                                }
                                                rVar = rVar3;
                                                z3 = false;
                                                if ((gVar.aef & 16) != 0) {
                                                }
                                                if (z9) {
                                                }
                                                if (gVar.rv()) {
                                                }
                                                i6 = i18;
                                                z4 = false;
                                                if (gVar.aef == 0) {
                                                }
                                                i3 = i16;
                                                cVar2 = cVar3;
                                                context = context3;
                                                hashMap = hashMap9;
                                                longSparseArray2 = longSparseArray9;
                                                if (f != null) {
                                                }
                                                e = e23;
                                                exc = e;
                                                hashMap7 = hashMap3;
                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                rVar3 = rVar;
                                                hashMap5 = hashMap;
                                                context3 = context;
                                                hashMap6 = hashMap2;
                                                i11 = i4;
                                                columnIndexOrThrow = i;
                                                columnIndexOrThrow2 = i2;
                                                longSparseArray7 = longSparseArray;
                                                i14 = i5;
                                                i15 = i6;
                                                columnIndexOrThrow6 = i3;
                                                longSparseArray8 = longSparseArray2;
                                                cVar6 = cVar2;
                                            }
                                        }
                                        longSparseArray = longSparseArray7;
                                        i5 = i17;
                                        i6 = i18;
                                        i3 = i16;
                                        i4 = i11;
                                        rVar = rVar3;
                                        hashMap = hashMap9;
                                        longSparseArray3 = longSparseArray9;
                                        cVar3 = cVar7;
                                        break;
                                    case 2:
                                        i = columnIndexOrThrow;
                                        i2 = columnIndexOrThrow2;
                                        cVar4 = cVar6;
                                        longSparseArray4 = longSparseArray8;
                                        i7 = columnIndexOrThrow6;
                                        hashMap3 = hashMap7;
                                        hashMap4 = hashMap5;
                                        hashMap2 = hashMap6;
                                        int i20 = i14;
                                        int i21 = i15;
                                        try {
                                            com.android.launcher3.q z10 = this.aei.z(gVar.id);
                                            gVar.l(z10);
                                            z10.title = gVar.getString(gVar.adV);
                                            z10.spanX = 1;
                                            z10.spanY = 1;
                                            try {
                                                z10.wV = gVar.getInt(i7);
                                                gVar.rt();
                                                gVar.a(z10, this.aei);
                                                longSparseArray = longSparseArray7;
                                                i5 = i20;
                                                i6 = i21;
                                                i3 = i7;
                                                context = context3;
                                                i4 = i11;
                                                rVar = rVar3;
                                                hashMap = hashMap4;
                                                longSparseArray2 = longSparseArray4;
                                                cVar2 = cVar4;
                                                hashMap7 = hashMap3;
                                            } catch (Exception e25) {
                                                e = e25;
                                                longSparseArray = longSparseArray7;
                                                i5 = i20;
                                                i6 = i21;
                                                i3 = i7;
                                                context = context3;
                                                i4 = i11;
                                                rVar = rVar3;
                                                hashMap7 = hashMap3;
                                                hashMap = hashMap4;
                                                longSparseArray2 = longSparseArray4;
                                                cVar2 = cVar4;
                                                exc = e;
                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                rVar3 = rVar;
                                                hashMap5 = hashMap;
                                                context3 = context;
                                                hashMap6 = hashMap2;
                                                i11 = i4;
                                                columnIndexOrThrow = i;
                                                columnIndexOrThrow2 = i2;
                                                longSparseArray7 = longSparseArray;
                                                i14 = i5;
                                                i15 = i6;
                                                columnIndexOrThrow6 = i3;
                                                longSparseArray8 = longSparseArray2;
                                                cVar6 = cVar2;
                                            }
                                        } catch (Exception e26) {
                                            e = e26;
                                            longSparseArray = longSparseArray7;
                                            i5 = i20;
                                            i6 = i21;
                                            context = context3;
                                            i4 = i11;
                                            rVar = rVar3;
                                            hashMap7 = hashMap3;
                                            hashMap = hashMap4;
                                            longSparseArray2 = longSparseArray4;
                                            cVar2 = cVar4;
                                            i3 = i7;
                                            exc = e;
                                            Log.e(TAG, "Desktop items loading interrupted", exc);
                                            rVar3 = rVar;
                                            hashMap5 = hashMap;
                                            context3 = context;
                                            hashMap6 = hashMap2;
                                            i11 = i4;
                                            columnIndexOrThrow = i;
                                            columnIndexOrThrow2 = i2;
                                            longSparseArray7 = longSparseArray;
                                            i14 = i5;
                                            i15 = i6;
                                            columnIndexOrThrow6 = i3;
                                            longSparseArray8 = longSparseArray2;
                                            cVar6 = cVar2;
                                        }
                                        rVar3 = rVar;
                                        hashMap5 = hashMap;
                                        context3 = context;
                                        hashMap6 = hashMap2;
                                        i11 = i4;
                                        columnIndexOrThrow = i;
                                        columnIndexOrThrow2 = i2;
                                        longSparseArray7 = longSparseArray;
                                        i14 = i5;
                                        i15 = i6;
                                        columnIndexOrThrow6 = i3;
                                        longSparseArray8 = longSparseArray2;
                                        cVar6 = cVar2;
                                    case 3:
                                    default:
                                        longSparseArray = longSparseArray7;
                                        i = columnIndexOrThrow;
                                        i2 = columnIndexOrThrow2;
                                        cVar2 = cVar6;
                                        longSparseArray2 = longSparseArray8;
                                        i3 = columnIndexOrThrow6;
                                        hashMap3 = hashMap7;
                                        hashMap = hashMap5;
                                        hashMap2 = hashMap6;
                                        context = context3;
                                        i4 = i11;
                                        rVar = rVar3;
                                        i5 = i14;
                                        i6 = i15;
                                        hashMap7 = hashMap3;
                                        rVar3 = rVar;
                                        hashMap5 = hashMap;
                                        context3 = context;
                                        hashMap6 = hashMap2;
                                        i11 = i4;
                                        columnIndexOrThrow = i;
                                        columnIndexOrThrow2 = i2;
                                        longSparseArray7 = longSparseArray;
                                        i14 = i5;
                                        i15 = i6;
                                        columnIndexOrThrow6 = i3;
                                        longSparseArray8 = longSparseArray2;
                                        cVar6 = cVar2;
                                    case 4:
                                    case 5:
                                        try {
                                            z5 = gVar.ze == 5;
                                            i8 = gVar.getInt(columnIndexOrThrow);
                                            string = gVar.getString(columnIndexOrThrow2);
                                            i = columnIndexOrThrow;
                                        } catch (Exception e27) {
                                            e = e27;
                                            i = columnIndexOrThrow;
                                        }
                                        try {
                                            unflattenFromString = ComponentName.unflattenFromString(string);
                                            i2 = columnIndexOrThrow2;
                                            try {
                                                z6 = !gVar.ac(1);
                                                z7 = !gVar.ac(2);
                                                if (hashMap7 == null) {
                                                    HashMap<com.android.launcher3.util.b, AppWidgetProviderInfo> hashMap10 = hashMap7;
                                                    try {
                                                        hashMap7 = this.zU.oK();
                                                    } catch (Exception e28) {
                                                        e = e28;
                                                        longSparseArray = longSparseArray7;
                                                        cVar2 = cVar6;
                                                        longSparseArray2 = longSparseArray8;
                                                        i3 = columnIndexOrThrow6;
                                                        hashMap = hashMap5;
                                                        hashMap2 = hashMap6;
                                                        context = context3;
                                                        i4 = i11;
                                                        rVar = rVar3;
                                                        i5 = i14;
                                                        i6 = i15;
                                                        hashMap7 = hashMap10;
                                                        exc = e;
                                                        Log.e(TAG, "Desktop items loading interrupted", exc);
                                                        rVar3 = rVar;
                                                        hashMap5 = hashMap;
                                                        context3 = context;
                                                        hashMap6 = hashMap2;
                                                        i11 = i4;
                                                        columnIndexOrThrow = i;
                                                        columnIndexOrThrow2 = i2;
                                                        longSparseArray7 = longSparseArray;
                                                        i14 = i5;
                                                        i15 = i6;
                                                        columnIndexOrThrow6 = i3;
                                                        longSparseArray8 = longSparseArray2;
                                                        cVar6 = cVar2;
                                                    }
                                                }
                                                hashMap4 = hashMap5;
                                                try {
                                                    longSparseArray4 = longSparseArray8;
                                                } catch (Exception e29) {
                                                    e = e29;
                                                    longSparseArray4 = longSparseArray8;
                                                }
                                            } catch (Exception e30) {
                                                e = e30;
                                                longSparseArray4 = longSparseArray8;
                                                hashMap2 = hashMap6;
                                                longSparseArray = longSparseArray7;
                                                cVar2 = cVar6;
                                                i3 = columnIndexOrThrow6;
                                                hashMap = hashMap5;
                                                context = context3;
                                                i4 = i11;
                                                rVar = rVar3;
                                                i5 = i14;
                                                i6 = i15;
                                                longSparseArray2 = longSparseArray4;
                                                exc = e;
                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                rVar3 = rVar;
                                                hashMap5 = hashMap;
                                                context3 = context;
                                                hashMap6 = hashMap2;
                                                i11 = i4;
                                                columnIndexOrThrow = i;
                                                columnIndexOrThrow2 = i2;
                                                longSparseArray7 = longSparseArray;
                                                i14 = i5;
                                                i15 = i6;
                                                columnIndexOrThrow6 = i3;
                                                longSparseArray8 = longSparseArray2;
                                                cVar6 = cVar2;
                                            }
                                        } catch (Exception e31) {
                                            e = e31;
                                            i2 = columnIndexOrThrow2;
                                            longSparseArray4 = longSparseArray8;
                                            hashMap2 = hashMap6;
                                            longSparseArray = longSparseArray7;
                                            cVar2 = cVar6;
                                            i3 = columnIndexOrThrow6;
                                            hashMap = hashMap5;
                                            context = context3;
                                            i4 = i11;
                                            rVar = rVar3;
                                            i5 = i14;
                                            i6 = i15;
                                            longSparseArray2 = longSparseArray4;
                                            exc = e;
                                            Log.e(TAG, "Desktop items loading interrupted", exc);
                                            rVar3 = rVar;
                                            hashMap5 = hashMap;
                                            context3 = context;
                                            hashMap6 = hashMap2;
                                            i11 = i4;
                                            columnIndexOrThrow = i;
                                            columnIndexOrThrow2 = i2;
                                            longSparseArray7 = longSparseArray;
                                            i14 = i5;
                                            i15 = i6;
                                            columnIndexOrThrow6 = i3;
                                            longSparseArray8 = longSparseArray2;
                                            cVar6 = cVar2;
                                        }
                                        try {
                                            cVar4 = cVar6;
                                            try {
                                                appWidgetProviderInfo = hashMap7.get(new com.android.launcher3.util.b(ComponentName.unflattenFromString(string), gVar.yl));
                                                a = a(appWidgetProviderInfo);
                                            } catch (Exception e32) {
                                                e = e32;
                                                hashMap2 = hashMap6;
                                                longSparseArray = longSparseArray7;
                                                i3 = columnIndexOrThrow6;
                                            }
                                        } catch (Exception e33) {
                                            e = e33;
                                            hashMap2 = hashMap6;
                                            longSparseArray = longSparseArray7;
                                            cVar2 = cVar6;
                                            i3 = columnIndexOrThrow6;
                                            context = context3;
                                            i4 = i11;
                                            rVar = rVar3;
                                            i5 = i14;
                                            i6 = i15;
                                            hashMap = hashMap4;
                                            longSparseArray2 = longSparseArray4;
                                            exc = e;
                                            Log.e(TAG, "Desktop items loading interrupted", exc);
                                            rVar3 = rVar;
                                            hashMap5 = hashMap;
                                            context3 = context;
                                            hashMap6 = hashMap2;
                                            i11 = i4;
                                            columnIndexOrThrow = i;
                                            columnIndexOrThrow2 = i2;
                                            longSparseArray7 = longSparseArray;
                                            i14 = i5;
                                            i15 = i6;
                                            columnIndexOrThrow6 = i3;
                                            longSparseArray8 = longSparseArray2;
                                            cVar6 = cVar2;
                                        }
                                        if (isSafeMode || z5 || !z7 || a) {
                                            if (a) {
                                                afVar2 = new af(i8, appWidgetProviderInfo.provider);
                                                int i22 = gVar.aef & (-9) & (-3);
                                                if (!z7 && z6) {
                                                    i22 |= 4;
                                                }
                                                afVar2.Cn = i22;
                                                i7 = columnIndexOrThrow6;
                                                hashMap2 = hashMap6;
                                            } else {
                                                StringBuilder sb = new StringBuilder();
                                                sb.append("Widget restore pending id=");
                                                i7 = columnIndexOrThrow6;
                                                try {
                                                    sb.append(gVar.id);
                                                    sb.append(" appWidgetId=");
                                                    sb.append(i8);
                                                    sb.append(" status =");
                                                    sb.append(gVar.aef);
                                                    Log.v(TAG, sb.toString());
                                                    afVar = new af(i8, unflattenFromString);
                                                    afVar.Cn = gVar.aef;
                                                    hashMap2 = hashMap6;
                                                    num = hashMap2.get(unflattenFromString.getPackageName());
                                                } catch (Exception e34) {
                                                    e = e34;
                                                    hashMap2 = hashMap6;
                                                    longSparseArray = longSparseArray7;
                                                    context = context3;
                                                    i4 = i11;
                                                    rVar = rVar3;
                                                    i5 = i14;
                                                    i6 = i15;
                                                    hashMap = hashMap4;
                                                    longSparseArray2 = longSparseArray4;
                                                    cVar2 = cVar4;
                                                    i3 = i7;
                                                    exc = e;
                                                    Log.e(TAG, "Desktop items loading interrupted", exc);
                                                    rVar3 = rVar;
                                                    hashMap5 = hashMap;
                                                    context3 = context;
                                                    hashMap6 = hashMap2;
                                                    i11 = i4;
                                                    columnIndexOrThrow = i;
                                                    columnIndexOrThrow2 = i2;
                                                    longSparseArray7 = longSparseArray;
                                                    i14 = i5;
                                                    i15 = i6;
                                                    columnIndexOrThrow6 = i3;
                                                    longSparseArray8 = longSparseArray2;
                                                    cVar6 = cVar2;
                                                }
                                                if (!gVar.ac(8)) {
                                                    if (num != null) {
                                                        afVar.Cn |= 8;
                                                    } else if (!isSafeMode) {
                                                        gVar.aM("Unrestored widget removed: " + unflattenFromString);
                                                        i9 = i14;
                                                        i10 = i15;
                                                        i14 = i9;
                                                        i15 = i10;
                                                        hashMap6 = hashMap2;
                                                        columnIndexOrThrow = i;
                                                        columnIndexOrThrow2 = i2;
                                                        hashMap5 = hashMap4;
                                                        longSparseArray8 = longSparseArray4;
                                                        cVar6 = cVar4;
                                                        columnIndexOrThrow6 = i7;
                                                    }
                                                }
                                                afVar.Co = num == null ? 0 : num.intValue();
                                                afVar2 = afVar;
                                            }
                                            if (afVar2.ac(32)) {
                                                afVar2.Cp = gVar.rp();
                                            }
                                            gVar.l(afVar2);
                                            i9 = i14;
                                            afVar2.spanX = gVar.getInt(i9);
                                            i10 = i15;
                                            afVar2.spanY = gVar.getInt(i10);
                                            afVar2.yl = gVar.yl;
                                            if (!gVar.rv()) {
                                                gVar.aM("Widget found where container != CONTAINER_DESKTOP nor CONTAINER_HOTSEAT - ignoring!");
                                                i14 = i9;
                                                i15 = i10;
                                                hashMap6 = hashMap2;
                                                columnIndexOrThrow = i;
                                                columnIndexOrThrow2 = i2;
                                                hashMap5 = hashMap4;
                                                longSparseArray8 = longSparseArray4;
                                                cVar6 = cVar4;
                                                columnIndexOrThrow6 = i7;
                                            } else {
                                                if (!z5) {
                                                    String flattenToString = afVar2.Cm.flattenToString();
                                                    if (!flattenToString.equals(string) || afVar2.Cn != gVar.aef) {
                                                        gVar.rr().y(al.d.EI, flattenToString).a(al.d.RESTORED, Integer.valueOf(afVar2.Cn)).commit();
                                                    }
                                                }
                                                if (afVar2.Cn != 0) {
                                                    afVar2.Cq = new l(afVar2.Cm.getPackageName());
                                                    afVar2.Cq.yl = afVar2.yl;
                                                    this.pk.a(afVar2.Cq, false);
                                                }
                                                gVar.a(afVar2, this.aei);
                                            }
                                        } else {
                                            try {
                                                gVar.aM("Deleting widget that isn't installed anymore: " + appWidgetProviderInfo);
                                                i7 = columnIndexOrThrow6;
                                                hashMap2 = hashMap6;
                                                i9 = i14;
                                                i10 = i15;
                                            } catch (Exception e35) {
                                                e = e35;
                                                longSparseArray = longSparseArray7;
                                                i3 = columnIndexOrThrow6;
                                                hashMap2 = hashMap6;
                                                context = context3;
                                                i4 = i11;
                                                rVar = rVar3;
                                                i5 = i14;
                                                i6 = i15;
                                                hashMap = hashMap4;
                                                longSparseArray2 = longSparseArray4;
                                                cVar2 = cVar4;
                                                exc = e;
                                                Log.e(TAG, "Desktop items loading interrupted", exc);
                                                rVar3 = rVar;
                                                hashMap5 = hashMap;
                                                context3 = context;
                                                hashMap6 = hashMap2;
                                                i11 = i4;
                                                columnIndexOrThrow = i;
                                                columnIndexOrThrow2 = i2;
                                                longSparseArray7 = longSparseArray;
                                                i14 = i5;
                                                i15 = i6;
                                                columnIndexOrThrow6 = i3;
                                                longSparseArray8 = longSparseArray2;
                                                cVar6 = cVar2;
                                            }
                                        }
                                        longSparseArray = longSparseArray7;
                                        i5 = i9;
                                        i6 = i10;
                                        context = context3;
                                        i4 = i11;
                                        rVar = rVar3;
                                        hashMap = hashMap4;
                                        longSparseArray2 = longSparseArray4;
                                        cVar2 = cVar4;
                                        i3 = i7;
                                        rVar3 = rVar;
                                        hashMap5 = hashMap;
                                        context3 = context;
                                        hashMap6 = hashMap2;
                                        i11 = i4;
                                        columnIndexOrThrow = i;
                                        columnIndexOrThrow2 = i2;
                                        longSparseArray7 = longSparseArray;
                                        i14 = i5;
                                        i15 = i6;
                                        columnIndexOrThrow6 = i3;
                                        longSparseArray8 = longSparseArray2;
                                        cVar6 = cVar2;
                                        break;
                                }
                            }
                            rVar3 = rVar;
                            hashMap6 = hashMap2;
                            i11 = i4;
                            longSparseArray8 = longSparseArray3;
                            columnIndexOrThrow = i;
                            columnIndexOrThrow2 = i2;
                            hashMap7 = hashMap3;
                            longSparseArray7 = longSparseArray;
                            i14 = i5;
                            i15 = i6;
                            columnIndexOrThrow6 = i3;
                            com.android.launcher3.folder.c cVar8 = cVar3;
                            hashMap5 = hashMap;
                            cVar6 = cVar8;
                        }
                        HashMap hashMap11 = hashMap5;
                        Context context4 = context3;
                        r rVar4 = rVar3;
                        bf.b(gVar);
                        if (this.mStopped) {
                            this.aei.clear();
                            return;
                        }
                        if (gVar.rs()) {
                            Iterator it3 = ((ArrayList) al.e.a(contentResolver, al.e.EP).getSerializable("value")).iterator();
                            while (it3.hasNext()) {
                                long longValue = ((Long) it3.next()).longValue();
                                this.aei.acT.remove(this.aei.acW.get(longValue));
                                this.aei.acW.remove(longValue);
                                this.aei.acS.remove(longValue);
                            }
                            al.e.a(contentResolver, al.e.EY);
                        }
                        HashSet<com.android.launcher3.shortcuts.f> N = InstallShortcutReceiver.N(context4);
                        for (com.android.launcher3.shortcuts.f fVar : hashMap11.keySet()) {
                            MutableInt mutableInt = this.aei.acY.get(fVar);
                            if (mutableInt == null || mutableInt.value == 0) {
                                if (!N.contains(fVar)) {
                                    this.aez.a(fVar);
                                }
                            }
                        }
                        com.android.launcher3.folder.c cVar9 = new com.android.launcher3.folder.c(this.CG.kA());
                        Iterator<com.android.launcher3.q> it4 = this.aei.acW.iterator();
                        while (it4.hasNext()) {
                            com.android.launcher3.q next2 = it4.next();
                            Collections.sort(next2.wW, Folder.YZ);
                            cVar9.b(next2);
                            Iterator<bb> it5 = next2.wW.iterator();
                            int i23 = 0;
                            while (it5.hasNext()) {
                                bb next3 = it5.next();
                                if (next3.zj && next3.ze == 0 && cVar9.bi(next3.zh)) {
                                    this.pk.a((ab) next3, false);
                                    i23++;
                                }
                                if (i23 >= 9) {
                                    break;
                                }
                            }
                        }
                        gVar.ru();
                        if (!z2 && !rVar4.isEmpty()) {
                            context4.registerReceiver(new SdCardAvailableReceiver(this.CG, rVar4), new IntentFilter("android.intent.action.BOOT_COMPLETED"), null, new Handler(LauncherModel.lf()));
                        }
                        ArrayList arrayList = new ArrayList(this.aei.acX);
                        Iterator<aa> it6 = this.aei.acS.iterator();
                        while (it6.hasNext()) {
                            aa next4 = it6.next();
                            long j = next4.tG;
                            if (next4.tH == -100 && arrayList.contains(Long.valueOf(j))) {
                                arrayList.remove(Long.valueOf(j));
                            }
                        }
                        if (arrayList.size() != 0) {
                            this.aei.acX.removeAll(arrayList);
                            LauncherModel.a(context4, this.aei.acX);
                        }
                    } catch (Throwable th) {
                        bf.b(gVar);
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    Throwable th3 = th;
                    throw th3;
                }
            } catch (Throwable th4) {
                th = th4;
                cVar = cVar5;
                Throwable th32 = th;
                throw th32;
            }
        }
    }

    private void rE() {
        HashSet hashSet = new HashSet();
        synchronized (this.aei) {
            Iterator<aa> it = this.aei.acS.iterator();
            while (it.hasNext()) {
                aa next = it.next();
                if (next instanceof bb) {
                    bb bbVar = (bb) next;
                    if (bbVar.mr() && bbVar.iQ() != null) {
                        hashSet.add(bbVar.iQ().getPackageName());
                    }
                } else if (next instanceof af) {
                    af afVar = (af) next;
                    if (afVar.ac(2)) {
                        hashSet.add(afVar.Cm.getPackageName());
                    }
                }
            }
        }
        this.pk.b(hashSet);
    }

    protected void rF() {
        List<UserHandle> userProfiles = this.xn.getUserProfiles();
        this.CN.clear();
        for (UserHandle userHandle : userProfiles) {
            List<com.android.launcher3.compat.f> activityList = this.xo.getActivityList(null, userHandle);
            if (activityList == null || activityList.isEmpty()) {
                return;
            }
            boolean isQuietModeEnabled = this.xn.isQuietModeEnabled(userHandle);
            for (int i = 0; i < activityList.size(); i++) {
                com.android.launcher3.compat.f fVar = activityList.get(i);
                this.CN.a(new com.android.launcher3.e(fVar, userHandle, isQuietModeEnabled), fVar);
            }
            com.android.launcher3.util.q.a(this.CG.getContext(), activityList, userHandle);
        }
        this.CN.ph = new ArrayList<>();
    }

    private void rG() {
        this.aei.ada.clear();
        this.aei.acZ = this.aez.so();
        if (this.aei.acZ) {
            for (UserHandle userHandle : this.xn.getUserProfiles()) {
                if (this.xn.isUserUnlocked(userHandle)) {
                    this.aei.a((String) null, userHandle, this.aez.d(userHandle));
                }
            }
        }
    }

    public static boolean a(AppWidgetProviderInfo appWidgetProviderInfo) {
        return (appWidgetProviderInfo == null || appWidgetProviderInfo.provider == null || appWidgetProviderInfo.provider.getPackageName() == null) ? false : true;
    }
}
