/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axw
 * 原始类名 : ServantBallProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/axw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.content.res.TypedArray;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.airbnb.lottie.LottieAnimationView;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.float_ball.f;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: ServantBallProxy.java */
/* loaded from: classes.dex */
public class ServantBallProxy extends BaseFloatBallProxy {
    private static final String TAG = "ServantBallProxy";
    public static final int chc = f.h.ic_float_ball_servant_normal_38dp;
    public static final int chd = f.h.ic_float_ball_servant_sleep_38dp;
    public static final String che = "idle.json";
    public static final String chf = "sleep.json";
    public static final String chg = "com.mimikko.mimikkoui.SERVANT_PAGE";
    public static final String chh = "com.mimikko.servant.function.servant.ServantPageActivity";
    public static final String chi = "#lottie/";
    public static final String chj = "lottie/";
    public static final String chk = "mmn/";
    public static final String chl = "nml/";
    public static final boolean chm = true;
    private LottieAnimationView chn;
    private ArrayMap<String, Object> cho;
    private Object chp;
    private String chq;
    private final Runnable chr;

    @Override // com.mimikko.mimikkoui.float_ball.e
    public int getType() {
        return 0;
    }

    public axw(@NonNull Context context) {
        super(context);
        this.cho = new ArrayMap<>(32);
        this.chq = "lottie/mmn/";
        this.chr = new Runnable() { // from class: def.axw.1
            @Override // java.lang.Runnable
            public void run() {
                if (axw.this.chn == null) {
                    return;
                }
                axw.this.aA(!com.mimikko.mimikkoui.servant_library.utils.d.asF() ? axw.che : axw.chf);
            }
        };
        ef(context);
        gc(com.mimikko.mimikkoui.servant_library.utils.b.fy(context));
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void onClick() {
        bgl.d(TAG, "onClick");
        Intent intent = new Intent(chg);
        intent.setClassName(this.mContext.getPackageName(), chh);
        intent.setFlags(CommonNetImpl.FLAG_AUTH);
        com.mimikko.common.utils.b.h(this.mContext, intent);
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    @NonNull
    public View i(@NonNull ViewGroup viewGroup) {
        this.chn = (LottieAnimationView) LayoutInflater.from(viewGroup.getContext()).inflate(f.l.layout_servant_ball_view, viewGroup, false);
        this.chr.run();
        return this.chn;
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agT() {
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agU() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    private void ef(@NonNull Context context) {
        bhr.ix("loadActionIconMap");
        TypedArray obtainTypedArray = context.getResources().obtainTypedArray(f.c.float_ball_servant_action_icons);
        int length = obtainTypedArray.length();
        TypedValue typedValue = new TypedValue();
        Object obj = null;
        for (int i = 0; i < length; i++) {
            obtainTypedArray.getValue(i, typedValue);
            bgl.d(TAG, "loadActionIconMap , index=" + i + ", id=" + typedValue.resourceId + ", string=" + ((Object) typedValue.string));
            int i2 = typedValue.resourceId;
            if (i2 != 0) {
                obj = Integer.valueOf(i2);
            } else if (typedValue.string != null && typedValue.string.toString().startsWith(chi)) {
                obj = typedValue.string.toString().replace(chi, "");
            } else if (obj != null && !TextUtils.isEmpty(typedValue.string)) {
                if (this.cho.containsKey(typedValue.string.toString())) {
                    bgl.d(TAG, "loadActionIconMap had string=" + ((Object) typedValue.string));
                } else {
                    this.cho.put(typedValue.string.toString(), obj);
                }
            }
        }
        obtainTypedArray.recycle();
        bhr.end("loadActionIconMap");
        bgl.d(TAG, "loadActionIconMap map=" + this.cho);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIr, XW = EventThread.MAIN_THREAD)
    public void b(ServantOrder servantOrder) {
        if (servantOrder == null) {
            return;
        }
        String actionName = servantOrder.getActionName();
        Object obj = this.cho.get(actionName);
        bgl.d(TAG, "onReceiveSound actionName=" + actionName + ", resId=" + obj);
        aA(obj);
        if (obj != null) {
            bhp.G(this.chr);
            bhp.d(this.chr, servantOrder.getDurMsec() + 20);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aA(Object obj) {
        b(obj, false);
    }

    private void b(Object obj, boolean z) {
        if ((obj == null || this.chn == null || bhe.equals(this.chp, obj)) && !z) {
            if (obj == null) {
                bgl.e(TAG, "changeEmotion not found resId");
                return;
            }
            return;
        }
        bgl.d(TAG, " changeEmotion mMotionRes = " + this.chp + " resId = " + obj);
        if (obj instanceof Integer) {
            this.chn.setImageResource(((Integer) obj).intValue());
        } else {
            bhr.ix("Lottie#LoadComposition");
            com.airbnb.lottie.g.l(this.mContext, this.chq + String.valueOf(obj)).a(new com.airbnb.lottie.j() { // from class: def.-$$Lambda$axw$SOy_0_61tumdpGCZXRaMKMVfKfc
                @Override // com.airbnb.lottie.j
                public final void onResult(Object obj2) {
                    axw.this.f((com.airbnb.lottie.f) obj2);
                }
            });
        }
        this.chp = obj;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(com.airbnb.lottie.f fVar) {
        bhr.end("Lottie#LoadComposition");
        this.chn.setRepeatCount(-1);
        this.chn.o(true);
        this.chn.setComposition(fVar);
        this.chn.bd();
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIs, XW = EventThread.MAIN_THREAD)
    public void gc(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (TextUtils.equals(str, bep.cNg)) {
            this.chq = "lottie/nml/";
        } else {
            this.chq = "lottie/mmn/";
        }
        if (this.chn == null || !this.chn.isAnimating()) {
            return;
        }
        b(this.chp, true);
    }
}
