package com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.util.SparseArray;
import com.mimikko.common.utils.g;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.beans.GreetingModel;
import def.bak;
import def.bjm;
import def.bjo;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/* compiled from: GreetingHelper.java */
/* loaded from: classes2.dex */
public class a {
    private static final String TAG = "GreetingHelper";
    private static final String cxe = "midnightkey";
    private static final String cxf = "earlymorningkey";
    private static final String cxg = "morningKey";
    private static final String cxh = "middaykey";
    private static final String cxi = "afternoonkey";
    private static final String cxj = "duskkey";
    private static final String cxk = "eveningkey";
    public static final String cxl = "day_key";
    private static final int cxm = 0;
    private static final int cxn = 1;
    private static final int cxo = 2;
    private static final int cxp = 3;
    private static final int cxq = 4;
    private static final int cxr = 5;
    private static final int cxs = 6;
    private ArrayList<GreetingModel> cxt = new ArrayList<>(7);
    private SparseArray<String> cxu = new SparseArray<>(7);
    private Context mContext;

    public a(@NonNull Context context) {
        this.mContext = context.getApplicationContext();
        this.cxu.put(0, cxe);
        this.cxu.put(1, cxf);
        this.cxu.put(2, cxg);
        this.cxu.put(3, cxh);
        this.cxu.put(4, cxi);
        this.cxu.put(5, cxj);
        this.cxu.put(6, cxk);
    }

    @SuppressLint({"CheckResult"})
    public void B(final Runnable runnable) {
        final Context applicationContext = this.mContext.getApplicationContext();
        Observable.just(Integer.valueOf(bak.n.greeting)).map(new Function() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$a$elCEI_X6chLmNt1lWfWFFOWg3XY
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                List a;
                a = a.a(applicationContext, (Integer) obj);
                return a;
            }
        }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$a$54RS-pxtPZ42EaZNVJ3Rk3S8pNw
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                a.this.a(runnable, (List) obj);
            }
        }, new Consumer() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$a$spcLq4sgulQOLKI7jnr_RCwaUTc
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bjm.e(a.TAG, (Throwable) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ List a(Context context, Integer num) throws Exception {
        return g.b(context, num.intValue(), GreetingModel.class);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Runnable runnable, List list) throws Exception {
        this.cxt.clear();
        this.cxt.addAll(list);
        if (runnable != null) {
            runnable.run();
        }
    }

    public GreetingModel mb(final int i) {
        if (this.cxt.isEmpty()) {
            return null;
        }
        GreetingModel greetingModel = (GreetingModel) Observable.fromIterable(this.cxt).filter(new Predicate() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.-$$Lambda$a$cmrUBaCGTp4DmBTIubKQYMl1dDM
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean a;
                a = a.a(i, (GreetingModel) obj);
                return a;
            }
        }).blockingFirst(null);
        if (greetingModel != null) {
            return greetingModel;
        }
        bjm.e(TAG, "findGreetingString not find greetingModel hour=" + i);
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(int i, GreetingModel greetingModel) throws Exception {
        return greetingModel.getStartTime() < greetingModel.getEndTime() ? i >= greetingModel.getStartTime() && i < greetingModel.getEndTime() : i >= greetingModel.getStartTime() || i < greetingModel.getEndTime();
    }

    public String a(@NonNull GreetingModel greetingModel) {
        int nextInt;
        int mc = mc(greetingModel.getType());
        List<String> content = greetingModel.getContent();
        if (content.isEmpty()) {
            return null;
        }
        if (content.size() == 1) {
            return content.get(0);
        }
        Random random = new Random();
        do {
            nextInt = random.nextInt(greetingModel.getContent().size());
        } while (nextInt == mc);
        int size = nextInt % content.size();
        bB(greetingModel.getType(), size);
        return content.get(size);
    }

    private SharedPreferences anQ() {
        return bjo.gI(this.mContext);
    }

    public int mc(int i) {
        String str = this.cxu.get(i);
        if (TextUtils.isEmpty(str)) {
            bjm.e(TAG, "getTypeIndex not corret type=" + str);
            return -1;
        }
        return anQ().getInt(str, 0);
    }

    private void bB(int i, int i2) {
        String str = this.cxu.get(i);
        if (TextUtils.isEmpty(str)) {
            bjm.e(TAG, "putTypeIndex not corret type=" + str);
            return;
        }
        anQ().edit().putInt(str, i2).apply();
    }
}
