package com.android.launcher3.folder;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.view.View;
import android.widget.TextView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.bb;
import com.android.launcher3.bf;
import java.util.ArrayList;
import java.util.List;

/* compiled from: PreviewItemManager.java */
/* loaded from: classes.dex */
public class h {
    static final int abA = 350;
    private static final int abB = 200;
    private static final int abC = 100;
    private static final int abD = 300;
    private static final int abE = 200;
    private FolderIcon abr;
    private float abs = -1.0f;
    private int abt = -1;
    private int abu = -1;
    private Drawable abv = null;
    private ArrayList<g> abw = new ArrayList<>();
    private ArrayList<g> abx = new ArrayList<>();
    private float aby = 0.0f;
    private boolean abz;

    public h(FolderIcon folderIcon) {
        this.abr = folderIcon;
    }

    public d b(boolean z, Runnable runnable) {
        if (z) {
            return new d(this, this.abw.get(0), 0, 2, -1, -1, 200, runnable);
        }
        return new d(this, this.abw.get(0), -1, -1, 0, 2, 350, runnable);
    }

    Drawable J(View view) {
        Drawable drawable = ((TextView) view).getCompoundDrawables()[1];
        N(drawable.getIntrinsicWidth(), view.getMeasuredWidth());
        this.abv = drawable;
        return drawable;
    }

    public void qQ() {
        if (this.abv != null) {
            N(this.abv.getIntrinsicWidth(), this.abr.getMeasuredWidth());
        }
    }

    private void N(int i, int i2) {
        float f = i;
        if (this.abs == f && this.abt == i2 && this.abu == this.abr.getPaddingTop()) {
            return;
        }
        this.abs = f;
        this.abt = i2;
        this.abu = this.abr.getPaddingTop();
        this.abr.Zz.a(this.abr.pD, this.abr, this.abt, this.abr.getPaddingTop());
        this.abr.ZC.a(this.abr.Zz.aaH, this.abs, this.abr.Zz.previewPadding, this.abr.Zz.aaI, bf.b(this.abr.getResources()));
        aL(false);
    }

    g a(int i, int i2, g gVar) {
        if (i == -1) {
            return a(gVar);
        }
        return this.abr.ZC.a(i, i2, gVar);
    }

    private g a(g gVar) {
        float f = this.abr.pD.gT().vy;
        float f2 = (this.abr.Zz.aaH - f) / 2.0f;
        gVar.d(f2, f2, f / this.abv.getIntrinsicWidth());
        return gVar;
    }

    public void a(Canvas canvas, ArrayList<g> arrayList, float f) {
        canvas.translate(f, 0.0f);
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            g gVar = arrayList.get(size);
            if (!gVar.abp) {
                a(canvas, gVar);
            }
        }
        canvas.translate(-f, 0.0f);
    }

    public void draw(Canvas canvas) {
        float f;
        f folderBackground = this.abr.getFolderBackground();
        canvas.translate(folderBackground.qA(), folderBackground.qB());
        if (this.abz) {
            a(canvas, this.abx, this.aby);
            f = this.aby - 200.0f;
        } else {
            f = 0.0f;
        }
        a(canvas, this.abw, f);
        canvas.translate(-folderBackground.qA(), -folderBackground.qB());
    }

    public void qR() {
        this.abr.invalidate();
    }

    private void a(Canvas canvas, g gVar) {
        canvas.save();
        canvas.translate(gVar.abl, gVar.abm);
        canvas.scale(gVar.scale, gVar.scale);
        Drawable drawable = gVar.abq;
        if (drawable != null) {
            Rect bounds = drawable.getBounds();
            canvas.save();
            canvas.translate(-bounds.left, -bounds.top);
            canvas.scale(this.abs / bounds.width(), this.abs / bounds.height());
            drawable.draw(canvas);
            canvas.restore();
        }
        canvas.restore();
    }

    public void b(int i, boolean z) {
        g gVar = i < this.abw.size() ? this.abw.get(i) : null;
        if (gVar != null) {
            gVar.abp = z;
        }
    }

    void a(int i, ArrayList<g> arrayList, boolean z) {
        char c;
        ArrayList<g> arrayList2 = arrayList;
        List<BubbleTextView> bg = this.abr.bg(i);
        int size = arrayList.size();
        while (true) {
            c = 1;
            if (bg.size() >= arrayList.size()) {
                break;
            } else {
                arrayList2.remove(arrayList.size() - 1);
            }
        }
        while (bg.size() > arrayList.size()) {
            arrayList2.add(new g(0.0f, 0.0f, 0.0f, 0.0f));
        }
        int size2 = i == 0 ? bg.size() : 9;
        int i2 = 0;
        while (i2 < arrayList.size()) {
            g gVar = arrayList2.get(i2);
            gVar.abq = bg.get(i2).getCompoundDrawables()[c];
            if (gVar.abq != null && !this.abr.wQ.isOpen()) {
                gVar.abq.setCallback(this.abr);
            }
            if (!z) {
                a(i2, size2, gVar);
                if (this.abv == null) {
                    this.abv = gVar.abq;
                }
            } else {
                d dVar = new d(this, gVar, i2, size, i2, size2, 400, null);
                if (gVar.abo != null) {
                    if (!gVar.abo.a(dVar)) {
                        gVar.abo.cancel();
                    }
                }
                gVar.abo = dVar;
                gVar.abo.start();
            }
            i2++;
            arrayList2 = arrayList;
            c = 1;
        }
    }

    void bh(int i) {
        this.abz = i != 0;
        if (this.abz) {
            this.aby = 0.0f;
            a(i, this.abx, false);
            qR();
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 200.0f);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.folder.h.1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public void onAnimationUpdate(ValueAnimator valueAnimator) {
                    h.this.aby = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                    h.this.qR();
                }
            });
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.folder.h.2
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    h.this.abx.clear();
                }
            });
            ofFloat.setStartDelay(100L);
            ofFloat.setDuration(300L);
            ofFloat.start();
        }
    }

    void aL(boolean z) {
        a(0, this.abw, z);
    }

    boolean verifyDrawable(@NonNull Drawable drawable) {
        for (int i = 0; i < this.abw.size(); i++) {
            if (this.abw.get(i).abq == drawable) {
                return true;
            }
        }
        return false;
    }

    float qS() {
        return this.abs;
    }

    public void a(List<BubbleTextView> list, List<BubbleTextView> list2, bb bbVar) {
        int size = list2.size();
        ArrayList<g> arrayList = this.abw;
        a(0, arrayList, false);
        ArrayList arrayList2 = new ArrayList();
        for (BubbleTextView bubbleTextView : list2) {
            if (!list.contains(bubbleTextView) && !bubbleTextView.getTag().equals(bbVar)) {
                arrayList2.add(bubbleTextView);
            }
        }
        for (int i = 0; i < arrayList2.size(); i++) {
            int indexOf = list2.indexOf(arrayList2.get(i));
            g gVar = arrayList.get(indexOf);
            a(indexOf, size, gVar);
            a(gVar, (BubbleTextView) arrayList2.get(i), this.abr.ZC.pW(), list2.indexOf(arrayList2.get(i)));
        }
        for (int i2 = 0; i2 < list2.size(); i2++) {
            int indexOf2 = list.indexOf(list2.get(i2));
            if (indexOf2 >= 0 && i2 != indexOf2) {
                a(arrayList.get(i2), list2.get(i2), indexOf2, i2);
            }
        }
        ArrayList arrayList3 = new ArrayList(list);
        arrayList3.removeAll(list2);
        for (int i3 = 0; i3 < arrayList3.size(); i3++) {
            BubbleTextView bubbleTextView2 = (BubbleTextView) arrayList3.get(i3);
            int indexOf3 = list.indexOf(bubbleTextView2);
            g a = a(indexOf3, size, (g) null);
            a(a, bubbleTextView2, indexOf3, this.abr.ZC.pV());
            arrayList.add(0, a);
        }
        for (int i4 = 0; i4 < arrayList.size(); i4++) {
            if (arrayList.get(i4).abo != null) {
                arrayList.get(i4).abo.start();
            }
        }
    }

    private void a(g gVar, BubbleTextView bubbleTextView, int i, int i2) {
        gVar.abq = bubbleTextView.getCompoundDrawables()[1];
        if (!this.abr.wQ.isOpen()) {
            gVar.abq.setCallback(this.abr);
        }
        d dVar = new d(this, gVar, i, 9, i2, 9, 400, null);
        if (gVar.abo != null && !gVar.abo.a(dVar)) {
            gVar.abo.cancel();
        }
        gVar.abo = dVar;
    }
}
