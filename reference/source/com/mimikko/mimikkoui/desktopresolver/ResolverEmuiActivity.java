package com.mimikko.mimikkoui.desktopresolver;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.app.Activity;
import android.app.ActivityManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.text.Html;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.desktopresolver.d;
import com.mimikko.mimikkoui.task.f;
import def.avk;
import def.avm;
import def.avp;
import def.avr;
import def.avu;

/* loaded from: classes.dex */
public class ResolverEmuiActivity extends Activity implements View.OnClickListener {
    public static int b = 1;
    private static ViewGroup bTv = null;
    public static int bTw = 0;
    public static int c = 2;
    public static int d = 3;
    public static int e = 4;
    public static int f = 5;
    public static int g = 6;
    public static int h = 7;
    public static int i = 8;
    View bTA;
    View bTB;
    View bTC;
    TextView bTD;
    TextView bTE;
    TextView bTF;
    TextView bTG;
    LinearLayout bTH;
    View bTI;
    View bTJ;
    ViewGroup bTK;
    avk bTL;
    LinearLayout bTM;
    LinearLayout bTN;
    ViewPropertyAnimator bTP;
    WindowManager bTQ;
    ViewPropertyAnimator bTx;
    private FrameLayout bTy;
    private final String TAG = "HongLi";
    private int bTz = bTw;
    Handler handler = new Handler();
    Runnable bTO = new Runnable() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.1
        @Override // java.lang.Runnable
        public void run() {
            ResolverEmuiActivity.this.c();
            if (ResolverEmuiActivity.this.handler != null) {
                ResolverEmuiActivity.this.handler.postDelayed(this, 50L);
            }
        }
    };

    public static View aam() {
        return bTv;
    }

    public static void b() {
        bTv = null;
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Log.e("HongLi", "onCreate()");
        try {
            setTheme(d.f.Theme);
            this.bTz = getIntent().getIntExtra("showType", -1);
            setContentView(d.C0040d.default_home_emui);
            init();
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        } catch (Exception e3) {
            e3.printStackTrace();
        }
    }

    private void init() {
        this.bTy = (FrameLayout) findViewById(d.c.guide_root);
        this.bTy.setOnClickListener(this);
    }

    private void aan() {
        Log.e("HongLi", "createFloatViewForOther()");
        if (this.bTz == i) {
            this.bTK = (ViewGroup) LayoutInflater.from(getApplicationContext()).inflate(d.C0040d.reflect_toast, (ViewGroup) null, false);
            this.bTM = (LinearLayout) this.bTK.findViewById(d.c.toast_clearn_can);
            this.bTJ = this.bTK.findViewById(d.c.toast_clearn_words2);
            this.bTN = (LinearLayout) this.bTK.findViewById(d.c.toast_clean_step3_layout);
            this.bTM.setTranslationY(b.bTu * (-95.0f));
            this.bTJ.setAlpha(0.0f);
            this.bTN.setAlpha(0.0f);
            this.bTJ.setTranslationY(b.bTu * 18.0f);
            this.bTN.setTranslationY(b.bTu * 18.0f);
            this.bTL = avk.a(this, this.bTK, 0);
            this.bTL.aaC();
            this.bTK.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.2
                @Override // android.view.ViewTreeObserver.OnPreDrawListener
                public boolean onPreDraw() {
                    ResolverEmuiActivity.this.bTK.getViewTreeObserver().removeOnPreDrawListener(this);
                    if (avr.Jy) {
                        ResolverEmuiActivity.this.bTM.setLayerType(2, null);
                    }
                    if (ResolverEmuiActivity.this.bTK == null) {
                        return true;
                    }
                    ResolverEmuiActivity.this.bTM.animate().translationY(0.0f).alpha(1.0f).setDuration(600L).setInterpolator(new DecelerateInterpolator(1.2f)).start();
                    ResolverEmuiActivity.this.bTJ.animate().translationY(0.0f).alpha(1.0f).setDuration(330L).setStartDelay(600L).start();
                    ResolverEmuiActivity.this.bTN.animate().setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.2.1
                        @Override // android.animation.Animator.AnimatorListener
                        public void onAnimationEnd(Animator animator, boolean z) {
                            if (avr.Jy) {
                                ResolverEmuiActivity.this.bTM.setLayerType(0, null);
                            }
                        }
                    }).translationY(0.0f).alpha(1.0f).setDuration(500L).setStartDelay(950L).start();
                    return true;
                }
            });
            this.handler.postDelayed(new Runnable() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.3
                @Override // java.lang.Runnable
                public void run() {
                    avm.b(ResolverEmuiActivity.this.bTK.getChildAt(0), 500, new Animation.AnimationListener() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.3.1
                        @Override // android.view.animation.Animation.AnimationListener
                        public void onAnimationRepeat(Animation animation) {
                        }

                        @Override // android.view.animation.Animation.AnimationListener
                        public void onAnimationStart(Animation animation) {
                        }

                        @Override // android.view.animation.Animation.AnimationListener
                        public void onAnimationEnd(Animation animation) {
                            ResolverEmuiActivity.this.bTL.aaD();
                            ResolverEmuiActivity.this.bTL = null;
                        }
                    });
                }
            }, 4000L);
            finish();
            return;
        }
        LayoutInflater from = LayoutInflater.from(getApplicationContext());
        if (bTv == null) {
            bTv = (ViewGroup) from.inflate(d.C0040d.default_home_clearn_other, (ViewGroup) null, false);
        }
        this.bTA = bTv.findViewById(d.c.default_clearn_can);
        this.bTB = bTv.findViewById(d.c.default_clearn_words1);
        this.bTC = bTv.findViewById(d.c.default_clearn_words2);
        this.bTD = (TextView) bTv.findViewById(d.c.default_clearn_words1_tv);
        this.bTE = (TextView) bTv.findViewById(d.c.default_clearn_words2_tv);
        this.bTI = bTv.findViewById(d.c.default_clearn_words2_button);
        this.bTF = (TextView) bTv.findViewById(d.c.default_clearn_words2_tv2);
        this.bTH = (LinearLayout) bTv.findViewById(d.c.default_clean_step3_layout);
        this.bTG = (TextView) bTv.findViewById(d.c.default_clearn_words3_tv);
        this.bTQ = (WindowManager) getApplicationContext().getSystemService("window");
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        layoutParams.flags = layoutParams.flags | 16 | 264;
        layoutParams.format = -3;
        layoutParams.width = -1;
        layoutParams.height = -2;
        if (d == this.bTz) {
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) this.bTA.getLayoutParams();
            layoutParams2.height = avm.d(getApplication(), 120.0f);
            this.bTA.setLayoutParams(layoutParams2);
        } else {
            LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) this.bTA.getLayoutParams();
            layoutParams3.height = avm.d(getApplication(), 80.0f);
            this.bTA.setLayoutParams(layoutParams3);
        }
        if (this.bTz == g || this.bTz == d || this.bTz == e) {
            if (avp.cX(getApplicationContext())) {
                layoutParams.type = f.cPo;
                if (this.bTz == e) {
                    layoutParams.windowAnimations = 2131034149;
                    layoutParams.gravity = 80;
                }
            }
        } else {
            layoutParams.type = f.cPj;
            layoutParams.gravity = 48;
        }
        if (this.bTz == h) {
            layoutParams.type = f.cPj;
        } else if (Build.VERSION.SDK_INT >= 23 && (this.bTz == bTw || c == this.bTz)) {
            layoutParams.type = f.cPj;
        } else {
            layoutParams.type = f.cPj;
        }
        layoutParams.gravity = 80;
        try {
            this.bTQ.removeView(bTv);
            this.bTQ.addView(bTv, layoutParams);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        a(this.bTz);
        aao();
        finish();
    }

    private void aao() {
        bTv.getChildAt(0).setVisibility(4);
        avm.n(bTv.getChildAt(0), 1000);
        bTv.postDelayed(new Runnable() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.4
            @Override // java.lang.Runnable
            public void run() {
                if (ResolverEmuiActivity.bTv == null) {
                    return;
                }
                avm.b(ResolverEmuiActivity.bTv.getChildAt(0), 1000, new Animation.AnimationListener() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.4.1
                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationRepeat(Animation animation) {
                    }

                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationStart(Animation animation) {
                    }

                    @Override // android.view.animation.Animation.AnimationListener
                    public void onAnimationEnd(Animation animation) {
                        ResolverEmuiActivity.this.aap();
                    }
                });
            }
        }, 6000L);
    }

    public void aap() {
        try {
            if (this.bTQ != null) {
                this.bTQ.removeView(bTv);
                this.bTQ = null;
            }
            bTv = null;
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private void i() {
        try {
            if (aam() != null) {
                ((WindowManager) getApplicationContext().getSystemService("window")).removeView(aam());
                b();
                this.handler.removeCallbacks(this.bTO);
                this.handler = null;
            }
        } catch (Exception unused) {
        }
    }

    public void a(int i2) {
        try {
            if (i2 == b) {
                this.bTD.setText(Html.fromHtml(getResources().getString(d.e.default_clearn_words1_tv_s)));
                this.bTE.setText(d.e.default_clearn_words2_tv);
                this.bTH.setVisibility(8);
            }
            this.bTA.setVisibility(0);
            if (i2 != g && i2 != d) {
                this.bTA.setTranslationY(b.bTu * (-95.0f));
            }
            this.bTB.setAlpha(0.0f);
            this.bTC.setAlpha(0.0f);
            this.bTH.setAlpha(0.0f);
            this.bTB.setTranslationY(b.bTu * 18.0f);
            this.bTC.setTranslationY(b.bTu * 18.0f);
            this.bTH.setTranslationY(b.bTu * 18.0f);
            if (avr.Jy) {
                this.bTA.setLayerType(2, null);
            }
            if (i2 == d) {
                this.bTA.animate().alpha(1.0f).setDuration(1000L).setInterpolator(new DecelerateInterpolator(1.2f)).start();
                this.bTB.animate().translationY(0.0f).alpha(1.0f).setDuration(330L).start();
                this.bTC.animate().translationY(0.0f).alpha(1.0f).setDuration(500L).setStartDelay(350L).start();
                this.bTH.animate().setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.5
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator, boolean z) {
                        if (avr.Jy) {
                            ResolverEmuiActivity.this.bTA.setLayerType(0, null);
                        }
                    }
                }).translationY(0.0f).alpha(1.0f).setDuration(500L).setStartDelay(900L).start();
            }
            if (i2 == bTw) {
                this.bTD.setText(d.e.default_clearn_words1_emui_tv);
                this.bTE.setText(d.e.default_clearn_words2_emui_tv);
                this.bTI.setVisibility(0);
                this.bTF.setVisibility(0);
                this.bTH.setVisibility(8);
            } else if (i2 == c) {
                this.bTD.setText(d.e.default_clearn_words1_emui_tv);
                this.bTE.setText(d.e.default_clearn_words2_emui_tv);
                this.bTI.setBackgroundResource(d.b.default_home_emui_replace_2_0);
                this.bTI.setVisibility(0);
                this.bTF.setVisibility(0);
                this.bTH.setVisibility(8);
            } else if (i2 == d) {
                this.bTD.setText(d.e.first_click_set_launcher);
                this.bTE.setText(d.e.second_click_mimikko_launcher);
                this.bTH.setVisibility(0);
            } else if (i2 == g) {
                this.bTD.setText(d.e.first_flyme_click_set_launcher);
                this.bTE.setText(d.e.second_flyme_click_mimikko_launcher);
                this.bTH.setVisibility(8);
            } else if (i2 == e || i2 == f || i2 == h) {
                this.bTB.setVisibility(8);
                this.bTH.setVisibility(0);
                ImageView imageView = (ImageView) bTv.findViewById(d.c.default_clearn_words2_iv);
                ImageView imageView2 = (ImageView) bTv.findViewById(d.c.default_clearn_words3_iv);
                imageView.setBackgroundResource(d.b.mimikkoui_resolver_guide_step_first);
                imageView2.setBackgroundResource(d.b.mimikkoui_resolver_guide_step_second);
                ((ImageView) this.bTI).setVisibility(0);
                ((ImageView) this.bTI).setBackgroundResource(d.b.i_mimikkoui_push);
                this.bTE = (TextView) bTv.findViewById(d.c.default_clearn_words2_tv);
                this.bTF = (TextView) bTv.findViewById(d.c.default_clearn_words2_tv2);
                this.bTE.setVisibility(0);
                this.bTF.setVisibility(0);
                this.bTE.setText(d.e.select);
                this.bTF.setText(d.e.mimikko_default_set_select_imimikkoui);
                this.bTG.setText(d.e.mimikko_default_set_select_back);
            }
            if (i2 != e && i2 != f && i2 != h) {
                this.bTA.animate().translationY(0.0f).alpha(1.0f).setDuration(600L).setInterpolator(new DecelerateInterpolator(1.2f)).start();
                this.bTB.animate().translationY(0.0f).alpha(1.0f).setDuration(330L).setStartDelay(600L).start();
                this.bTC.animate().setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.7
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator, boolean z) {
                        if (avr.Jy) {
                            ResolverEmuiActivity.this.bTA.setLayerType(0, null);
                        }
                    }
                }).translationY(0.0f).alpha(1.0f).setDuration(500L).setStartDelay(950L).start();
                return;
            }
            this.bTA.animate().translationY(0.0f).alpha(1.0f).setDuration(600L).setInterpolator(new DecelerateInterpolator(1.2f)).start();
            this.bTC.animate().translationY(0.0f).alpha(1.0f).setDuration(330L).setStartDelay(600L).start();
            this.bTH.animate().setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.6
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator, boolean z) {
                    if (avr.Jy) {
                        ResolverEmuiActivity.this.bTA.setLayerType(0, null);
                    }
                }
            }).translationY(0.0f).alpha(1.0f).setDuration(500L).setStartDelay(950L).start();
        } catch (Exception e2) {
            e2.printStackTrace();
        } catch (NoSuchMethodError e3) {
            e3.printStackTrace();
        }
    }

    public void c() {
        try {
            String className = ((ActivityManager) getApplicationContext().getSystemService("activity")).getRunningTasks(1).get(0).topActivity.getClassName();
            if (className == null || className.contains("settings") || className.contains("ResolverEmuiActivity")) {
                return;
            }
            d();
        } catch (Exception unused) {
            d();
        }
    }

    public void d() {
        if (avu.bUH) {
            avu.bUH = false;
            if (this.bTz == i) {
                f();
            }
            e();
        }
    }

    public void e() {
        if (this.bTA != null) {
            this.bTP = this.bTA.animate();
            this.bTP.setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.8
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator, boolean z) {
                    ResolverEmuiActivity.this.bTB.setVisibility(8);
                    ResolverEmuiActivity.this.bTC.setVisibility(8);
                    ResolverEmuiActivity.this.bTH.setVisibility(8);
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator, boolean z) {
                    ResolverEmuiActivity.this.a(ResolverEmuiActivity.bTw);
                    if (avr.Jy) {
                        ResolverEmuiActivity.this.bTA.setLayerType(0, null);
                    }
                }
            });
        }
        if (avr.Jy) {
            this.bTA.setLayerType(2, null);
        }
        if (this.bTP != null) {
            if (this.bTz == g || this.bTz == d) {
                this.bTP.alpha(0.0f).setDuration(300L).setStartDelay(0L).start();
            }
            this.bTP.translationY(b.bTu * (-95.0f)).setDuration(300L).setStartDelay(0L).setInterpolator(new DecelerateInterpolator(1.2f)).start();
        }
    }

    public void f() {
        if (this.bTM != null) {
            this.bTx = this.bTM.animate();
            this.bTx.setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.desktopresolver.ResolverEmuiActivity.9
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator, boolean z) {
                    ResolverEmuiActivity.this.bTJ.setVisibility(8);
                    ResolverEmuiActivity.this.bTN.setVisibility(8);
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator, boolean z) {
                    ResolverEmuiActivity.this.bTL.aaD();
                    if (ResolverEmuiActivity.this.handler != null) {
                        ResolverEmuiActivity.this.handler.removeCallbacks(ResolverEmuiActivity.this.bTO);
                        ResolverEmuiActivity.this.handler = null;
                    }
                    if (avr.Jy) {
                        ResolverEmuiActivity.this.bTM.setLayerType(0, null);
                    }
                }
            });
        }
        if (avr.Jy) {
            this.bTM.setLayerType(2, null);
        }
        if (this.bTx != null) {
            this.bTx.translationY(b.bTu * (-95.0f)).setDuration(300L).setStartDelay(0L).setInterpolator(new DecelerateInterpolator(1.2f)).start();
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        Log.e("HongLi", "onAttachedToWindow()");
        aan();
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        aap();
        finish();
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        aap();
        finish();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.bTy) {
            finish();
        }
    }
}
