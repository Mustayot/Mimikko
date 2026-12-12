package com.mimikko.servant.utils;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import com.mimikko.mimikkoui.servant_library.enums.StreamType;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.mimikko.servant.beans.ServantFileAction;
import com.mimikko.servant.models.ActionCategory;
import com.mimikko.servant.models.DumpAction;
import com.mimikko.servant.models.DumpActionCategory;
import com.mimikko.servant.models.DumpServant;
import com.mimikko.servant.models.ServantAction;
import com.mimikko.servant.models.ServantActionEntity;
import com.mimikko.servant.models.ServantEntity;
import com.mimikko.servant.service.ServantControllerService;
import com.mimikko.wallpaper.activity.WallpaperListActivity;
import def.aum;
import def.bgl;
import def.bgp;
import def.bgw;
import def.bhr;
import def.bjm;
import def.bra;
import def.brc;
import io.reactivex.Observable;
import io.reactivex.annotations.NonNull;
import io.reactivex.annotations.Nullable;
import io.reactivex.functions.Function;
import io.requery.meta.n;
import io.requery.query.ay;
import io.requery.v;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;

/* compiled from: ServantDebugManager.java */
/* loaded from: classes2.dex */
public class d {
    private static final String TAG = "ServantDebugUtils";

    @SuppressLint({"StaticFieldLeak"})
    private static d dkh;
    private PrintWriter dki;
    private boolean dkj;
    private Context mContext;
    private List<ServantAction> dgM = new ArrayList();
    private Handler mHandler = new Handler(Looper.myLooper()) { // from class: com.mimikko.servant.utils.d.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            if (d.this.dkj) {
                d.this.ayN();
            }
        }
    };

    public static d hc(@NonNull Context context) {
        if (dkh == null) {
            synchronized (d.class) {
                if (dkh == null) {
                    dkh = new d(context);
                }
            }
        }
        return dkh;
    }

    public d(Context context) {
        this.mContext = context.getApplicationContext();
    }

    private Intent jR(@NonNull String str) {
        Intent intent = new Intent(this.mContext, (Class<?>) ServantControllerService.class);
        intent.setAction(str);
        return intent;
    }

    public void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        e(printWriter, "dump args=" + Arrays.toString(strArr));
        if (a(fileDescriptor, printWriter, strArr) || b(fileDescriptor, printWriter, strArr) || strArr.length == 0 || !bgp.afV()) {
            return;
        }
        if (TextUtils.equals(strArr[0], "--start")) {
            ayL();
            return;
        }
        if (TextUtils.equals(strArr[0], "--end")) {
            ayM();
            ayR();
            return;
        }
        if (strArr.length == 1) {
            com.mimikko.mimikkoui.servant_library.utils.b.Q(this.mContext, strArr[0]);
            return;
        }
        if (TextUtils.equals(strArr[0], "--dump")) {
            a(printWriter, strArr);
            return;
        }
        if (strArr.length == 2 && TextUtils.equals(strArr[0], "actionId")) {
            c(printWriter, strArr[1]);
            return;
        }
        if (strArr.length == 2 && TextUtils.equals(strArr[0], WallpaperListActivity.dwt)) {
            d(printWriter, strArr[1]);
        } else if (strArr.length == 5) {
            a(strArr[0], strArr[1], Integer.parseInt(strArr[2]), strArr[3], strArr[4], printWriter);
        }
    }

    private void ayL() {
        Intent jR = jR(g.dlc);
        jR.putExtra(g.dlc, true);
        g.k(this.mContext, jR);
    }

    private void ayM() {
        Intent jR = jR(g.dlc);
        jR.putExtra(g.dlc, false);
        g.k(this.mContext, jR);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void c(PrintWriter printWriter, String str) {
        try {
            ServantActionEntity servantActionEntity = (ServantActionEntity) ((brc) g.axp().a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.ID.bY(Long.valueOf(Long.parseLong(str)))).get()).aHI();
            if (servantActionEntity == null) {
                e(printWriter, "can not found servant action from actionId=" + str);
                return;
            }
            a(printWriter, servantActionEntity);
        } catch (Exception unused) {
            e(printWriter, "actionId must be Long");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(String str, String str2, int i, String str3, String str4, PrintWriter printWriter) {
        List<E> ve = ((brc) g.axp().a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.CATEGORY_ID.bY(str2)).a(ServantActionEntity.SERVANT_ID.bY(str)).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(i))).a(ServantActionEntity.LANGUAGE.bY(str3)).a(ServantActionEntity.DOC.bY(str4)).get()).ve();
        if (ve.size() == 0) {
            e(printWriter, "debugAction not find action");
        } else {
            a(printWriter, (ServantActionEntity) ve.get(0));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void d(PrintWriter printWriter, String str) {
        ActionCategory jO = a.jO(str);
        if (jO == null) {
            jO = a.jP(str);
        }
        if (jO == null) {
            e(printWriter, "can not found category [" + str + "]");
            return;
        }
        List<? extends ServantAction> ve = ((brc) g.axp().a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.CATEGORY_ID.bY(jO.getId())).a(ServantActionEntity.SERVANT_ID.bY(com.mimikko.mimikkoui.servant_library.utils.b.fy(this.mContext))).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(g.axF().getServantLevel()))).a(ServantActionEntity.LANGUAGE.bY(g.axF().azc().getTag())).get()).ve();
        if (ve.isEmpty()) {
            e(printWriter, "can not found actions from category name [" + jO.getMachineName() + "]");
            return;
        }
        this.dki = printWriter;
        bx(ve);
    }

    public void a(@Nullable PrintWriter printWriter, ServantAction servantAction) {
        ActionCategory jP = a.jP(servantAction.getCategoryId());
        if (jP == null) {
            e(printWriter, "debugAction not find actionCategory");
            return;
        }
        ServantOrder a = g.a(servantAction, 2, StreamType.STREAM_MUSIC.getType(), jP.getMachineName());
        boolean ih = bgw.ih(a.getSoundPath());
        boolean ih2 = bgw.ih(a.getMotionPath());
        boolean ih3 = bgw.ih(aum.eR(a.getSoundPath()));
        if (!ih) {
            e(printWriter, "debugAction sound not exist sound=" + a.getSoundPath());
        }
        if (!ih3) {
            e(printWriter, "debugAction lipsync not exist");
        }
        if (!ih2) {
            e(printWriter, "debugAction motion not exist motion=" + a.getMotionPath());
        }
        DumpAction dumpAction = new DumpAction(servantAction);
        dumpAction.actionName = jP.getMachineName();
        dumpAction.soundExist = ih;
        dumpAction.lipsExist = ih3;
        dumpAction.motionExist = ih3;
        e(printWriter, "debugAction=" + dumpAction);
        if (ih2 || ih) {
            a.setNeedPlaySound(true);
            Intent jR = jR(g.dlb);
            jR.putExtra(g.dlb, a);
            this.mContext.startService(jR);
        }
    }

    private void e(PrintWriter printWriter, String str) {
        if (printWriter != null) {
            printWriter.write("ServantDebugUtils " + str + "\n");
        }
        bgl.d(TAG, str);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void a(PrintWriter printWriter, String[] strArr) {
        int i;
        if (strArr.length < 2) {
            return;
        }
        bra<v> axp = g.axp();
        if (TextUtils.equals(strArr[1], ServantFileAction.HANDLER_SERVANT)) {
            e(printWriter, "servant=" + com.mimikko.common.utils.g.W((List) Observable.fromIterable(((brc) axp.a(ServantEntity.class, new n[0]).get()).ve()).map(new Function() { // from class: com.mimikko.servant.utils.-$$Lambda$3B8R-57BQgeROXiWJER9y-Y2rH8
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    return new DumpServant((ServantEntity) obj);
                }
            }).toList().blockingGet()));
            return;
        }
        if (TextUtils.equals(strArr[1], "action_category")) {
            e(printWriter, "action_category=" + com.mimikko.common.utils.g.W((List) Observable.fromIterable(a.ayI()).map(new Function() { // from class: com.mimikko.servant.utils.-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    return new DumpActionCategory((ActionCategory) obj);
                }
            }).toList().blockingGet()));
            return;
        }
        if (strArr.length >= 3) {
            boolean equals = TextUtils.equals(strArr[strArr.length - 1], "--miss");
            String str = strArr[1];
            try {
                i = Integer.parseInt(strArr[2]);
            } catch (Exception unused) {
                i = 1;
            }
            List<ActionCategory> ayI = a.ayI();
            HashMap hashMap = new HashMap();
            for (ActionCategory actionCategory : ayI) {
                hashMap.put(actionCategory.getId(), actionCategory.getMachineName());
            }
            ay a = axp.a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.SERVANT_ID.bY(str)).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(i)));
            if (strArr.length > 4 || (strArr.length == 4 && !equals)) {
                a = a.a(ServantActionEntity.LANGUAGE.bY(strArr[3]));
            }
            if (strArr.length > 5 || (strArr.length == 5 && !equals)) {
                a = a.a(ServantActionEntity.CATEGORY_ID.bY(strArr[4]));
            }
            String ki = g.ki(str);
            List<E> ve = ((brc) a.get()).ve();
            ArrayList arrayList = new ArrayList(ve.size());
            for (E e : ve) {
                String e2 = TextUtils.isEmpty(e.getSoundPath()) ? "" : bgw.e(ki, e.getSoundPath());
                String e3 = TextUtils.isEmpty(e.getMotionPath()) ? "" : bgw.e(ki, e.getMotionPath());
                String eR = aum.eR(e2);
                DumpAction dumpAction = new DumpAction(e);
                dumpAction.actionName = (String) hashMap.get(e.getCategoryId());
                dumpAction.soundExist = bgw.ih(e2);
                dumpAction.lipsExist = bgw.ih(eR);
                dumpAction.motionExist = bgw.ih(e3);
                if (!equals || !dumpAction.soundExist || !dumpAction.lipsExist || !dumpAction.motionExist) {
                    arrayList.add(dumpAction);
                }
            }
            e(printWriter, "actions=" + com.mimikko.common.utils.g.W(arrayList));
        }
    }

    private boolean a(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        if (strArr == null || strArr.length < 3 || !TextUtils.equals(strArr[0], "--debug")) {
            return false;
        }
        if (TextUtils.equals(strArr[1], "log")) {
            boolean equals = TextUtils.equals(strArr[2], "open");
            e(printWriter, "open log = " + equals);
            bjm.setDebug(equals);
            bhr.setDebug(equals);
        } else if (TextUtils.equals(strArr[1], "dev")) {
            e(printWriter, "open develop = " + TextUtils.equals(strArr[2], "open"));
            bgp.cST = TextUtils.equals(strArr[2], "open");
        }
        return true;
    }

    private boolean b(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        if (strArr == null || strArr.length < 4 || !TextUtils.equals(strArr[0], "--sp")) {
            return false;
        }
        SharedPreferences sharedPreferences = this.mContext.getSharedPreferences(strArr[1], 0);
        String str = strArr[2];
        String str2 = strArr[3];
        String str3 = strArr.length > 4 ? strArr[4] : "String";
        SharedPreferences.Editor edit = sharedPreferences.edit();
        if (TextUtils.equals(str, "remove")) {
            edit.clear().apply();
            e(printWriter, "toggleSps clear all");
        } else if (TextUtils.equals(str2, "remove")) {
            edit.remove(str).apply();
        } else if (TextUtils.equals(str3, "int")) {
            edit.putInt(str, Integer.valueOf(str2).intValue()).apply();
        } else if (TextUtils.equals(str3, "float")) {
            edit.putFloat(str, Float.valueOf(str2).floatValue()).apply();
        } else if (TextUtils.equals(str3, "long")) {
            edit.putLong(str, Integer.valueOf(str2).intValue()).apply();
        } else if (TextUtils.equals(str3, "boolean")) {
            edit.putBoolean(str, Boolean.valueOf(str2).booleanValue()).apply();
        } else {
            edit.putString(str, str2).apply();
        }
        e(printWriter, "toggleSps key=" + str + ", value=" + sharedPreferences.getAll().get(str));
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ayN() {
        if (this.dgM.isEmpty()) {
            return;
        }
        ServantAction servantAction = this.dgM.get(0);
        this.dgM.remove(0);
        a(this.dki, servantAction);
        if (this.dgM.isEmpty()) {
            ayR();
        } else {
            this.mHandler.sendEmptyMessageDelayed(0, servantAction.getDurMsec() + 1000);
        }
    }

    public void bx(List<? extends ServantAction> list) {
        this.dgM.clear();
        this.dgM.addAll(list);
        this.dkj = true;
        ayL();
        ayN();
    }

    public void ayO() {
        ayL();
        this.dkj = true;
        ayN();
    }

    public boolean isPlaying() {
        return this.dkj;
    }

    public boolean ayP() {
        return this.dgM.isEmpty();
    }

    public void ayQ() {
        this.dkj = false;
        ayM();
    }

    public void ayR() {
        this.dkj = false;
        this.dki = null;
        ayM();
    }
}
