package com.android.launcher3.folder;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.annotation.TargetApi;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.support.v4.content.ContextCompat;
import android.support.v4.graphics.ColorUtils;
import android.util.Property;
import android.view.View;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.ShortcutAndWidgetContainer;
import com.android.launcher3.ac;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.compat.p;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.folder.FolderIcon;
import def.bfi;
import def.go;
import def.gq;
import java.util.Iterator;
import java.util.List;

/* compiled from: FolderAnimationManager.java */
/* loaded from: classes.dex */
public class b {
    private static final Property<View, Float> Zo = new Property<View, Float>(Float.class, bfi.cRh) { // from class: com.android.launcher3.folder.b.1
        @Override // android.util.Property
        public Float get(View view) {
            return Float.valueOf(view.getScaleX());
        }

        @Override // android.util.Property
        public void set(View view, Float f) {
            view.setScaleX(f.floatValue());
            view.setScaleY(f.floatValue());
        }
    };
    private FolderPagedView YA;
    private FolderIcon Yz;
    private GradientDrawable Zf;
    private int Zg;
    private f Zh;
    private final boolean Zi;
    private final int Zj;
    private Context mContext;
    private final int mDuration;
    private Launcher pD;
    private Folder wQ;
    private final g Zn = new g(0.0f, 0.0f, 0.0f, 0.0f);
    private TimeInterpolator Zk = p.oR();
    private TimeInterpolator Zl = p.oS();
    private TimeInterpolator Zm = p.oT();

    public b(Folder folder, boolean z) {
        this.wQ = folder;
        this.YA = folder.YA;
        this.Zf = (GradientDrawable) this.wQ.getBackground();
        this.Zg = ContextCompat.getColor(folder.getContext(), ba.f.folder_background_color);
        this.Yz = folder.Yz;
        this.Zh = this.Yz.Zz;
        this.mContext = folder.getContext();
        this.pD = folder.pD;
        this.Zi = z;
        this.mDuration = this.wQ.Yw;
        this.Zj = this.mContext.getResources().getInteger(ba.k.config_folderDelay);
    }

    public AnimatorSet ql() {
        DragLayer.LayoutParams layoutParams = (DragLayer.LayoutParams) this.wQ.getLayoutParams();
        FolderIcon.a layoutRule = this.Yz.getLayoutRule();
        List<BubbleTextView> previewItems = this.Yz.getPreviewItems();
        Rect rect = new Rect();
        float a = this.pD.jq().a(this.Yz, rect);
        int qx = this.Zh.qx();
        float f = qx * 2 * a;
        float pR = layoutRule.pR() * layoutRule.J(0, previewItems.size());
        float iconSize = (pR / previewItems.get(0).getIconSize()) * a;
        float f2 = this.Zi ? iconSize : 1.0f;
        this.wQ.setScaleX(f2);
        this.wQ.setScaleY(f2);
        this.wQ.setPivotX(0.0f);
        this.wQ.setPivotY(0.0f);
        int i = (int) (pR / 2.0f);
        if (bf.b(this.mContext.getResources())) {
            i = (int) (((layoutParams.width * iconSize) - f) - i);
        }
        int i2 = i;
        int paddingLeft = (int) ((this.wQ.getPaddingLeft() + this.YA.getPaddingLeft()) * iconSize);
        int paddingTop = (int) ((this.wQ.getPaddingTop() + this.YA.getPaddingTop()) * iconSize);
        int qy = ((rect.left + this.Zh.qy()) - paddingLeft) - i2;
        int qz = (rect.top + this.Zh.qz()) - paddingTop;
        float f3 = qy - layoutParams.x;
        float f4 = qz - layoutParams.y;
        float f5 = paddingLeft + i2;
        float f6 = paddingTop;
        Rect rect2 = new Rect(Math.round(f5 / iconSize), Math.round(f6 / iconSize), Math.round((f5 + f) / iconSize), Math.round((f6 + f) / iconSize));
        Rect rect3 = new Rect(0, 0, layoutParams.width, layoutParams.height);
        float qw = this.Zh.qw() / iconSize;
        float a2 = bf.a(13.0f, this.mContext.getResources().getDisplayMetrics());
        AnimatorSet kt = ac.kt();
        go goVar = new go(BubbleTextView.rM, Integer.valueOf(Color.alpha(-1)));
        Iterator<BubbleTextView> it = this.wQ.bf(this.wQ.YA.getCurrentPage()).iterator();
        while (it.hasNext()) {
            BubbleTextView next = it.next();
            Iterator<BubbleTextView> it2 = it;
            if (this.Zi) {
                next.setTextVisibility(false);
            }
            ObjectAnimator R = next.R(this.Zi);
            R.addListener(goVar);
            a(kt, R);
            it = it2;
        }
        a(kt, a(this.wQ, View.TRANSLATION_X, f3, 0.0f));
        a(kt, a(this.wQ, View.TRANSLATION_Y, f4, 0.0f));
        a(kt, a(this.wQ, Zo, iconSize, 1.0f));
        a(kt, this.Yz.Zy.R(!this.Zi));
        if (bf.Jv) {
            int i3 = this.Zg;
            int alphaComponent = ColorUtils.setAlphaComponent(i3, this.Zh.qM());
            GradientDrawable gradientDrawable = this.Zf;
            if (this.Zi) {
                i3 = alphaComponent;
            }
            gradientDrawable.setColor(i3);
            a(kt, new gq(qw, a2, rect2, rect3) { // from class: com.android.launcher3.folder.b.2
                @Override // def.gq
                public boolean oB() {
                    return true;
                }
            }.b(this.wQ, !this.Zi));
        }
        kt.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.folder.b.3
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                super.onAnimationEnd(animator);
                b.this.wQ.setTranslationX(0.0f);
                b.this.wQ.setTranslationY(0.0f);
                if (bf.Jv) {
                    b.this.wQ.setTranslationZ(0.0f);
                }
                b.this.wQ.setScaleX(1.0f);
                b.this.wQ.setScaleY(1.0f);
            }
        });
        Iterator<Animator> it3 = kt.getChildAnimations().iterator();
        while (it3.hasNext()) {
            it3.next().setInterpolator(this.Zk);
        }
        int radius = qx - this.Zh.getRadius();
        a(kt, iconSize / a, i2 + radius, radius);
        return kt;
    }

    private void a(AnimatorSet animatorSet, float f, int i, int i2) {
        List<BubbleTextView> bg;
        b bVar = this;
        FolderIcon.a layoutRule = bVar.Yz.getLayoutRule();
        boolean z = true;
        boolean z2 = bVar.wQ.YA.getCurrentPage() == 0;
        if (z2) {
            bg = bVar.Yz.getPreviewItems();
        } else {
            bg = bVar.Yz.bg(bVar.wQ.YA.getCurrentPage());
        }
        List<BubbleTextView> list = bg;
        int size = list.size();
        int i3 = z2 ? size : 9;
        TimeInterpolator qm = qm();
        ShortcutAndWidgetContainer shortcutsAndWidgets = bVar.YA.ah(0).getShortcutsAndWidgets();
        int i4 = 0;
        while (i4 < size) {
            final BubbleTextView bubbleTextView = list.get(i4);
            CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) bubbleTextView.getLayoutParams();
            layoutParams.tU = z;
            shortcutsAndWidgets.setupLp(bubbleTextView);
            final float pR = ((layoutRule.pR() * layoutRule.J(i4, i3)) / list.get(i4).getIconSize()) / f;
            float f2 = bVar.Zi ? pR : 1.0f;
            bubbleTextView.setScaleX(f2);
            bubbleTextView.setScaleY(f2);
            layoutRule.a(i4, i3, bVar.Zn);
            int iconSize = (int) (((bVar.Zn.abl - (((int) ((layoutParams.width - bubbleTextView.getIconSize()) * r3)) / 2)) + i) / f);
            FolderIcon.a aVar = layoutRule;
            int i5 = (int) ((bVar.Zn.abm + i2) / f);
            final float f3 = iconSize - layoutParams.x;
            final float f4 = i5 - layoutParams.y;
            Animator a = bVar.a(bubbleTextView, View.TRANSLATION_X, f3, 0.0f);
            a.setInterpolator(qm);
            bVar.a(animatorSet, a);
            int i6 = i4;
            Animator a2 = bVar.a(bubbleTextView, View.TRANSLATION_Y, f4, 0.0f);
            a2.setInterpolator(qm);
            bVar.a(animatorSet, a2);
            ShortcutAndWidgetContainer shortcutAndWidgetContainer = shortcutsAndWidgets;
            Animator a3 = bVar.a(bubbleTextView, Zo, pR, 1.0f);
            a3.setInterpolator(qm);
            bVar.a(animatorSet, a3);
            if (bVar.wQ.getItemCount() > 9) {
                int i7 = bVar.Zi ? bVar.Zj : bVar.Zj * 2;
                if (bVar.Zi) {
                    long j = i7;
                    a.setStartDelay(j);
                    a2.setStartDelay(j);
                    a3.setStartDelay(j);
                }
                long j2 = i7;
                a.setDuration(a.getDuration() - j2);
                a2.setDuration(a2.getDuration() - j2);
                a3.setDuration(a3.getDuration() - j2);
            }
            animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.folder.b.4
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    super.onAnimationStart(animator);
                    if (b.this.Zi) {
                        bubbleTextView.setTranslationX(f3);
                        bubbleTextView.setTranslationY(f4);
                        bubbleTextView.setScaleX(pR);
                        bubbleTextView.setScaleY(pR);
                    }
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    super.onAnimationEnd(animator);
                    bubbleTextView.setTranslationX(0.0f);
                    bubbleTextView.setTranslationY(0.0f);
                    bubbleTextView.setScaleX(1.0f);
                    bubbleTextView.setScaleY(1.0f);
                }
            });
            i4 = i6 + 1;
            shortcutsAndWidgets = shortcutAndWidgetContainer;
            layoutRule = aVar;
            bVar = this;
            z = true;
        }
    }

    private void a(AnimatorSet animatorSet, Animator animator) {
        a(animatorSet, animator, animator.getStartDelay(), this.mDuration);
    }

    private void a(AnimatorSet animatorSet, Animator animator, long j, int i) {
        animator.setStartDelay(j);
        animator.setDuration(i);
        animatorSet.play(animator);
    }

    private TimeInterpolator qm() {
        if (this.wQ.getItemCount() > 9) {
            return this.Zi ? this.Zl : this.Zm;
        }
        return this.Zk;
    }

    private Animator a(View view, Property property, float f, float f2) {
        if (this.Zi) {
            return ObjectAnimator.ofFloat(view, (Property<View, Float>) property, f, f2);
        }
        return ObjectAnimator.ofFloat(view, (Property<View, Float>) property, f2, f);
    }

    @TargetApi(21)
    private Animator a(GradientDrawable gradientDrawable, String str, int i, int i2) {
        if (this.Zi) {
            return ObjectAnimator.ofArgb(gradientDrawable, str, i, i2);
        }
        return ObjectAnimator.ofArgb(gradientDrawable, str, i2, i);
    }
}
