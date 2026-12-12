package com.mimikko.mimikkoui.launcher3.customization.topmenu;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Rect;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.Workspace;
import com.android.launcher3.as;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import def.atr;
import def.azo;
import def.bfz;
import def.bgr;
import def.bhs;
import def.bht;
import def.bja;
import def.bjg;
import def.bjm;

/* loaded from: classes2.dex */
public class TopMenuBar extends RelativeLayout implements as.a, as.b, bjg {
    private static final String TAG = "TopMenuBar";
    private static final int crY = 200;
    public static final int crZ = 0;
    public static final int csa = 1;
    public static final int csb = 2;
    private boolean bI;
    private ImageView csc;
    private ImageView csd;
    private ViewGroup cse;
    private TextView csf;
    private CellDeleteDropButton csg;
    private ImageView csh;
    private ImageView csi;
    private ImageView csj;
    private boolean csk;
    private int[] csl;
    private int mState;
    private Rect mTempRect;
    private Launcher pD;

    @Override // com.android.launcher3.as.b
    public boolean hj() {
        return true;
    }

    @Override // com.android.launcher3.as.b
    public void q(@NonNull View view) {
    }

    @Override // com.android.launcher3.as.b
    public boolean s(@NonNull View view) {
        return false;
    }

    public TopMenuBar(Context context) {
        this(context, null);
    }

    public TopMenuBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public TopMenuBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mState = 0;
        this.csk = true;
        this.mTempRect = new Rect();
        this.csl = new int[2];
        this.pD = Launcher.S(context);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.csc = (ImageView) findViewById(ba.j.menu_help_button);
        this.csd = (ImageView) findViewById(ba.j.system_setting_button);
        this.cse = (ViewGroup) findViewById(ba.j.home_set_button_container);
        this.csf = (TextView) findViewById(ba.j.home_set_button);
        this.csg = (CellDeleteDropButton) findViewById(ba.j.cell_delete_button);
        this.csh = (ImageView) findViewById(ba.j.cell_delete_image);
        this.csi = (ImageView) findViewById(ba.j.batch_close_button);
        this.csj = (ImageView) findViewById(ba.j.batch_add_folder_button);
        this.csc.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.topmenu.-$$Lambda$TopMenuBar$Bb1IGVmwxdgGK6R-duqQ-XTPVQs
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TopMenuBar.this.bi(view);
            }
        });
        this.csd.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.topmenu.-$$Lambda$TopMenuBar$t6HuUo275WV435XugpfcW7SLMFI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TopMenuBar.this.bj(view);
            }
        });
        this.cse.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.topmenu.-$$Lambda$TopMenuBar$iPVyxyFgeYNtWe3N0BQGI7Zr6Rc
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TopMenuBar.this.bq(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bi(View view) {
        atr.XL().eA("/launcher_settings/help/main").cn(getContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bj(View view) {
        this.pD.startActivity(new Intent("android.settings.SETTINGS"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bq(View view) {
        if (!this.csf.isSelected() && getCurrentScreenId() >= 0) {
            bf.c(this.pD, getCurrentScreenId());
            setHomeButtonState(true);
            azo.K(this.pD);
        }
        if (getCurrentScreenId() < 0) {
            bht.a(getContext(), "该页面不可设置为主页哦~");
        }
    }

    public ImageView getHelpButton() {
        return this.csc;
    }

    public TextView getHomeSetButton() {
        return this.csf;
    }

    public ImageView getSystemSettingButton() {
        return this.csd;
    }

    public ImageView getDeleteImage() {
        return this.csh;
    }

    public void dU(boolean z) {
        this.csk = z;
        dV(this.csk);
    }

    private void dV(boolean z) {
        int color;
        int skinThemeColor = bja.auY().getSkinThemeColor();
        if (z) {
            color = ContextCompat.getColor(getContext(), R.color.white);
        } else {
            color = ContextCompat.getColor(getContext(), ba.f.light_mode_color);
        }
        ColorStateList s = bgr.s(R.attr.state_selected, color, skinThemeColor);
        this.csf.setTextColor(s);
        bhs.a(this.csh, s);
        bhs.a(this.csf, s);
        bhs.a(this.csc, color);
        bhs.a(this.csd, color);
    }

    @Override // def.bjg
    public void onSkinChanged() {
        dV(this.csk);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        bja.auY().a(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        bja.auY().b(this);
    }

    private void setHomeButtonState(boolean z) {
        if (this.csf.isSelected() != z) {
            this.csf.setSelected(z);
            this.csf.setText(z ? ba.q.workspace_home_screen : ba.q.workspace_home_screen_set);
        }
    }

    public long getCurrentScreenId() {
        Workspace jt = this.pD.jt();
        return jt.ax(jt.getNextPage());
    }

    public void show(boolean z) {
        this.bI = true;
        if (z) {
            setVisibility(0);
            setTranslationY(getHeight() != 0 ? -getHeight() : -getResources().getDimensionPixelOffset(ba.g.workspace_top_menu_size));
            setAlpha(0.0f);
            animate().translationY(0.0f).alpha(1.0f).setDuration(200L);
        } else {
            setVisibility(0);
            setAlpha(1.0f);
            setTranslationY(0.0f);
        }
        setState(0);
        ko();
    }

    public void dW(boolean z) {
        this.bI = false;
        if (z) {
            animate().translationY(-getHeight()).alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.topmenu.-$$Lambda$TopMenuBar$RJ12HcEo_xqJAtpD-gPhoueSTt4
                @Override // java.lang.Runnable
                public final void run() {
                    TopMenuBar.this.alV();
                }
            });
        } else {
            setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void alV() {
        setVisibility(8);
    }

    private void setState(int i) {
        if (this.mState == i) {
            return;
        }
        this.mState = i;
        if (this.mState == 0) {
            this.csc.setVisibility(0);
            this.csd.setVisibility(0);
            this.cse.setVisibility(0);
            this.csg.setVisibility(8);
            return;
        }
        if (this.mState == 1) {
            this.csc.setVisibility(8);
            this.csd.setVisibility(8);
            this.cse.setVisibility(8);
            this.csg.setVisibility(0);
        }
    }

    public void setup(Workspace workspace) {
        workspace.a((as.a) this);
        workspace.a((as.b) this);
    }

    @Override // com.android.launcher3.as.a
    public void d(@NonNull View view, int i) {
        if (this.bI) {
            setState(1);
            this.csg.setActive(true);
        }
    }

    @Override // com.android.launcher3.as.a
    public void hk() {
        if (this.bI) {
            setState(0);
            this.csg.setActive(false);
            ko();
        }
    }

    public void ko() {
        if (this.bI) {
            setHomeButtonState(getCurrentScreenId() == bf.ak(getContext()));
        }
    }

    @Override // com.android.launcher3.as.b
    public boolean o(@NonNull View view) {
        if (!(view instanceof CellLayout)) {
            return false;
        }
        CellLayout cellLayout = (CellLayout) view;
        boolean z = cellLayout.getShortcutsAndWidgets().getChildCount() == 0;
        long c = this.pD.jt().c(cellLayout);
        if (c == bf.ak(this.pD)) {
            bht.K(this.pD, ba.q.workspace_remove_home_screen_tip);
            return false;
        }
        if (z) {
            d(cellLayout, c);
        } else {
            c(cellLayout, c);
        }
        return z;
    }

    private void c(@NonNull final CellLayout cellLayout, final long j) {
        new bfz.a(this.pD).nR(ba.h.ic_image_tip_alert).nO(ba.q.workspace_remove_screen_tip).b(R.string.cancel, (DialogInterface.OnClickListener) null).a("删除", new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.topmenu.-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                TopMenuBar.this.a(cellLayout, j, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(CellLayout cellLayout, long j, DialogInterface dialogInterface, int i) {
        d(cellLayout, j);
    }

    private void d(@NonNull final CellLayout cellLayout, final long j) {
        PropertyValuesHolder ofFloat = PropertyValuesHolder.ofFloat("alpha", 0.0f);
        PropertyValuesHolder ofFloat2 = PropertyValuesHolder.ofFloat("backgroundAlpha", 0.0f);
        final Runnable runnable = new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.topmenu.-$$Lambda$TopMenuBar$6inusbWgmenpq_Xvn-_IV6qbZOw
            @Override // java.lang.Runnable
            public final void run() {
                TopMenuBar.this.f(cellLayout, j);
            }
        };
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(cellLayout, ofFloat, ofFloat2);
        ofPropertyValuesHolder.setDuration(150L);
        ofPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.topmenu.TopMenuBar.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (runnable != null) {
                    runnable.run();
                }
            }
        });
        ofPropertyValuesHolder.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public void f(@NonNull CellLayout cellLayout, long j) {
        bjm.d(TAG, "doDeleteScreen...");
        Workspace jt = this.pD.jt();
        jt.setIsDragToRemove(true);
        jt.e(cellLayout);
        jt.setIsDragToRemove(false);
        if (j == 1000) {
            ((MimikkoLauncher) this.pD).ch(j);
        }
        alU();
    }

    private void alU() {
        azo.a(this.pD, this.cse);
    }

    @Override // com.android.launcher3.as.b
    public void p(@NonNull View view) {
        this.csh.setSelected(true);
    }

    @Override // com.android.launcher3.as.b
    public void r(@NonNull View view) {
        this.csh.setSelected(false);
    }

    @Override // com.android.launcher3.as.b
    public void g(Rect rect) {
        this.csg.getGlobalVisibleRect(rect);
    }

    @Override // com.android.launcher3.as.b
    public boolean t(@NonNull View view) {
        if (view instanceof CellLayout) {
            this.pD.jq().a(((CellLayout) view).getShortcutsAndWidgets(), this.mTempRect);
        } else {
            this.pD.jq().a(view, this.mTempRect);
        }
        int centerY = (this.mTempRect.centerY() * 2) / 5;
        this.pD.jq().a(this.csg, this.mTempRect);
        return centerY <= this.mTempRect.centerY();
    }
}
