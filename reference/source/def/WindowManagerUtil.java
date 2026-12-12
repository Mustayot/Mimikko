/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avz
 * 原始类名 : WindowManagerUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.text.Html;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.Animation;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.desktopresolver.d;

/* compiled from: WindowManagerUtil.java */
/* loaded from: classes3.dex */
public class WindowManagerUtil {
    public static boolean a = false;
    private static avz bUP = null;
    private static avz bUQ = null;
    private static final String r = "def.avz";
    private int E;
    private int F;
    private int G;
    private int I;
    private String J;
    private String K;
    private int T;
    private int bDG;
    private int bFi;
    private int bFo;
    public WindowManager bTQ;
    private TextView bUR;
    private int bUU;
    private int bUV;
    private int bUW;
    private float bUX;
    public ViewGroup bUY;
    private ImageView bUZ;
    private ImageView bVa;
    private ImageView bVb;
    private ImageView bVc;
    private TextView bVd;
    private Context context;
    private Handler handler;
    public LayoutInflater layoutInflater;
    private int[] bUS = new int[2];
    private int[] bUT = new int[2];
    private int V = 2;
    public final String e = "com.amigo.internal.app.AmigoResolverActivity";
    private final int t = 1;
    private final int u = 2;
    private Runnable runnable = new Runnable() { // from class: def.avz.2
        @Override // java.lang.Runnable
        public void run() {
            Log.e("HongLi", "run");
        }
    };

    private avz(Context context) {
        this.context = context;
        this.layoutInflater = LayoutInflater.from(context);
    }

    public static avz dw(Context context) {
        if (bUP == null) {
            bUP = new WindowManagerUtil(context);
        }
        return bUP;
    }

    public void jU(int i) {
        Log.e("HongLi", "in addNotFoundWindow");
        try {
            aap();
            this.bTQ = (WindowManager) this.context.getSystemService("window");
            WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
            if (i == 3 || i == 4) {
                Log.e("HongLi", "type == HUAWEI_EMUI_M_NOTFOUND || type == YULONG_Qiku_M_NOTFOUND");
            }
            layoutParams.gravity = 80;
            layoutParams.y = 0;
            layoutParams.height = (int) this.context.getResources().getDimension(d.a.mimikkoui_resolver_emui_notfound_window_height);
            layoutParams.flags = layoutParams.flags | 16 | 264;
            layoutParams.format = -3;
            layoutParams.type = com.mimikko.mimikkoui.task.f.cPj;
            if (i == 4) {
                layoutParams.width = (int) this.context.getResources().getDimension(d.a.mimikkoui_resolver_qiku_notfound_window_width);
                layoutParams.height = (int) this.context.getResources().getDimension(d.a.mimikkoui_resolver_qiku_notfound_window_height);
            }
            if (avp.aby()) {
                layoutParams.type = com.mimikko.mimikkoui.task.f.cPj;
            }
            if (avp.abq()) {
                layoutParams.type = com.mimikko.mimikkoui.task.f.cPj;
            }
            if (i != -1) {
                this.bUY = (ViewGroup) this.layoutInflater.inflate(d.C0040d.mimikkoui_resolver_notfound_window, (ViewGroup) null);
            }
            if (i == 2) {
                if (avp.abe()) {
                    this.bUY = (ViewGroup) this.layoutInflater.inflate(d.C0040d.mimikkoui_lge_lollipop_resolver_notfound_window, (ViewGroup) null);
                } else {
                    this.bUY = (ViewGroup) this.layoutInflater.inflate(d.C0040d.mimikkoui_resolver_launcher_notfound_window, (ViewGroup) null);
                }
                if (avp.aaZ()) {
                    ((TextView) this.bUY.findViewById(d.c.first_toast_front_text)).setText(this.context.getResources().getString(d.e.select));
                    ((TextView) this.bUY.findViewById(d.c.first_toast_back_text)).setText(this.context.getResources().getString(d.e.sumsung_launcher_notification));
                    ((TextView) this.bUY.findViewById(d.c.second_toast_front_text)).setText(this.context.getResources().getString(d.e.set_laucher));
                    ((TextView) this.bUY.findViewById(d.c.second_toast_back_text)).setVisibility(8);
                }
                if (avo.aaK()) {
                    ((TextView) this.bUY.findViewById(d.c.first_toast_front_text)).setText(this.context.getResources().getString(d.e.mimikko_resolver_meizu_first_toast_front_click));
                    ((TextView) this.bUY.findViewById(d.c.first_toast_back_text)).setText(this.context.getResources().getString(d.e.default_open_method));
                    ((TextView) this.bUY.findViewById(d.c.first_toast_back_text)).setCompoundDrawables(null, null, null, null);
                    ((TextView) this.bUY.findViewById(d.c.second_toast_front_text)).setText(this.context.getResources().getString(d.e.mimikko_resolver_meizu_second_toast_front_click));
                    ((TextView) this.bUY.findViewById(d.c.second_toast_back_text)).setText(this.context.getResources().getString(d.e.sumsung_launcher_notification));
                }
            }
            if (i == 3) {
                this.bUY = (ViewGroup) this.layoutInflater.inflate(d.C0040d.mimikkoui_resolver_emui_m_notfound_window, (ViewGroup) null);
                TextView textView = (TextView) this.bUY.findViewById(d.c.default_clearn_words1_tv);
                textView.setText(Html.fromHtml(this.context.getResources().getString(d.e.mimikko_resolver_emui_guide_step_third)));
                TextView textView2 = (TextView) this.bUY.findViewById(d.c.default_clearn_words2_tv);
                textView.setTextSize(14.0f);
                textView2.setTextSize(14.0f);
                textView2.setText(Html.fromHtml(this.context.getResources().getString(d.e.mimikko_resolver_emui5_guide_step_fourth)));
            }
            if (i == 4) {
                this.bUY = (ViewGroup) this.layoutInflater.inflate(d.C0040d.mimikkoui_resolver_qiku_m_notfound_window, (ViewGroup) null);
                ((TextView) this.bUY.findViewById(d.c.default_clearn_words1_tv)).setText(Html.fromHtml(this.context.getResources().getString(d.e.mimikko_resolver_qiku_guide_step_first)));
                ((TextView) this.bUY.findViewById(d.c.default_clearn_words2_tv)).setText(Html.fromHtml(this.context.getResources().getString(d.e.mimikko_resolver_qiku_guide_step_second)));
                ((TextView) this.bUY.findViewById(d.c.default_clearn_words3_tv)).setText(Html.fromHtml(this.context.getResources().getString(d.e.mimikko_resolver_qiku_guide_step_third)));
            }
            if (avp.cT(this.context)) {
                ((TextView) this.bUY.findViewById(d.c.first_toast_back_text)).setText(this.context.getResources().getString(d.e.mimikko_resolver_notfound_nomore_ask));
                ((TextView) this.bUY.findViewById(d.c.second_toast_front_text)).setText(this.context.getResources().getString(d.e.mimikko_resolver_notfound_second_toast_front_click));
                LinearLayout linearLayout = (LinearLayout) this.bUY.findViewById(d.c.mimikkoui_resolver_notfound_layout);
                this.bUY.setLayoutParams(layoutParams);
                linearLayout.setVisibility(8);
                layoutParams.gravity = 80;
                layoutParams.type = com.mimikko.mimikkoui.task.f.cPo;
                if (avp.cS(this.context)) {
                    layoutParams.type = com.mimikko.mimikkoui.task.f.cPj;
                }
            }
            if (avp.abv()) {
                ((TextView) this.bUY.findViewById(d.c.first_toast_back_text)).setText(this.context.getResources().getString(d.e.mimikko_resolver_notfound_lenovo));
            }
            this.bTQ.addView(this.bUY, layoutParams);
            aao();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void aao() {
        this.bUY.getChildAt(0).setVisibility(4);
        avm.n(this.bUY.getChildAt(0), 1000);
        this.bUY.postDelayed(new Runnable() { // from class: def.avz.1
            @Override // java.lang.Runnable
            public void run() {
                if (avz.this.bUY == null || avz.this.bUY.getChildCount() == 0) {
                    return;
                }
                avm.b(avz.this.bUY.getChildAt(0), 1000, new Animation.AnimationListener() { // from class: def.avz.1.1
                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationRepeat(Animation animation) {
                    }

                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationStart(Animation animation) {
                    }

                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationEnd(Animation animation) {
                        avz.this.aap();
                    }
                });
            }
        }, 6000L);
    }

    public void aap() {
        try {
            if (this.bTQ != null) {
                this.bTQ.removeView(this.bUY);
                this.bTQ = null;
            }
            this.bUY = null;
            if (this.handler != null) {
                this.handler.removeCallbacks(this.runnable);
                this.handler = null;
            }
        } catch (Exception unused) {
        }
    }

    private void abM() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        WindowManager.LayoutParams layoutParams2 = layoutParams;
        layoutParams2.flags = layoutParams2.flags | 16 | 8;
        layoutParams2.width = -1;
        layoutParams2.height = -1;
        layoutParams2.format = -3;
        layoutParams2.type = com.mimikko.mimikkoui.task.f.cPj;
        this.bUY = (ViewGroup) this.layoutInflater.inflate(d.C0040d.mimikkoui_resolver_launcher_window, (ViewGroup) null);
        this.bUY.setLayoutParams(layoutParams);
        this.bUZ = (ImageView) this.bUY.findViewById(d.c.launcher_select_top);
        this.bVa = (ImageView) this.bUY.findViewById(d.c.launcher_select_bottom);
        this.bVb = (ImageView) this.bUY.findViewById(d.c.guide_step_first);
        this.bVc = (ImageView) this.bUY.findViewById(d.c.guide_step_second);
        this.bVd = (TextView) this.bUY.findViewById(d.c.step_first_text);
        this.bUR = (TextView) this.bUY.findViewById(d.c.step_second_text);
        this.bTQ.addView(this.bUY, this.bUY.getLayoutParams());
        if (avp.cY(this.context)) {
            this.bUZ.setBackgroundDrawable(this.context.getResources().getDrawable(d.b.mimikkoui_resolver_lollipop_guide_bg));
        }
        Drawable drawable = this.context.getResources().getDrawable(d.b.mimikkoui_resolver_guide_bg);
        Drawable drawable2 = this.context.getResources().getDrawable(d.b.mimikkoui_resolver_guide_step_first);
        Drawable drawable3 = this.context.getResources().getDrawable(d.b.mimikkoui_resolver_guide_step_second);
        this.bUU = drawable.getIntrinsicHeight();
        this.bUV = drawable2.getIntrinsicWidth();
        this.bUW = drawable3.getIntrinsicWidth();
    }
}
