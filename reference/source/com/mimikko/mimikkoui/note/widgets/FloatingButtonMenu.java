package com.mimikko.mimikkoui.note.widgets;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.design.widget.FloatingActionButton;
import android.util.AttributeSet;
import android.util.Property;
import android.view.View;
import android.widget.LinearLayout;
import def.bay;
import def.bbe;
import def.bgo;
import def.bgt;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes2.dex */
public class FloatingButtonMenu extends LinearLayout {
    private static final long cCp = 200;
    private static final int cCq = 1;
    private static final int cCr = 2;
    private FloatingActionButton cCs;
    private FloatingActionButton cCt;
    private FloatingActionButton cCu;
    private Drawable cCv;
    private Drawable cCw;
    b cCx;
    private boolean cCy;
    private Animator mAnimator;
    private int mMode;

    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface a {
    }

    public interface b {
        void onCreateNote(int i);
    }

    public FloatingButtonMenu(Context context) {
        this(context, null);
    }

    public FloatingButtonMenu(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public FloatingButtonMenu(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        Qz();
        ZQ();
        ZR();
    }

    private void Qz() {
        this.cCs = (FloatingActionButton) findViewById(bbe.i.fab_menu_note_visible);
        this.cCt = (FloatingActionButton) findViewById(bbe.i.fab_menu_note_gone);
        this.cCu = (FloatingActionButton) findViewById(bbe.i.fab_menu_add);
    }

    private void ZQ() {
        this.cCv = bgo.getDrawable(getContext(), bbe.h.ic_note_fab_menu_todo);
        this.cCw = bgo.getDrawable(getContext(), bbe.h.ic_note_fab_menu_memo);
        this.cCu.setImageDrawable(bgo.getDrawable(getContext(), bbe.h.ic_note_fab_menu_add_dir));
        this.mMode = bay.eS(getContext()) == 0 ? 2 : 1;
        this.cCy = false;
        this.cCt.setVisibility(8);
        apO();
        apN();
    }

    private void ZR() {
        this.cCs.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$FloatingButtonMenu$S1BYoTdhxYbwyE6xoXnqgViUo4U
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FloatingButtonMenu.this.aG(view);
            }
        });
        this.cCt.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$FloatingButtonMenu$mehtxvhLh_GeRjlLZr39PNO0F7E
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FloatingButtonMenu.this.bJ(view);
            }
        });
        this.cCu.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$FloatingButtonMenu$sfPVMRuBiQ1creEMG2w_rOmsyvU
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FloatingButtonMenu.this.aF(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aG(View view) {
        if (this.cCy) {
            em(true);
        } else {
            apP();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bJ(View view) {
        em(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aF(View view) {
        if (this.cCx != null) {
            this.cCx.onCreateNote(getCurrentCategory());
        }
    }

    private void mr(int i) {
        if (this.mMode == i) {
            return;
        }
        this.mMode = i;
        apO();
    }

    private void apN() {
        this.cCt.setImageDrawable(this.mMode == 2 ? this.cCv : this.cCw);
    }

    private void apO() {
        this.cCs.setImageDrawable(this.mMode == 2 ? this.cCw : this.cCv);
        bay.z(getContext(), this.mMode == 2 ? 0 : 1);
    }

    private void apP() {
        if (isRunning() || this.cCy) {
            return;
        }
        bh();
        apN();
        this.mAnimator = a(this.cCt, true, new Runnable() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$FloatingButtonMenu$8yAxrxg409gxsdPj1D4XwnyuAD0
            @Override // java.lang.Runnable
            public final void run() {
                FloatingButtonMenu.this.apR();
            }
        });
        this.mAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void apR() {
        this.cCy = true;
    }

    private void em(final boolean z) {
        if (isRunning() || !this.cCy) {
            return;
        }
        bh();
        this.mAnimator = a(this.cCt, false, new Runnable() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$FloatingButtonMenu$V5UgGXz6c5HX39DdeOIW7kIJILw
            @Override // java.lang.Runnable
            public final void run() {
                FloatingButtonMenu.this.en(z);
            }
        });
        this.mAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void en(boolean z) {
        this.cCy = false;
        int i = 2;
        if (z) {
            i = this.mMode;
        } else if (this.mMode == 2) {
            i = 1;
        }
        mr(i);
    }

    public void apQ() {
        em(true);
    }

    private void bh() {
        if (isRunning()) {
            this.mAnimator.cancel();
        }
        this.mAnimator = null;
    }

    private boolean isRunning() {
        return this.mAnimator != null && this.mAnimator.isRunning();
    }

    private Animator a(@NonNull final View view, final boolean z, @Nullable final Runnable runnable) {
        int dip2px = bgt.dip2px(getContext(), 30.0f);
        int i = z ? dip2px : 0;
        if (z) {
            dip2px = 0;
        }
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(view, PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_Y, i, dip2px), PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, z ? 0.0f : 1.0f, z ? 1.0f : 0.0f));
        ofPropertyValuesHolder.setDuration(cCp);
        ofPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.note.widgets.FloatingButtonMenu.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                if (z) {
                    view.setVisibility(0);
                }
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (!z) {
                    view.setVisibility(8);
                }
                if (runnable != null) {
                    runnable.run();
                }
            }
        });
        return ofPropertyValuesHolder;
    }

    public void setOnItemClickListener(b bVar) {
        this.cCx = bVar;
    }

    public int getCurrentCategory() {
        return this.mMode == 2 ? 0 : 1;
    }
}
