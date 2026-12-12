package com.mimikko.mimikkoui.feature_launcher_init.view;

import android.content.Context;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.LinearInterpolator;
import android.view.animation.RotateAnimation;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.mimikko.mimikkoui.feature_launcher_init.view.StarLayout;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.mimikko.servant.utils.ResumeUtils;
import def.awf;

/* loaded from: classes.dex */
public class StarLayout extends FrameLayout {
    private ImageView bZA;
    private ImageView bZB;
    private ImageView bZC;
    private ImageView bZD;
    private ImageView bZE;
    private ImageView bZF;
    private ImageView bZG;
    private ImageView bZH;
    private ImageView bZI;
    private ImageView bZJ;
    private ImageView bZK;
    private ImageView bZL;
    private ImageView bZM;
    private ImageView bZN;
    private FrameLayout bZO;
    private final float bZP;
    private final float bZQ;
    private final float bZR;
    private final float bZS;
    private final float bZT;
    private final float bZU;
    private final float bZV;
    private final float bZW;
    private final float bZX;
    private final float bZY;
    private final float bZZ;
    private final float caa;
    private final float cab;
    private final float cac;
    private final float cad;
    private final float cae;
    private final float caf;
    private final long cag;
    private final long cah;
    private final long cai;
    private final long caj;

    public StarLayout(Context context) {
        this(context, null);
    }

    public StarLayout(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public StarLayout(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.bZP = 3277.0f;
        this.bZQ = 5185.0f;
        this.bZR = 3708.5f;
        this.bZS = 3850.5f;
        this.bZT = 4094.5f;
        this.bZU = 4390.5f;
        this.bZV = 4443.0f;
        this.bZW = 4578.0f;
        this.bZX = 4825.5f;
        this.bZY = 4974.5f;
        this.bZZ = 5178.0f;
        this.caa = 5258.0f;
        this.cab = 5303.5f;
        this.cac = 5480.0f;
        this.cad = 5687.0f;
        this.cae = 300.0f;
        this.caf = 360.0f;
        this.cag = 8000L;
        this.cah = ResumeUtils.dka;
        this.cai = 12000L;
        this.caj = 14000L;
        Qz();
    }

    private void Qz() {
        View inflate = LayoutInflater.from(getContext()).inflate(awf.l.layout_star, (ViewGroup) this, true);
        this.bZO = (FrameLayout) inflate.findViewById(awf.i.layout_star_trails);
        this.bZA = (ImageView) inflate.findViewById(awf.i.iv_bg);
        this.bZB = (ImageView) inflate.findViewById(awf.i.image1);
        this.bZC = (ImageView) inflate.findViewById(awf.i.image2);
        this.bZD = (ImageView) inflate.findViewById(awf.i.image3);
        this.bZE = (ImageView) inflate.findViewById(awf.i.image4);
        this.bZF = (ImageView) inflate.findViewById(awf.i.image5);
        this.bZG = (ImageView) inflate.findViewById(awf.i.image6);
        this.bZH = (ImageView) inflate.findViewById(awf.i.image7);
        this.bZI = (ImageView) inflate.findViewById(awf.i.image8);
        this.bZJ = (ImageView) inflate.findViewById(awf.i.image9);
        this.bZK = (ImageView) inflate.findViewById(awf.i.image10);
        this.bZL = (ImageView) inflate.findViewById(awf.i.image11);
        this.bZM = (ImageView) inflate.findViewById(awf.i.image12);
        this.bZN = (ImageView) inflate.findViewById(awf.i.image13);
        adO();
    }

    public void adJ() {
        this.bZO.setVisibility(0);
        Animation loadAnimation = AnimationUtils.loadAnimation(getContext(), awf.a.fade_in_guide);
        this.bZO.startAnimation(loadAnimation);
        loadAnimation.setAnimationListener(new AnonymousClass1());
    }

    /* renamed from: com.mimikko.mimikkoui.feature_launcher_init.view.StarLayout$1, reason: invalid class name */
    class AnonymousClass1 implements Animation.AnimationListener {
        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        AnonymousClass1() {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
            StarLayout.this.a(StarLayout.this.bZB, 3708.5f, 8000L);
            StarLayout.this.a(StarLayout.this.bZD, 4094.5f, ResumeUtils.dka);
            StarLayout.this.a(StarLayout.this.bZF, 4443.0f, 8000L);
            StarLayout.this.a(StarLayout.this.bZH, 4825.5f, 14000L);
            StarLayout.this.a(StarLayout.this.bZK, 5258.0f, 12000L);
            StarLayout.this.a(StarLayout.this.bZL, 5303.5f, 14000L);
            StarLayout.this.a(StarLayout.this.bZN, 5687.0f, ResumeUtils.dka);
            StarLayout.this.postDelayed(new Runnable() { // from class: com.mimikko.mimikkoui.feature_launcher_init.view.-$$Lambda$StarLayout$1$5uXkqWZq8fnDCrXHygg0c5q7nSQ
                @Override // java.lang.Runnable
                public final void run() {
                    StarLayout.AnonymousClass1.this.adP();
                }
            }, UserCardPresenter.cxy);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void adP() {
            StarLayout.this.a(StarLayout.this.bZC, 3850.5f, 12000L);
            StarLayout.this.a(StarLayout.this.bZE, 4390.5f, ResumeUtils.dka);
            StarLayout.this.a(StarLayout.this.bZG, 4578.0f, 8000L);
            StarLayout.this.a(StarLayout.this.bZI, 4974.5f, 14000L);
            StarLayout.this.a(StarLayout.this.bZJ, 5178.0f, 12000L);
            StarLayout.this.a(StarLayout.this.bZM, 5480.0f, ResumeUtils.dka);
        }
    }

    public void adK() {
        Animation loadAnimation = AnimationUtils.loadAnimation(getContext(), awf.a.fade_out_guide);
        this.bZO.startAnimation(loadAnimation);
        loadAnimation.setAnimationListener(new Animation.AnimationListener() { // from class: com.mimikko.mimikkoui.feature_launcher_init.view.StarLayout.2
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                StarLayout.this.adO();
            }
        });
    }

    public void a(Animation.AnimationListener animationListener) {
        Animation loadAnimation = AnimationUtils.loadAnimation(getContext(), awf.a.fade_in_guide);
        loadAnimation.setAnimationListener(animationListener);
        this.bZA.startAnimation(loadAnimation);
    }

    public void adL() {
        this.bZA.startAnimation(AnimationUtils.loadAnimation(getContext(), awf.a.fade_in_guide));
    }

    public void adM() {
        this.bZA.startAnimation(AnimationUtils.loadAnimation(getContext(), awf.a.zoom_in_guide));
    }

    public void adN() {
        this.bZA.startAnimation(AnimationUtils.loadAnimation(getContext(), awf.a.zoom_out_guide));
    }

    public void a(ImageView imageView, float f, long j) {
        imageView.setVisibility(0);
        imageView.setX(3277.0f - (imageView.getWidth() / 2));
        imageView.setY((5185.0f - f) - (imageView.getHeight() / 2));
        RotateAnimation rotateAnimation = new RotateAnimation(300.0f, 360.0f, 3277.0f, 5185.0f);
        rotateAnimation.setInterpolator(new LinearInterpolator());
        rotateAnimation.setFillAfter(true);
        rotateAnimation.setRepeatCount(-1);
        rotateAnimation.setDuration(j);
        imageView.startAnimation(rotateAnimation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void adO() {
        this.bZO.setVisibility(4);
        this.bZB.setVisibility(4);
        this.bZC.setVisibility(4);
        this.bZD.setVisibility(4);
        this.bZE.setVisibility(4);
        this.bZF.setVisibility(4);
        this.bZG.setVisibility(4);
        this.bZH.setVisibility(4);
        this.bZI.setVisibility(4);
        this.bZJ.setVisibility(4);
        this.bZK.setVisibility(4);
        this.bZL.setVisibility(4);
        this.bZM.setVisibility(4);
        this.bZN.setVisibility(4);
    }
}
