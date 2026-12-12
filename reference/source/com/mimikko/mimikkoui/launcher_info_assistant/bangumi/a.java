package com.mimikko.mimikkoui.launcher_info_assistant.bangumi;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.util.Log;
import android.widget.ListView;
import com.mimikko.common.utils.b;
import com.mimikko.mimikkoui.launcher_info_assistant.bangumi.model.BanTabModel;
import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import com.mimikko.mimikkoui.schedule_library.enums.ScheduleType;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.mimikkoui.share_service.IResultCallback;
import com.mimikko.mimikkoui.share_service.IShareService;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.atg;
import def.atr;
import def.atx;
import def.bak;
import def.bfz;
import def.bgp;
import def.bgt;
import def.bhe;
import def.bhj;
import def.bho;
import def.bhr;
import def.bht;
import def.bja;
import def.bjm;
import def.bjo;
import def.brc;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.BiFunction;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.schedulers.Schedulers;
import io.requery.meta.n;
import io.requery.query.au;
import io.requery.query.f;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/* compiled from: BangumiUtils.java */
/* loaded from: classes2.dex */
public class a {
    private static final String TAG = "BangumiUtils";
    public static final int cuU = 111;
    public static final int cuV = 1;
    public static final int cuW = 2;
    public static final String cuX = "key_bgm_search_history";
    public static final String cuY = "key_bgm_local_followed_ids";
    public static final String cuZ = "bangumi_";
    public static final String cva = "mybangumi_";
    public static final int[] cvb = {bak.h.ui_share_bangumi_1, bak.h.ui_share_bangumi_2, bak.h.ui_share_bangumi_3};
    public static final int[] cvc = {bak.h.ui_share_ban_followed_1, bak.h.ui_share_ban_followed_2, bak.h.ui_share_ban_followed_3};
    private static HashMap<String, String> cvd = new HashMap<>();
    public static final int cve = 0;
    public static final int[] cvf;
    public static final Set<String> cvg;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Object b(atx atxVar, CharSequence charSequence) {
        return atxVar;
    }

    static {
        cvd.put("bilibili", "tv.danmaku.bili");
        cvd.put("爱奇艺", "com.qiyi.video");
        cvd.put("优酷", "com.youku.phone");
        cvd.put("芒果TV", "com.hunantv.imgo.activity");
        cvd.put("腾讯", "com.tencent.qqlive");
        cvf = new int[]{2, 3, 4, 5, 6, 7, 1};
        cvg = new HashSet();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x001e, code lost:
    
        if (r5.equals("bilibili") != false) goto L21;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void h(@NonNull Context context, @NonNull String str, @NonNull String str2) {
        char c = 0;
        Boolean bool = false;
        switch (str.hashCode()) {
            case 664927:
                if (str.equals("优酷")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 1063409:
                if (str.equals("腾讯")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 28834820:
                if (str.equals("爱奇艺")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 887268872:
                break;
            case 1021286220:
                if (str.equals("芒果TV")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                if (bgp.S(context, cvd.get("bilibili")) && !TextUtils.isEmpty(str2)) {
                    i(context, cvd.get("bilibili"), str2);
                    bool = true;
                    break;
                }
                break;
            case 1:
                if (bgp.S(context, cvd.get("爱奇艺"))) {
                    d(context, cvd.get("爱奇艺"), "com.qiyi.video.WelcomeActivity", str);
                    bool = true;
                    break;
                }
                break;
            case 2:
                if (bgp.S(context, cvd.get("优酷")) && !TextUtils.isEmpty(str2)) {
                    i(context, cvd.get("优酷"), str2);
                    bool = true;
                    break;
                }
                break;
            case 3:
                if (bgp.S(context, cvd.get("芒果TV"))) {
                    d(context, cvd.get("芒果TV"), "com.hunantv.imgo.activity.MainActivity", str);
                    bool = true;
                    break;
                }
                break;
            case 4:
                if (bgp.S(context, cvd.get("腾讯"))) {
                    d(context, cvd.get("腾讯"), "com.tencent.qqlive.ona.activity.WelcomeActivity", str);
                    bool = true;
                    break;
                }
                break;
            default:
                j(context, Uri.parse(str2));
                bool = true;
                break;
        }
        if (bool.booleanValue()) {
            return;
        }
        j(context, Uri.parse(str2));
    }

    private static void d(@NonNull Context context, String str, String str2, String str3) {
        bjm.d(TAG, "startIntentWithClassName packageName=" + str + ", className=" + str2);
        try {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setClassName(str, str2);
            intent.addFlags(CommonNetImpl.FLAG_AUTH);
            context.startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException unused) {
            j(context, Uri.parse(str3));
        }
    }

    private static void j(@NonNull Context context, Uri uri) {
        bjm.d(TAG, "startIntentWithData data=" + uri);
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(uri);
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        b.g(context, intent);
    }

    private static void i(@NonNull Context context, String str, String str2) {
        bjm.d(TAG, "startIntentWithPackageAndData packageName=" + str + ", url=" + str2);
        try {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setPackage(str);
            intent.setData(Uri.parse(str2));
            intent.addFlags(CommonNetImpl.FLAG_AUTH);
            context.startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException unused) {
            j(context, Uri.parse(str2));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static List<String> eH(@NonNull Context context) {
        bhr.ix("BangumiUtilsgetFollowedBangumiIds");
        List<String> list = (List) ((brc) ScheduleUtils.getScheduleDataStore(context).a(ScheduleEntity.TYPE_EXTRA).g((f) ScheduleEntity.TYPE_EXTRA.aHQ()).a((f) ScheduleEntity.TYPE.bY(ScheduleType.BAN)).get()).aJl().map(new Function() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$ez14bvRW3_zTwYJUVvO465PgKfE
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                String a;
                a = a.a((au) obj);
                return a;
            }
        }).toList().blockingGet();
        Set<String> eI = eI(context);
        if (eI != null && !eI.isEmpty()) {
            if (list == null) {
                list = new ArrayList<>();
            }
            list.addAll(eI);
        }
        bhr.end("BangumiUtilsgetFollowedBangumiIds");
        return list;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String a(au auVar) throws Exception {
        return (String) auVar.get(0);
    }

    public static Set<String> eI(@NonNull Context context) {
        SharedPreferences gI = bjo.gI(context);
        if (gI == null) {
            return cvg;
        }
        Set<String> stringSet = gI.getStringSet(cuY, cvg);
        return stringSet == null ? cvg : stringSet;
    }

    public static boolean G(@NonNull Context context, @NonNull String str) {
        SharedPreferences gI = bjo.gI(context);
        Set<String> stringSet = gI.getStringSet(cuY, cvg);
        Set<String> set = cvg;
        set.clear();
        if (stringSet != null && !stringSet.isEmpty()) {
            set.addAll(stringSet);
        }
        if (set.contains(str)) {
            return false;
        }
        set.add(str);
        bjm.d(TAG, "addLocalBgmFollowed banId=" + str);
        gI.edit().putStringSet(cuY, set).apply();
        return true;
    }

    @NonNull
    public static List<String> g(@NonNull Context context, @NonNull List<String> list) {
        SharedPreferences gI = bjo.gI(context);
        Set<String> stringSet = gI.getStringSet(cuY, cvg);
        Set<String> set = cvg;
        set.clear();
        if (stringSet != null && !stringSet.isEmpty()) {
            set.addAll(stringSet);
        }
        ArrayList arrayList = new ArrayList();
        for (String str : list) {
            if (set.contains(str)) {
                set.remove(str);
                arrayList.add(str);
            }
        }
        if (!arrayList.isEmpty()) {
            bjm.d(TAG, "removeLocalBanIds removedIds=" + arrayList);
            gI.edit().putStringSet(cuY, set).apply();
        }
        return arrayList;
    }

    public static List<BanTabModel> eJ(Context context) {
        ArrayList arrayList = new ArrayList(8);
        String[] stringArray = context.getResources().getStringArray(bak.c.tab_title_week);
        for (int i = 0; i < stringArray.length; i++) {
            String str = stringArray[i];
            BanTabModel banTabModel = new BanTabModel();
            banTabModel.title = str;
            banTabModel.weekDay = cvf[i];
            arrayList.add(banTabModel);
        }
        return arrayList;
    }

    public static int amM() {
        int i = Calendar.getInstance().get(7);
        for (int i2 = 0; i2 < cvf.length; i2++) {
            if (cvf[i2] == i) {
                return i2;
            }
        }
        return 0;
    }

    @NonNull
    public static List<String> eK(@NonNull Context context) {
        Set<String> stringSet = bjo.gI(context).getStringSet(cuX, Collections.EMPTY_SET);
        if (stringSet.isEmpty()) {
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList(stringSet);
        Collections.sort(arrayList);
        return (List) Observable.fromIterable(arrayList).filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$jdhaqnGCGuUuMdtKwSmKY17jJkc
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean gE;
                gE = a.gE((String) obj);
                return gE;
            }
        }).map(new Function() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$LjvXvw0CAfztE9SHQWyN5uFudtY
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                String gD;
                gD = a.gD((String) obj);
                return gD;
            }
        }).toList().blockingGet();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean gE(String str) throws Exception {
        return !TextUtils.isEmpty(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String gD(String str) throws Exception {
        int indexOf = str.indexOf(95);
        return indexOf > 0 ? str.substring(indexOf + 1) : str;
    }

    public static void h(@NonNull Context context, @NonNull List<String> list) {
        SharedPreferences gI = bjo.gI(context);
        if (list.isEmpty()) {
            gI.edit().remove(cuX).apply();
        } else {
            gI.edit().putStringSet(cuX, (HashSet) Observable.zip(Observable.fromIterable(list), Observable.range(0, list.size()), new BiFunction() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$D_22lU5tZdPOefeGu_Jts2PcdzY
                @Override // io.reactivex.functions.BiFunction
                public final Object apply(Object obj, Object obj2) {
                    String c;
                    c = a.c((String) obj, (Integer) obj2);
                    return c;
                }
            }).toList().map(new Function() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    return new HashSet((List) obj);
                }
            }).blockingGet()).apply();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String c(String str, Integer num) throws Exception {
        return String.valueOf(num) + "_" + str;
    }

    public static void a(@NonNull final Activity activity, final String str, String str2, final int[] iArr, @NonNull List<com.mimikko.common.bean.a> list) {
        if (!list.isEmpty()) {
            ArrayList arrayList = new ArrayList();
            int skinThemeColor = bja.auY().getSkinThemeColor();
            for (com.mimikko.common.bean.a aVar : list) {
                final atx atxVar = new atx(activity, skinThemeColor, aVar.Xv());
                atxVar.aB(activity.getResources().getDimensionPixelSize(bak.g.ban_tag_min_size));
                arrayList.add(bho.a("# #" + aVar.getTitle(), new bho.a() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$LhuzWiLoMPCE6N0Ed12MBxOL-ME
                    @Override // def.bho.a
                    public final Object createSpan(CharSequence charSequence) {
                        Object b;
                        b = a.b(atx.this, charSequence);
                        return b;
                    }
                }));
            }
            final com.tbruyelle.rxpermissions2.b bVar = new com.tbruyelle.rxpermissions2.b(activity);
            new bfz.a(activity).l(str).a(arrayList, (DialogInterface.OnClickListener) null).nQ(bgt.dip2px(activity, 350.0f)).a(bak.o.app_share, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    a.a(com.tbruyelle.rxpermissions2.b.this, activity, str, iArr, dialogInterface, i);
                }
            }).b(bak.o.cancel, (DialogInterface.OnClickListener) null).atM().show();
            return;
        }
        bht.a(activity, "没有数据是无法分享的哟~");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(com.tbruyelle.rxpermissions2.b bVar, final Activity activity, final String str, final int[] iArr, DialogInterface dialogInterface, int i) {
        final ListView listView = ((bfz) dialogInterface).getListView();
        Observable.just(dialogInterface).compose(bVar.o("android.permission.WRITE_EXTERNAL_STORAGE")).filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$JXU-O6b8Coi6vovphCdGIxh_mGY
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean booleanValue;
                booleanValue = ((Boolean) obj).booleanValue();
                return booleanValue;
            }
        }).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$VgzDHvLY2hu4GK7IDk_7GYUft-Q
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                a.a(listView, activity, str, iArr, (Boolean) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(ListView listView, Activity activity, String str, int[] iArr, Boolean bool) throws Exception {
        String str2;
        listView.buildDrawingCache();
        if (activity.getResources().getString(bak.o.has_followed_bangumi).equals(str)) {
            str2 = cva + getDate();
        } else {
            str2 = cuZ + getDate();
        }
        a(activity, listView.getDrawingCache(), new Rect(0, 50, 0, 60), 300, iArr, str2);
    }

    private static void a(final Activity activity, Bitmap bitmap, Rect rect, int i, int[] iArr, String str) {
        IShareService iShareService = (IShareService) bhj.ac(IShareService.class);
        if (iShareService == null) {
            Log.d("generateShareImage", "can't find the service");
        } else {
            iShareService.generateShareImage(activity, Bitmap.createBitmap(bitmap), rect, i, str, iArr, new IResultCallback() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$X-OsEw1pA3f6XzlaBSnSvan4-1k
                @Override // com.mimikko.mimikkoui.share_service.IResultCallback
                public final void onResult(String str2) {
                    a.h(activity, str2);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void h(Activity activity, String str) {
        atr.XL().eA("/share/main").Q("imagePath", str).o(activity, atg.bIG);
    }

    private static String getDate() {
        return new SimpleDateFormat("yyyyMMdd").format(new Date());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"CheckResult"})
    public static void a(@NonNull Context context, @NonNull List<String> list, @NonNull Consumer<List<String>> consumer) {
        final Context applicationContext = context.getApplicationContext();
        Observable.concat(((brc) ScheduleUtils.getScheduleDataStore(context).a(ScheduleEntity.class, new n[0]).g(ScheduleEntity.TYPE_EXTRA.g(list)).a(ScheduleEntity.TYPE.bY(ScheduleType.BAN)).get()).aJl().filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$a$1ExJ33KINexZ93aWHGdUay28sUs
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean a;
                a = a.a(applicationContext, (ScheduleEntity) obj);
                return a;
            }
        }).filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                return bhe.nonNull((ScheduleEntity) obj);
            }
        }).map(new Function() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                return ((ScheduleEntity) obj).getTypeExtra();
            }
        }).filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$BoLSKQ_RYyhOIso4sKifH0gX4_A
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                return bhe.nonNull((String) obj);
            }
        }), Observable.fromIterable(g(context, list))).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).toList(4).subscribe(consumer, new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.bangumi.-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ((Throwable) obj).printStackTrace();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(Context context, ScheduleEntity scheduleEntity) throws Exception {
        return ScheduleUtils.removeAlarmBySchedule(context, ScheduleUtils.getScheduleDataStore(context), scheduleEntity);
    }
}
