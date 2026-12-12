package com.mimikko.mimikkoui.launcher3.customization.overpanel;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.w;
import com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoWorkspace;
import def.bhk;
import def.bhp;
import def.bjp;

/* loaded from: classes2.dex */
public class BottomPage extends FrameLayout implements w {
    public static Property<ImageView, Float> clu = new Property<ImageView, Float>(Float.TYPE, "alpha") { // from class: com.mimikko.mimikkoui.launcher3.customization.overpanel.BottomPage.1
        @Override // android.util.Property
        /* renamed from: f, reason: merged with bridge method [inline-methods] */
        public Float get(ImageView imageView) {
            return Float.valueOf(imageView.getAlpha());
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(ImageView imageView, Float f) {
            imageView.setAlpha(f.floatValue());
        }
    };
    private int ckw;
    private int clB;
    private Canvas clC;
    private Bitmap clD;
    private Bitmap clE;
    private ImageView clz;
    private CellBottomPanel crj;
    private com.mimikko.mimikkoui.launcher3.customization.a crk;
    private Paint paint;
    private int translateY;

    public BottomPage(Context context) {
        this(context, null);
    }

    public BottomPage(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BottomPage(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.clC = new Canvas();
        this.paint = new Paint();
        b(context, attributeSet);
    }

    protected void b(Context context, AttributeSet attributeSet) {
        this.crk = (com.mimikko.mimikkoui.launcher3.customization.a) Launcher.S(context);
        Resources resources = getResources();
        this.clz = new ImageView(context, attributeSet);
        ViewGroup.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        this.clz.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.overpanel.-$$Lambda$BottomPage$eze_JqJpydB4pYhW3biGkDVZrmw
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BottomPage.this.bk(view);
            }
        });
        addView(this.clz, layoutParams);
        this.crj = new CellBottomPanel(context, attributeSet);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, resources.getDimensionPixelOffset(ba.g.bottom_panel_height));
        layoutParams2.gravity = 81;
        this.crj.getPresenter().a(this.crk);
        addView(this.crj, layoutParams2);
        this.paint.setAntiAlias(true);
        this.paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_OVER));
        setAlpha(0.0f);
        this.clB = bhk.gl(getContext());
        this.ckw = bhk.gm(getContext());
        this.translateY = (int) resources.getDimension(ba.g.bottom_panel_translate_y);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bk(View view) {
        this.crk.dB(true);
    }

    public Animator dJ(boolean z) {
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this.clz, clu, z ? 0.0f : 1.0f, z ? 1.0f : 0.0f);
        if (z) {
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.overpanel.BottomPage.2
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    BitmapDrawable bitmapDrawable = new BitmapDrawable(BottomPage.this.getResources(), BottomPage.this.getCurrentLauncherBackground());
                    BottomPage.this.clz.setAlpha(0.0f);
                    BottomPage.this.clz.setBackground(null);
                    BottomPage.this.clz.setBackground(bitmapDrawable);
                    BottomPage.this.setVisibility(0);
                    bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.overpanel.BottomPage.2.1
                        @Override // java.lang.Runnable
                        public void run() {
                            CellBottomPanel cellBottomPanel = (CellBottomPanel) BottomPage.this.getChildAt(1);
                            BottomPage.this.n((ViewGroup) cellBottomPanel.getChildAt(cellBottomPanel.getCurrentItem()));
                        }
                    });
                }
            });
        } else {
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.overpanel.BottomPage.3
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    CellBottomPanel cellBottomPanel = (CellBottomPanel) BottomPage.this.getChildAt(1);
                    BottomPage.this.o((ViewGroup) cellBottomPanel.getChildAt(cellBottomPanel.getCurrentItem()));
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    BottomPage.this.ajf();
                }
            });
        }
        return ofFloat;
    }

    public void dT(boolean z) {
        if (z) {
            BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), getCurrentLauncherBackground());
            this.clz.setBackground(null);
            this.clz.setBackground(bitmapDrawable);
            this.clz.setAlpha(1.0f);
            return;
        }
        this.clz.setAlpha(0.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ajf() {
        setVisibility(4);
        ajg();
        if (this.clz.getBackground() != null) {
            this.clz.getBackground().setCallback(null);
        }
        this.clz.setBackground(null);
    }

    private void ajg() {
        if (this.clD != null) {
            this.clD.recycle();
            this.clD = null;
        }
        if (this.clE != null) {
            this.clE.recycle();
            this.clE = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Bitmap getCurrentLauncherBackground() {
        int avq = (int) (this.clB * bjp.avq());
        int avq2 = (int) (this.ckw * bjp.avq());
        ajg();
        this.clD = Bitmap.createBitmap(avq, avq2, Bitmap.Config.ARGB_8888);
        this.clE = Bitmap.createBitmap(avq, avq2, Bitmap.Config.ARGB_8888);
        return bjp.a(this.clC, this.paint, this.clE, this.clD, this.crk.getActivity(), avq, avq2, ((MimikkoWorkspace) this.crk.jt()).getCurrentX());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void n(ViewGroup viewGroup) {
        if (viewGroup == null) {
            return;
        }
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            final View childAt = viewGroup.getChildAt(i);
            childAt.setAlpha(0.0f);
            childAt.setTranslationY(this.translateY);
            childAt.animate().alpha(1.0f).translationY(0.0f).setStartDelay(i * 30).setDuration(150L).setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.overpanel.BottomPage.4
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    childAt.setVisibility(0);
                }
            }).start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o(ViewGroup viewGroup) {
        if (viewGroup == null) {
            return;
        }
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            final View childAt = viewGroup.getChildAt(i);
            childAt.animate().alpha(0.0f).translationY(this.translateY).setStartDelay((childCount - i) * 15).setDuration(60L).setListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.overpanel.BottomPage.5
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    childAt.setVisibility(4);
                }
            }).start();
        }
    }

    public View getBlurView() {
        return this.clz;
    }

    public Bitmap getBlurBitmap() {
        return ((BitmapDrawable) this.clz.getBackground()).getBitmap();
    }

    @Override // com.android.launcher3.w
    public void setInsets(Rect rect) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) getLayoutParams();
        marginLayoutParams.leftMargin = rect.left;
        marginLayoutParams.topMargin = 0;
        marginLayoutParams.rightMargin = rect.right;
        ((ViewGroup.MarginLayoutParams) this.crj.getLayoutParams()).bottomMargin = rect.bottom;
        setLayoutParams(marginLayoutParams);
    }

    public void setChildVisibility(int i) {
        ViewGroup viewGroup = (ViewGroup) this.crj.getChildAt(this.crj.getCurrentItem());
        if (viewGroup == null) {
            return;
        }
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            viewGroup.getChildAt(i2).setVisibility(i);
        }
    }
}
