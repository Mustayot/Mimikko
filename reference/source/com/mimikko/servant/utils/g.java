package com.mimikko.servant.utils;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.LocalBroadcastManager;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.mimikko.common.App;
import com.mimikko.common.config.enums.Language;
import com.mimikko.mimikkoui.servant_service.IInitCallBack;
import com.mimikko.mimikkoui.servant_service.MediaInfo;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.mimikko.servant.b;
import com.mimikko.servant.beans.PackageInfo;
import com.mimikko.servant.beans.PackageVerify;
import com.mimikko.servant.beans.ServantAppearance;
import com.mimikko.servant.beans.ServantColor;
import com.mimikko.servant.beans.ServantLocalInfo;
import com.mimikko.servant.beans.ServantOrderSrc;
import com.mimikko.servant.beans.ServantProduct;
import com.mimikko.servant.beans.ServantProductData;
import com.mimikko.servant.models.ServantAction;
import com.mimikko.servant.models.ServantActionEntity;
import com.mimikko.servant.models.ServantEntity;
import com.mimikko.servant.models.ServantHistoryRecordEntity;
import com.mimikko.servant.service.ServantControllerService;
import def.atf;
import def.atp;
import def.aub;
import def.bep;
import def.bgl;
import def.bgp;
import def.bgw;
import def.bhr;
import def.bjo;
import def.bkt;
import def.ble;
import def.bra;
import def.brc;
import def.brd;
import def.bre;
import def.ib;
import def.is;
import def.jr;
import def.zx;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.schedulers.Schedulers;
import io.requery.meta.n;
import io.requery.sql.t;
import io.requery.v;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.lang.reflect.Type;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: ServantUtils.java */
/* loaded from: classes2.dex */
public class g {
    public static final String EXTRA_COLOR = "color";
    private static final String TAG = "ServantUtils";
    public static final String cLy = "com.mimikko.servant.action.IDLE";
    public static final String dkU = "默认称呼";
    public static final String dkV = "806f15b8-3783-4093-9fa4-20854e507a2b";
    public static final String dkW = "0d941b2d-848e-4459-b572-e4a040768d2b";
    public static final String dkX = "公式服";
    public static final String dkY = "默认";
    public static final String dkZ = "order";
    public static final String dla = "order_src";
    public static final String dlb = "action_servant_order";
    public static final String dlc = "action_debug_mode";
    public static final String dld = "reset_pos";
    public static final String dle = "com.mimikko.servant.action.APPEARANCE_COLOR";
    public static final String dlf = "com.mimikko.servant.action.CHANGE_SERVANT";
    public static final String dlg = "appearance";
    public static final int dlh = 2;
    public static final String dli = "idle_delay";
    public static final String dlj = "meta.json";
    public static final String dlk = "action_categories.json";
    public static final String dll = "actions.json";
    public static final String dlm = "default_file_list.json";
    public static final String dln = "skin_default.json";
    public static final String dlo = "skin_hash.json";
    public static final String dlp = "key_name_skin_hash";
    private static HashMap<String, String> dlq = null;
    private static volatile ServantEntity dlr = null;
    private static final String dls = "v2_mimikko.db";
    private static final int dlt = 9;

    @SuppressLint({"StaticFieldLeak"})
    private static Context sContext;
    private static bra<v> sDataSource;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(ServantProductData[] servantProductDataArr) {
        return servantProductDataArr != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean b(ServantProductData[] servantProductDataArr) {
        return servantProductDataArr != null;
    }

    public static int getVersion() {
        return 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean kk(String str) throws Exception {
        return str != null;
    }

    public static void ck(@NonNull Context context) {
        sContext = context;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static ServantEntity azo() {
        bra<v> axp;
        if (dlr == null && (axp = axp()) != null) {
            bgl.d(TAG, "getServant: ");
            dlr = (ServantEntity) ((brc) axp.a(ServantEntity.class, new n[0]).g(ServantEntity.ID.bY(azr())).get()).aHI();
            List<E> ve = ((brc) axp.a(ServantEntity.class, new n[0]).get()).ve();
            if (ve != 0) {
                for (E e : ve) {
                    com.mimikko.mimikkoui.servant_library.utils.b.ab(e.getId(), e.getName());
                }
            }
        }
        return dlr;
    }

    @NonNull
    public static bra<v> axp() {
        if (sDataSource == null) {
            bgl.d(TAG, "initDataSource: ");
            bhr.ix("initDataSource");
            sDataSource = bre.a(new t(new bkt(sContext, new io.requery.meta.g("default").d(ServantActionEntity.$TYPE).d(ServantEntity.$TYPE).d(ServantHistoryRecordEntity.$TYPE).aHn(), dls, 9).getConfiguration()));
            bhr.end("initDataSource");
        }
        return sDataSource;
    }

    @SuppressLint({"CheckResult"})
    public static void azp() {
        bra<v> axp = axp();
        ServantEntity azo = azo();
        if (axp == null || azo == null) {
            return;
        }
        axp.bq(azo).blockingGet();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static ServantEntity jX(String str) {
        bra<v> axp = axp();
        if (axp != null) {
            return (ServantEntity) ((brc) axp.a(ServantEntity.class, new n[0]).g(ServantEntity.ID.bY(str)).get()).aHI();
        }
        return null;
    }

    public static Context getContext() {
        return sContext;
    }

    public static f axF() {
        return f.ayX();
    }

    public static Observable<ServantEntity> jY(String str) {
        return Observable.just(str).subscribeOn(AndroidSchedulers.mainThread()).observeOn(Schedulers.io()).map(new Function() { // from class: com.mimikko.servant.utils.-$$Lambda$g$79w5v8E4_OqIS1oltZesIevClP8
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ServantEntity kl;
                kl = g.kl((String) obj);
                return kl;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ServantEntity kl(final String str) throws Exception {
        ServantEntity kb = kb(str);
        if (kb == null) {
            bgl.e(TAG, "loadServantData: can not found servant meta, servantId=" + str);
            return null;
        }
        bgl.i(TAG, " loadServantData servant : " + kb);
        com.mimikko.mimikkoui.servant_library.utils.b.ab(kb.getId(), kb.getName());
        kb.setLanguage(TextUtils.isEmpty(kb.getLanguage()) ? Language.CHINESE.getTag() : kb.getLanguage());
        final String language = kb.getLanguage();
        bra<v> axp = axp();
        axp.aj(ServantEntity.class).g((io.requery.query.f) ServantEntity.ID.bY(str)).get().value();
        axp.bo(kb).blockingGet();
        List ve = ib.d(kc(str)).d(new jr() { // from class: com.mimikko.servant.utils.-$$Lambda$g$2bM5FRtkRmlN2hDm3zCYc6CFeik
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = g.a(str, language, (ServantActionEntity) obj);
                return a;
            }
        }).ve();
        bgl.i(TAG, " loadServantData actions: " + ve);
        if (ve != null && !ve.isEmpty()) {
            bgl.d(TAG, " loadServantData action exist ");
            ((brd) axp.aj(ServantActionEntity.class).g((io.requery.query.f) ServantActionEntity.SERVANT_ID.bY(str)).a((io.requery.query.f) ServantActionEntity.LANGUAGE.bY(language)).a(ServantActionEntity.LEVEL.bY(1)).a(ServantActionEntity.NICKNAME.bY(dkU)).get()).value();
            axp.i(ve).blockingGet();
        }
        return kb;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(String str, String str2, ServantActionEntity servantActionEntity) {
        return servantActionEntity != null && TextUtils.equals(str, servantActionEntity.getServantId()) && TextUtils.equals(str2, servantActionEntity.getLanguage()) && TextUtils.equals(dkU, servantActionEntity.getNickname()) && 1 == servantActionEntity.getLevel();
    }

    public static Observable<Integer> a(@NonNull String str, final String str2, final int i, final String str3) {
        return Observable.just(str).filter(new Predicate() { // from class: com.mimikko.servant.utils.-$$Lambda$g$spXBgGLqDFOskq-M3meprKlYn1A
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean kk;
                kk = g.kk((String) obj);
                return kk;
            }
        }).subscribeOn(AndroidSchedulers.mainThread()).observeOn(Schedulers.io()).map(new Function() { // from class: com.mimikko.servant.utils.-$$Lambda$g$Z1J9E7E1XWqTuGDKo23I-kH57gk
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Integer b;
                b = g.b(str3, str2, i, (String) obj);
                return b;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Integer b(final String str, final String str2, final int i, final String str3) throws Exception {
        bra<v> axp = axp();
        String kf = kf(str3);
        if (!bgw.ii(kf)) {
            return 0;
        }
        List c = com.mimikko.common.utils.g.c(kf, ServantActionEntity.class, true);
        bgl.i(TAG, " addServantActionData nickName : " + str + " actions: " + c);
        if (c == null) {
            return 0;
        }
        List ve = ib.c(c).d(new jr() { // from class: com.mimikko.servant.utils.-$$Lambda$g$CI8XP35ZuaAmpMnbWu-4kB9uTPw
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = g.a(str3, str2, str, i, (ServantActionEntity) obj);
                return a;
            }
        }).ve();
        if (ve == null || ve.isEmpty()) {
            bgl.d(TAG, " addServantActionData results == null || results.isEmpty() ");
            return 0;
        }
        ((brd) axp.aj(ServantActionEntity.class).g((io.requery.query.f) ServantActionEntity.SERVANT_ID.bY(str3)).a((io.requery.query.f) ServantActionEntity.LANGUAGE.bY(str2)).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(i))).a(ServantActionEntity.NICKNAME.bY(str)).get()).value();
        axp.i(ve).blockingGet();
        return Integer.valueOf(ve.size());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(String str, String str2, String str3, int i, ServantActionEntity servantActionEntity) {
        return servantActionEntity != null && TextUtils.equals(str, servantActionEntity.getServantId()) && TextUtils.equals(str2, servantActionEntity.getLanguage()) && TextUtils.equals(str3, servantActionEntity.getNickname()) && i == servantActionEntity.getLevel();
    }

    public static ServantAppearance jZ(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return (ServantAppearance) com.mimikko.common.utils.g.b(kh(str), ServantAppearance.class, true);
    }

    @NonNull
    public static float[] ka(String str) {
        bhr.ix("getServantRestPos");
        ServantEntity kb = kb(str);
        bhr.end("getServantRestPos");
        float[] tr = (kb == null || kb.getViewMatrix() == null) ? null : kb.getViewMatrix().getTr();
        return tr == null ? bep.cOs : tr;
    }

    private static ServantEntity kb(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return (ServantEntity) com.mimikko.common.utils.g.b(kd(str), ServantEntity.class, true);
    }

    @Nullable
    private static List<ServantActionEntity> kc(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return com.mimikko.common.utils.g.c(kf(str), ServantActionEntity.class, true);
    }

    private static String kd(String str) {
        return ki(str) + atp.bKk + "meta.json";
    }

    private static String ke(String str) {
        return ki(str) + atp.bKk + dlk;
    }

    private static String kf(String str) {
        return ki(str) + atp.bKk + dll;
    }

    private static String kg(String str) {
        return ki(str) + atp.bKk + dlm;
    }

    private static String kh(String str) {
        return ki(str) + atp.bKk + dln;
    }

    public static String getPath() {
        return ki(azr());
    }

    public static String ki(String str) {
        return bgw.e(bgw.ga(App.WY()), aub.bOJ, str);
    }

    public static String al(String str, String str2) {
        return bgw.e(ki(str), "skins", str2);
    }

    public static String e(@NonNull String str, @Nullable String str2, @Nullable String str3) {
        ServantAppearance jZ;
        if ((TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3)) && (jZ = jZ(str)) != null && jZ.getColors() != null && jZ.getColors().size() > 0) {
            str2 = jZ.getId();
            str3 = jZ.getColors().get(0).getId();
        }
        return bgw.e(ki(str), "skins", str2, str3, str3 + ".model.json");
    }

    public static String azq() {
        if (azo() != null) {
            return bgw.e(getPath(), azo().getCover());
        }
        return null;
    }

    public static boolean a(String str, ServantAppearance servantAppearance) {
        if (servantAppearance == null) {
            return false;
        }
        String id = servantAppearance.getId();
        File file = new File(al(str, id));
        if (bgp.afV()) {
            try {
                bgl.d(TAG, " checkServantAppearance servanId " + str + " defSkinJson " + com.mimikko.common.utils.a.u(new FileInputStream(new File(kh(str)))));
            } catch (FileNotFoundException e) {
                e.printStackTrace();
            }
        }
        if (!file.exists()) {
            return false;
        }
        String str2 = id + ".hitarea.json";
        String str3 = id + ".moc";
        File file2 = new File(file, str2);
        File file3 = new File(file, str3);
        File file4 = new File(file, id + ".physics.json");
        File file5 = new File(file, "index.json");
        if (!file2.exists() || !file3.exists() || !file4.exists() || !file5.exists()) {
            return false;
        }
        Iterator<ServantColor> it = servantAppearance.getColors().iterator();
        while (it.hasNext()) {
            String id2 = it.next().getId();
            File file6 = new File(file, id2);
            File file7 = new File(file6, id2 + ".model.json");
            File file8 = new File(file6, "textures");
            File file9 = new File(file6, "index.json");
            if (!file6.exists() || !file7.exists() || !file8.exists() || !file9.exists() || file8.listFiles().length <= 0) {
                return false;
            }
        }
        return true;
    }

    public static boolean f(String str, String str2, String str3) {
        if (TextUtils.isEmpty(str2) || TextUtils.isEmpty(str3)) {
            return false;
        }
        File file = new File(al(str, str2));
        if (!file.exists()) {
            return false;
        }
        String str4 = str2 + ".hitarea.json";
        String str5 = str2 + ".moc";
        File file2 = new File(file, str4);
        File file3 = new File(file, str5);
        File file4 = new File(file, str2 + ".physics.json");
        File file5 = new File(file, "index.json");
        if (!file2.exists() || !file3.exists() || !file4.exists() || !file5.exists()) {
            return false;
        }
        File file6 = new File(file, str3);
        File file7 = new File(file6, str3 + ".model.json");
        File file8 = new File(file6, "textures");
        return file6.exists() && file7.exists() && file8.exists() && new File(file6, "index.json").exists() && file8.listFiles().length > 0;
    }

    public static List<ServantProductData> by(List<ServantProduct> list) {
        return ib.c(list).j(new is() { // from class: com.mimikko.servant.utils.-$$Lambda$g$Diw8a3yj8As4_8_ecT0C2j7lPz8
            @Override // def.is
            public final Object apply(Object obj) {
                ServantProductData[] b;
                b = g.b((ServantProduct) obj);
                return b;
            }
        }).d(new jr() { // from class: com.mimikko.servant.utils.-$$Lambda$g$uuAZPbs-HtnXIF6VJNf53X6j0SE
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean b;
                b = g.b((ServantProductData[]) obj);
                return b;
            }
        }).k($$Lambda$RQrYoo5d5nNovwUUXHSxXOjI5Vo.INSTANCE).ve();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ ServantProductData[] b(ServantProduct servantProduct) {
        return (ServantProductData[]) new com.google.gson.e().e(servantProduct.getDataJson(), ServantProductData[].class);
    }

    public static List<ServantProductData> bz(List<ServantProduct> list) {
        return ib.c(list).j(new is() { // from class: com.mimikko.servant.utils.-$$Lambda$g$ImXKYL2clGTv7pCjugbgnCPxoSk
            @Override // def.is
            public final Object apply(Object obj) {
                ServantProductData[] a;
                a = g.a((ServantProduct) obj);
                return a;
            }
        }).d(new jr() { // from class: com.mimikko.servant.utils.-$$Lambda$g$jaew1J1tQVNGjHThh1NFhzuqMdQ
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = g.a((ServantProductData[]) obj);
                return a;
            }
        }).k($$Lambda$RQrYoo5d5nNovwUUXHSxXOjI5Vo.INSTANCE).d(new jr() { // from class: com.mimikko.servant.utils.-$$Lambda$g$pOA35ZdhcP1wRFi7uZIVhe-tdBI
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean e;
                e = g.e((ServantProductData) obj);
                return e;
            }
        }).ve();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ ServantProductData[] a(ServantProduct servantProduct) {
        return (ServantProductData[]) new com.google.gson.e().e(servantProduct.getDataJson(), ServantProductData[].class);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean e(ServantProductData servantProductData) {
        return servantProductData.getType() == 2 || servantProductData.getType() == 0;
    }

    public static void b(ServantEntity servantEntity) {
        dlr = servantEntity;
    }

    public static Observable<Boolean> a(final String str, final PackageInfo packageInfo) {
        return Observable.just(packageInfo.getVerify()).map(new Function() { // from class: com.mimikko.servant.utils.-$$Lambda$g$1wGoPGyKoYWWcr781d0dBHIChiE
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Map a;
                a = g.a((PackageVerify) obj);
                return a;
            }
        }).map(new Function() { // from class: com.mimikko.servant.utils.-$$Lambda$g$SGb9tD7hqFjPYBNf7BSpvuBp2gQ
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Boolean a;
                a = g.a(str, packageInfo, (Map) obj);
                return a;
            }
        }).subscribeOn(Schedulers.io()).unsubscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Map a(PackageVerify packageVerify) throws Exception {
        HashMap hashMap = new HashMap();
        if (packageVerify.getVoices() != null) {
            hashMap.putAll(packageVerify.getVoices());
        }
        if (packageVerify.getMotions() != null) {
            hashMap.putAll(packageVerify.getMotions());
        }
        if (packageVerify.getMouths() != null) {
            hashMap.putAll(packageVerify.getMouths());
        }
        return hashMap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Boolean a(String str, PackageInfo packageInfo, Map map) throws Exception {
        return Boolean.valueOf(a((Map<String, String>) map, str, packageInfo.getLanguage(), packageInfo.getLevel()));
    }

    public static boolean a(Map<String, String> map, String str, String str2, int i) {
        String ki = ki(str);
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (!new File(ki, entry.getKey()).exists()) {
                bgl.d(TAG, "checkFileList file is not exist lan=" + str2 + ", level=" + i + ", entry=" + entry);
                return false;
            }
        }
        return true;
    }

    public static ServantOrder a(ServantAction servantAction, int i, int i2, String str) {
        ServantOrder servantOrder = new ServantOrder(TextUtils.isEmpty(servantAction.getSoundPath()) ? "" : bgw.e(getPath(), servantAction.getSoundPath()), TextUtils.isEmpty(servantAction.getMotionPath()) ? "" : bgw.e(getPath(), servantAction.getMotionPath()), servantAction.getFadeInMsec(), servantAction.getFadeOutMsec(), servantAction.getDurMsec(), i, i2, str, servantAction.getDoc(), azr());
        servantOrder.setSoundExist(bgw.ih(servantOrder.getSoundPath()));
        servantOrder.setActionId(servantAction.getId().longValue());
        return servantOrder;
    }

    public static void doOrder(Context context, String str, int i, boolean z, @Nullable String str2) {
        try {
            Intent intent = new Intent();
            intent.setAction(dkZ);
            intent.putExtra(dla, new ServantOrderSrc(str, i, z, str2));
            k(context, intent);
        } catch (SecurityException e) {
            e.printStackTrace();
        }
    }

    public static void d(Context context, long j) {
        try {
            Intent intent = new Intent();
            intent.setAction(cLy);
            intent.putExtra(dli, j);
            k(context, intent);
        } catch (SecurityException e) {
            e.printStackTrace();
        }
    }

    public static boolean k(Context context, Intent intent) {
        intent.setClass(context, ServantControllerService.class);
        try {
            context.startService(intent);
            return true;
        } catch (Exception unused) {
            LocalBroadcastManager.getInstance(context).sendBroadcast(intent);
            bgl.e(TAG, "startServantService error, than sendBroadcast");
            return true;
        }
    }

    public static boolean a(Context context, ServantAppearance servantAppearance) {
        if (servantAppearance == null || servantAppearance.getColors().size() == 0) {
            return false;
        }
        if (servantAppearance.getId().equals(bjo.gH(context).cd(bep.cNu).get()) || !bgw.ii(e(com.mimikko.mimikkoui.servant_library.utils.b.fy(context), servantAppearance.getId(), servantAppearance.getColors().get(0).getId()))) {
            return false;
        }
        a(servantAppearance, servantAppearance.getColors().get(0));
        Intent intent = new Intent();
        intent.setAction(dle);
        intent.putExtra(dlg, servantAppearance);
        intent.putExtra("color", servantAppearance.getColors().get(0));
        return k(context, intent);
    }

    public static boolean a(Context context, ServantAppearance servantAppearance, ServantColor servantColor) {
        if (!bgw.ii(e(com.mimikko.mimikkoui.servant_library.utils.b.fy(context), servantAppearance.getId(), servantColor.getId()))) {
            return false;
        }
        a(servantAppearance, servantColor);
        Intent intent = new Intent();
        intent.setAction(dle);
        intent.putExtra(dlg, servantAppearance);
        intent.putExtra("color", servantColor);
        k(context, intent);
        return true;
    }

    private static void a(ServantAppearance servantAppearance, ServantColor servantColor) {
        axF().setAppearanceId(servantAppearance.getId());
        axF().setAppearanceName(servantAppearance.getDisplayName());
        axF().setColorId(servantColor.getId());
        axF().setColorName(servantColor.getDisplayName());
    }

    public static void he(Context context) {
        Intent intent = new Intent();
        intent.setAction(dld);
        k(context, intent);
    }

    public static boolean hf(Context context) {
        TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
        if (telephonyManager == null) {
            return false;
        }
        return 2 == telephonyManager.getCallState() || 1 == telephonyManager.getCallState();
    }

    public static void a(String str, IInitCallBack iInitCallBack) {
        ServantInitUtils.ayS().a(str, false, iInitCallBack);
    }

    public static boolean a(Context context, String str, @NonNull ServantLocalInfo servantLocalInfo) {
        dlr = null;
        String appearanceId = servantLocalInfo.getAppearanceId();
        String colorId = servantLocalInfo.getColorId();
        String appearanceDisplayName = servantLocalInfo.getAppearanceDisplayName();
        String colorName = servantLocalInfo.getColorName();
        bgl.d(TAG, " changeServant servantId " + str + " , appearanceId " + appearanceId + " ,colorId " + colorId + " , appearanceName " + appearanceDisplayName + " ,colorName " + colorName);
        if (!f(str, appearanceId, colorId)) {
            ServantAppearance jZ = jZ(str);
            try {
                bgl.d(TAG, " appearance : " + jZ.toString() + " skin Default : " + com.mimikko.common.utils.a.u(new FileInputStream(new File(kh(str)))));
            } catch (Exception e) {
                e.printStackTrace();
            }
            if (jZ == null || jZ.getColors() == null || jZ.getColors().size() < 1) {
                bgl.d(TAG, "changeServant: no default Appearance");
                return false;
            }
            ServantColor servantColor = jZ.getColors().get(0);
            String id = jZ.getId();
            String displayName = jZ.getDisplayName();
            String id2 = servantColor.getId();
            appearanceDisplayName = displayName;
            appearanceId = id;
            colorName = servantColor.getDisplayName();
            colorId = id2;
        }
        setServantId(str);
        axF().setAppearanceId(appearanceId);
        axF().setAppearanceName(appearanceDisplayName);
        axF().setColorId(colorId);
        axF().setColorName(colorName);
        axF().b(Language.from(TextUtils.isEmpty(servantLocalInfo.getLan()) ? azo().getLanguage() : servantLocalInfo.getLan()));
        axF().setServantLevel(Math.max(servantLocalInfo.getLevel(), 1));
        axF().jT(TextUtils.isEmpty(servantLocalInfo.getNickName()) ? dkU : servantLocalInfo.getNickName());
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIs, str);
        Intent intent = new Intent();
        intent.setAction(dlf);
        k(context, intent);
        return true;
    }

    public static String azr() {
        return com.mimikko.mimikkoui.servant_library.utils.b.fy(sContext);
    }

    public static void setServantId(String str) {
        f.ayX().setServantId(str);
    }

    @NonNull
    public static void azs() {
        ServantLocalInfo kj = kj(azr());
        kj.setAppearanceId(axF().getAppearanceId());
        kj.setAppearanceDisplayName(axF().getAppearanceName());
        kj.setColorId(axF().getColorId());
        kj.setColorName(axF().getColorName());
        kj.setLan(axF().azc().getTag());
        kj.setLevel(axF().getServantLevel());
        kj.setNickName(axF().azd());
        axF().a(kj);
    }

    public static void b(ServantLocalInfo servantLocalInfo) {
        axF().a(servantLocalInfo);
    }

    public static ServantLocalInfo kj(String str) {
        ServantLocalInfo jV = axF().jV(str);
        if (jV == null) {
            jV = new ServantLocalInfo();
            ServantEntity jX = jX(str);
            if (jX != null) {
                jV.setLan(jX.getLanguage());
            }
            jZ(str);
            jV.setNickName(dkU);
        }
        jV.setId(str);
        return jV;
    }

    public static void azm() {
        axF().azm();
    }

    public static boolean jW(String str) {
        return axF().jW(str);
    }

    public static boolean a(Context context, ServantOrder servantOrder) {
        if (servantOrder == null || context == null) {
            return false;
        }
        bgl.d(TAG, "playSound action=" + servantOrder.getActionName() + ", isFileExist=" + bgw.ih(servantOrder.getSoundPath()));
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIr, servantOrder);
        if (!servantOrder.isNeedPlaySound()) {
            return false;
        }
        ble.playSound(context, new MediaInfo(servantOrder.getSoundPath(), servantOrder.getStreamType()));
        return true;
    }

    private static HashMap<String, String> hg(@NonNull Context context) {
        if (dlq == null) {
            dlq = new HashMap<>();
            Type fb = new zx<HashMap<String, String>>() { // from class: com.mimikko.servant.utils.g.1
            }.fb();
            try {
                HashMap hashMap = (HashMap) new com.google.gson.e().c(bgw.I(context, b.m.skin_hash), fb);
                if (hashMap != null) {
                    dlq.putAll(hashMap);
                }
            } catch (Exception e) {
                bgl.e(TAG, "ensureSkinHashMap local error", e);
            }
            String string = com.mimikko.mimikkoui.servant_library.utils.b.fw(context).getString(dlp, null);
            if (!TextUtils.isEmpty(string)) {
                try {
                    HashMap hashMap2 = (HashMap) new com.google.gson.e().c(string, fb);
                    if (hashMap2 != null) {
                        dlq.putAll(hashMap2);
                    }
                } catch (Exception unused) {
                    bgl.e(TAG, "ensureSkinHashMap skinHash=" + string);
                }
            }
            bgl.d(TAG, "ensureSkinHashMap sSkinHashMap=" + dlq);
        }
        return dlq;
    }

    public static boolean k(@NonNull Context context, @NonNull String str, String str2) {
        String str3 = hg(context).get(str);
        if (TextUtils.isEmpty(str2)) {
            return true;
        }
        boolean equals = TextUtils.equals(str2, str3);
        if (!equals) {
            bgl.e(TAG, "checkSkinHash not matched id = " + str + ", localmd5=" + str3 + ", target.md5=" + str2);
        }
        return equals;
    }

    public static void l(@NonNull Context context, @NonNull String str, String str2) {
        bgl.d(TAG, "putSkinHashMap id=" + str + ", md5=" + str2);
        HashMap<String, String> hg = hg(context);
        hg.put(str, str2);
        com.mimikko.mimikkoui.servant_library.utils.b.fw(context).edit().putString(dlp, new com.google.gson.e().W(hg)).apply();
    }
}
