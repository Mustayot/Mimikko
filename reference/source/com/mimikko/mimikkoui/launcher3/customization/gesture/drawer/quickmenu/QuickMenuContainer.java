package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu;

import android.animation.Animator;
import android.content.Context;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.android.launcher3.ba;
import com.daimajia.swipe.util.Attributes;
import com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.QuickMenuPoolView;
import com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.a;
import def.atr;
import def.bgl;
import def.bij;
import java.util.List;

/* loaded from: classes2.dex */
public class QuickMenuContainer extends RelativeLayout implements QuickMenuPoolView.a, a.InterfaceC0061a, a.c, bij {
    private static final String TAG = "QuickMenuContainer";
    private RecyclerView coH;
    private QuickMenuPoolView coI;
    private View coJ;
    private ImageView coK;
    private boolean coL;
    private a coM;
    private e coN;
    private int coO;
    private int[] coP;
    private d coQ;
    private Runnable coR;
    private Runnable coS;
    private Animator mAnimator;

    @Override // def.bij
    public void fB(String str) {
    }

    @Override // def.bij
    public void onFinish() {
    }

    public void onHide() {
    }

    public void onResume() {
    }

    public QuickMenuContainer(Context context) {
        super(context);
        this.coL = false;
        this.coO = 0;
        this.coP = new int[2];
        init();
    }

    public QuickMenuContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.coL = false;
        this.coO = 0;
        this.coP = new int[2];
        init();
    }

    public QuickMenuContainer(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.coL = false;
        this.coO = 0;
        this.coP = new int[2];
        init();
    }

    private void init() {
        abY();
        aca();
        acf();
    }

    public void setQuickMenuManager(d dVar) {
        this.coQ = dVar;
    }

    public void setQuickPoolOpenedRunnable(Runnable runnable) {
        this.coR = runnable;
    }

    public void setQuickPoolClosedRunnable(Runnable runnable) {
        this.coS = runnable;
    }

    @Override // def.bij
    public void abY() {
        setClipChildren(false);
        LayoutInflater.from(getContext()).inflate(ba.m.layout_launcher_quick_menu, this);
        this.coH = (RecyclerView) findViewById(ba.j.quick_menu_container_list);
        this.coH.setLayoutManager(new LinearLayoutManager(getContext()));
        this.coI = (QuickMenuPoolView) findViewById(ba.j.quick_menu_container_pool);
        this.coI.setLayoutManager(new LinearLayoutManager(getContext()));
        this.coJ = findViewById(ba.j.quick_menu_container_mask);
        this.coK = (ImageView) findViewById(ba.j.iv_settings);
        this.coK.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$QuickMenuContainer$Z4yYoeKhWrdoDnP0aUIwLNFG-AI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                QuickMenuContainer.this.aK(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        atr.XL().eA("/launcher_settings/quick_menu_setting").cn(getContext());
    }

    @Override // def.bij
    public void aca() {
        this.coM = new a(getContext());
        this.coM.a((a.InterfaceC0061a) this);
        this.coM.a(Attributes.Mode.Single);
        this.coM.a((a.c) this);
        this.coN = new e(getContext());
        this.coH.getItemAnimator().setChangeDuration(0L);
        this.coH.setAdapter(this.coM);
        this.coI.setAdapter(this.coN);
        this.coI.setListener(this);
        this.coM.setData(f.akI().ek(getContext()));
        this.coN.setData(f.akI().d(getContext(), this.coM.getData()));
        setVisibility(8);
        setFitsSystemWindows(true);
        akt();
    }

    public void setPreviewState(boolean z) {
        this.coM.setPreviewState(z);
        if (z) {
            this.coJ.setVisibility(8);
        }
    }

    private void dN(boolean z) {
        if (this.coK.getTag() == Boolean.TRUE) {
            return;
        }
        this.coK.setTag(Boolean.TRUE);
        this.coK.setVisibility(0);
        if (z) {
            this.coK.setAlpha(0.0f);
            this.coK.animate().alpha(1.0f);
        } else {
            this.coK.setAlpha(1.0f);
        }
    }

    private void dO(boolean z) {
        if (this.coK.getTag() != Boolean.TRUE) {
            return;
        }
        this.coK.setTag(Boolean.FALSE);
        if (z) {
            this.coK.animate().alpha(0.0f).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$QuickMenuContainer$2GXHZ63ombZ6b8bOB1JmcdFx8TQ
                @Override // java.lang.Runnable
                public final void run() {
                    QuickMenuContainer.this.akz();
                }
            });
        } else {
            this.coK.setAlpha(0.0f);
            this.coK.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void akz() {
        this.coK.setVisibility(8);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.a.c
    public void k(ViewGroup viewGroup) {
        dN(true);
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.a.c
    public void l(ViewGroup viewGroup) {
        List<Integer> Gd = this.coM.Gd();
        boolean z = false;
        if (!Gd.isEmpty() && (Gd.size() != 1 || (Gd.get(0).intValue() != -1 && Gd.get(0).intValue() != this.coH.indexOfChild(viewGroup)))) {
            z = true;
        }
        bgl.d(TAG, "onItemClose: hasOpenItem=" + z);
        if (z) {
            return;
        }
        dO(true);
    }

    public RecyclerView getQuickMenuRecyclerView() {
        return this.coH;
    }

    public RecyclerView getQuickMenuPoolView() {
        return this.coI;
    }

    @Override // def.bij
    public void acf() {
        setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$QuickMenuContainer$mSdNoiZrbSarVvcCPfxtOutdfIw
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                QuickMenuContainer.this.aU(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        if (this.coQ != null) {
            this.coQ.ly(this.coQ.akk().get(0).intValue());
        }
    }

    public void setItemOperateCallback(a.b bVar) {
        if (this.coM != null) {
            this.coM.setItemOperateCallback(bVar);
        }
    }

    public boolean aks() {
        return this.coL;
    }

    public void setEditting(boolean z) {
        this.coL = z;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.a.InterfaceC0061a
    public void a(View view, c cVar) {
        if (aku()) {
            return;
        }
        this.coO = this.coM.a(cVar);
        view.getLocationOnScreen(this.coP);
        setEditting(true);
        this.coM.dM(true);
        this.coN.setData(f.akI().d(getContext(), this.coM.getData()));
        int itemCount = this.coN.getItemCount() / 2;
        int akH = (itemCount - (itemCount % this.coN.akH())) + this.coN.a(cVar);
        this.coI.setTranslationX(this.coI.getMeasuredWidth());
        this.coI.setAlpha(0.0f);
        this.coI.setVisibility(0);
        this.coI.scrollToPositionWithOffset(akH, this.coP[1]);
        this.coI.animate().withLayer().translationX(0.0f).alpha(1.0f).setDuration(200L).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$QuickMenuContainer$L3Aw6yltJezqHqpm3HHex-qB_5k
            @Override // java.lang.Runnable
            public final void run() {
                QuickMenuContainer.this.aky();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aky() {
        if (this.coR != null) {
            this.coR.run();
        }
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.QuickMenuPoolView.a
    public void lA(int i) {
        this.coM.a(this.coO, this.coN.lz(i));
    }

    public void agG() {
        akt();
    }

    private void akt() {
        setEditting(false);
        this.coM.dM(false);
        this.coI.setVisibility(8);
        this.coM.Gc();
    }

    public void b(final int i, final Runnable runnable) {
        if (aku()) {
            return;
        }
        bh();
        setVisibility(0);
        this.coJ.setAlpha(0.0f);
        post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$QuickMenuContainer$VkzKNQz_c_O5g7RhPIk4Qh9Zv9U
            @Override // java.lang.Runnable
            public final void run() {
                QuickMenuContainer.this.d(i, runnable);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(int i, Runnable runnable) {
        this.mAnimator = b.a(i, true, this.coJ, this.coH, runnable);
        this.mAnimator.start();
    }

    public void c(int i, Runnable runnable) {
        if (aku()) {
            return;
        }
        bh();
        dO(true);
        this.coM.Gc();
        this.mAnimator = b.a(i, false, this.coJ, this.coH, runnable);
        this.mAnimator.start();
    }

    private boolean aku() {
        return this.mAnimator != null && this.mAnimator.isRunning();
    }

    private void bh() {
        if (this.mAnimator != null && this.mAnimator.isRunning()) {
            bgl.d(TAG, "cancelAnimation: ");
            this.mAnimator.cancel();
        }
        this.mAnimator = null;
    }

    private void akv() {
        setEditting(false);
        this.coM.dM(false);
        this.coI.animate().withLayer().translationX(this.coI.getMeasuredWidth()).alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$QuickMenuContainer$RRg55Gg8WBBAOiQxHoxDbKALwUU
            @Override // java.lang.Runnable
            public final void run() {
                QuickMenuContainer.this.akx();
            }
        }).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$QuickMenuContainer$CA2P2QFy6wV7y8da-h8GpfzAGug
            @Override // java.lang.Runnable
            public final void run() {
                QuickMenuContainer.this.akw();
            }
        });
        this.coM.Gc();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void akx() {
        this.coI.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void akw() {
        if (this.coS != null) {
            this.coS.run();
        }
    }

    public boolean onBackPressed() {
        if (!aks()) {
            return false;
        }
        akv();
        return true;
    }
}
