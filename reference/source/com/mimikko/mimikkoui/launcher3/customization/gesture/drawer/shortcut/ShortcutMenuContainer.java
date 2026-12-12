package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut;

import android.animation.Animator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.support.annotation.Nullable;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.animation.AnimationUtils;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.android.launcher3.ba;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import def.atr;
import def.bgl;
import def.bgt;
import def.bhk;
import def.bhs;
import def.bht;
import def.bhw;
import def.bhx;
import def.bij;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* loaded from: classes2.dex */
public class ShortcutMenuContainer extends RelativeLayout implements bij {
    private static final int MODE_NORMAL = 1;
    private static final String TAG = "ShortcutMenuContainer";
    private static final int cpI = 10;
    private static final long cpJ = 500;
    private static final long cpK = 500;
    private static final int cpL = 2;
    private static final int cpM = 3;
    private static final int cpf = 11;
    private int bVQ;
    private int bVR;
    View coJ;
    private boolean cox;
    ImageView cpN;
    RecyclerView cpO;
    RecyclerView cpP;
    ImageView cpQ;
    com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a cpR;
    ShortcutMenuPoolAdapter cpS;
    TextView cpT;
    ImageView cpU;
    View cpV;
    View cpW;
    View cpX;
    private com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cpY;
    private com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cpZ;
    private int cqa;
    d cqb;
    e cqc;
    private boolean cqd;
    private boolean cqe;
    private Animator cqf;
    private boolean cqg;
    private List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> cqh;
    private Animator mAnimator;
    private int mMode;

    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface b {
    }

    @Override // def.bij
    public void onFinish() {
    }

    public void setShortcutMenuManager(d dVar) {
        this.cqb = dVar;
    }

    public ShortcutMenuContainer(Context context) {
        this(context, null);
    }

    public ShortcutMenuContainer(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ShortcutMenuContainer(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mMode = 1;
        this.cqd = false;
        this.cqe = false;
        this.cqh = new ArrayList();
        this.cqc = e.alm();
        Point gj = bhk.gj(getContext());
        this.bVQ = gj.x;
        this.bVR = gj.y;
        abY();
        aca();
        acf();
        setVisibility(4);
        setFitsSystemWindows(true);
        post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$At5w62q5YA20pS0T0OwdUi4mUMA
            @Override // java.lang.Runnable
            public final void run() {
                ShortcutMenuContainer.this.afE();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        if (this.cox) {
            return;
        }
        setVisibility(8);
    }

    public void setIsPreview(boolean z) {
        this.cox = z;
        akX();
        if (this.cox) {
            this.coJ.setVisibility(8);
            this.cpO.setItemAnimator(null);
        }
    }

    @Override // def.bij
    public void abY() {
        setClipToPadding(false);
        setClipChildren(false);
        LayoutInflater.from(getContext()).inflate(ba.m.layout_launcher_shortcut_menu, this);
        this.coJ = findViewById(ba.j.mask_view);
        this.cpN = (ImageView) findViewById(ba.j.iv_shortcut_settings);
        this.cpO = (RecyclerView) findViewById(ba.j.rlv_shortcut_menu);
        this.cpP = (RecyclerView) findViewById(ba.j.rlv_shortcut_menu_pool);
        this.cpQ = (ImageView) findViewById(ba.j.iv_shortcut_app_icon);
        this.cpT = (TextView) findViewById(ba.j.tv_shortcut_normal_mode_tip);
        this.cpU = (ImageView) findViewById(ba.j.iv_shortcut_del_tip);
        this.cpW = findViewById(ba.j.layout_shortcut_menu_pool);
        this.cpV = findViewById(ba.j.layout_shortcut_edit_mode_tip);
        this.cpX = findViewById(ba.j.layout_shortcut_menu_pool_parent);
    }

    @Override // def.bij
    public void aca() {
        this.cpO.setHasFixedSize(true);
        this.cpR = new com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a();
        this.cpO.setLayoutManager(c(this.cpR.getData(), false));
        this.cpO.addItemDecoration(new c(bgt.dip2px(getContext(), 5.0f)));
        this.cpR.aB(this.cqc.eo(getContext()));
        this.cpO.setAdapter(this.cpR);
        new ItemTouchHelper(new a(this.cpR)).attachToRecyclerView(this.cpO);
        this.cpP.setHasFixedSize(true);
        this.cpS = new ShortcutMenuPoolAdapter();
        this.cpP.addItemDecoration(new c(bgt.dip2px(getContext(), 10.0f)));
        this.cpP.setAdapter(this.cpS);
        this.cpP.setLayoutManager(c(this.cpS.getData(), true));
        this.cpX.setVisibility(8);
        akO();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        akQ();
    }

    @Override // def.bij
    public void acf() {
        setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$lsBdpA9c0VdP1NAplQXBJhWC0S4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShortcutMenuContainer.this.aL(view);
            }
        });
        this.cpN.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$Aojqzf5gM_-PYLIEITqnKyQThCE
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShortcutMenuContainer.this.aU(view);
            }
        });
        this.cpU.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$K_HPRIbKmiRsPsGVOCQwnroq6Yc
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShortcutMenuContainer.this.aT(view);
            }
        });
        this.cpR.a(new a.c() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$WuxC_zo2bK-5SYDNOFhLL9IACXU
            @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a.c
            public final void onItemClick(a aVar, View view, int i) {
                ShortcutMenuContainer.this.c(aVar, view, i);
            }
        });
        this.cpR.a(new a.d() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$gmnX4gcLE_yFYBJwhRN5icjHKY4
            @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a.d
            public final void onItemLongClick(a aVar, View view, int i) {
                ShortcutMenuContainer.this.b(aVar, view, i);
            }
        });
        this.cpR.a(new a.b() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$_GijcPLo2-8jsCsdLJub-6TqVAk
            @Override // com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a.b
            public final void onItemClickDelete(a aVar, View view, int i) {
                ShortcutMenuContainer.this.a(aVar, view, i);
            }
        });
        this.cpS.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$9nP9N5q_Ckh-Rg_r84X1nwtcSuk
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                ShortcutMenuContainer.this.f(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        akS();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aT(View view) {
        akR();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a aVar, View view, int i) {
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c lB;
        if (aku() || !isEnabled() || (lB = aVar.lB(i)) == null) {
            return;
        }
        if (!aVar.aks()) {
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.a(getContext(), view, lB.getPath(), lB.getPackageName(), lB.getClassName(), lB.getLabel());
        } else {
            a(lB, i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a aVar, View view, int i) {
        if (aku() || !isEnabled() || aVar.lB(i) == null || aVar.aks()) {
            return;
        }
        akN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a aVar, View view, int i) {
        if (!aku() && isEnabled() && aVar.aks()) {
            if (aVar.getData().size() <= 2) {
                bht.K(getContext(), ba.q.shortcut_menu_min_item);
            } else if (aVar.lB(i) != null) {
                aVar.remove(i);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        int indexOf;
        if (aku()) {
            return;
        }
        List data = baseQuickAdapter.getData();
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar = (com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c) baseQuickAdapter.getItem(i);
        if (cVar != null && (indexOf = this.cpR.getData().indexOf(this.cpZ)) >= 0) {
            this.cqh.clear();
            this.cqh.addAll(this.cpR.getData());
            this.cqh.remove(this.cpZ);
            this.cqh.add(indexOf, cVar);
            if (!e.aC(this.cqh)) {
                fB(getContext().getString(ba.q.shortcut_menu_no_replace));
                return;
            }
            data.remove(cVar);
            if (this.cpY != null && this.cpY.alg()) {
                data.add(i, this.cpY);
                baseQuickAdapter.notifyItemChanged(i);
            } else {
                baseQuickAdapter.notifyItemRemoved(i);
            }
            this.cpY = cVar;
            a(this.cpY);
        }
    }

    @Override // def.bij
    public void fB(String str) {
        bht.a(getContext(), str);
    }

    public void setIsShowAppLabel(boolean z) {
        this.cpR.setIsShowAppLabel(z);
        if (this.cox) {
            this.cpR.notifyItemRangeChanged(0, this.cpR.getItemCount());
        } else {
            this.cpR.notifyDataSetChanged();
        }
    }

    public boolean afS() {
        return this.cpR.afS();
    }

    public boolean akM() {
        return this.mMode == 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void akN() {
        this.mMode = 2;
        this.cpR.setEditting(true);
        if (!this.cqc.ev(getContext())) {
            this.cqc.ex(getContext());
        }
        akW();
        akX();
        akY();
        post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$apEPEa5jM9cVIWvTa-TWSDFpGR8
            @Override // java.lang.Runnable
            public final void run() {
                ShortcutMenuContainer.this.akZ();
            }
        });
    }

    private void akO() {
        this.mMode = 1;
        this.cpR.setEditting(false);
        akW();
        akX();
        akY();
        post(new $$Lambda$ShortcutMenuContainer$LFfVfP_jOA8i07LTfhrFVCxZQAE(this));
    }

    private void a(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar, int i) {
        this.mMode = 3;
        List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> e = this.cqc.e(getContext(), this.cpR.getData());
        this.cpY = cVar;
        this.cpZ = cVar;
        this.cqa = i;
        this.cpS.replaceData(e);
        a(this.cpY);
        akW();
        akX();
        akT();
        akY();
        post(new $$Lambda$ShortcutMenuContainer$LFfVfP_jOA8i07LTfhrFVCxZQAE(this));
    }

    private void akP() {
        if (this.cpY != null) {
            this.cpR.a(this.cqa, this.cpY);
            this.cpY = null;
        }
        akU();
    }

    private void akQ() {
        bgl.d(TAG, "doExit()");
        if (aku()) {
            return;
        }
        if (this.mMode == 1) {
            if (this.cqb != null) {
                this.cqb.ly(this.cqb.akk().get(0).intValue());
            }
        } else if (this.mMode == 2) {
            akO();
        } else if (this.mMode == 3) {
            akP();
        }
    }

    private void akR() {
        if (aku() || this.cqc.ew(getContext())) {
            return;
        }
        if (this.cpV.getVisibility() != 8) {
            this.cpV.setVisibility(8);
        }
        this.cqc.ey(getContext());
    }

    private void akS() {
        if (aku()) {
            return;
        }
        if (this.mMode == 2) {
            atr.XL().eA("/launcher_settings/quick_menu_setting").cn(getContext());
        } else if (this.mMode == 3) {
            akP();
        }
    }

    private void akT() {
        if (akV()) {
            return;
        }
        this.cqf = null;
        this.cpW.post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$kyqx6zgK3CbQTvyKQHPXX2_wdSs
            @Override // java.lang.Runnable
            public final void run() {
                ShortcutMenuContainer.this.ale();
            }
        });
        this.cqf = com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.b.a(true, (View) this.cpO, this.cpV, this.cpX, (Runnable) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ale() {
        this.cpW.setBackground(getBlurBackground());
    }

    private void akU() {
        if (akV()) {
            return;
        }
        this.cqf = null;
        this.cqf = com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.b.a(false, (View) this.cpO, this.cpV, this.cpX, new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.ShortcutMenuContainer.1
            @Override // java.lang.Runnable
            public void run() {
                ShortcutMenuContainer.this.akN();
            }
        });
    }

    private boolean akV() {
        return this.cqf != null && this.cqf.isRunning();
    }

    private boolean aku() {
        return this.cqe || alb() || akV();
    }

    private void akW() {
        if (akM()) {
            this.cpN.setVisibility(4);
            return;
        }
        if (this.cpN.getVisibility() != 0) {
            this.cpN.setVisibility(0);
        }
        this.cpN.setImageResource(this.mMode == 3 ? ba.h.ic_delete_no_bg : ba.h.ic_setting_white_20dp);
    }

    private void akX() {
        if (!akM() || this.cox) {
            this.cpT.setVisibility(8);
        } else {
            if (this.cqc.ev(getContext())) {
                return;
            }
            this.cpT.setVisibility(0);
        }
    }

    private void akY() {
        if (this.mMode != 2) {
            if (this.cpV.getVisibility() != 8) {
                this.cpV.setVisibility(8);
            }
            this.cpV.clearAnimation();
        } else {
            if (this.cqc.ew(getContext())) {
                return;
            }
            if (this.cpV.getVisibility() != 0) {
                this.cpV.setVisibility(0);
            }
            this.cpV.startAnimation(AnimationUtils.loadAnimation(getContext(), ba.a.shortcut_menu_shake));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void akZ() {
        if (this.cqd) {
            return;
        }
        this.cqd = true;
        int childCount = this.cpO.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = this.cpO.getChildAt(i);
            if (childAt != null) {
                childAt.startAnimation(AnimationUtils.loadAnimation(getContext(), ba.a.shortcut_menu_shake));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ala() {
        if (this.cqd) {
            this.cqd = false;
            int childCount = this.cpO.getChildCount();
            for (int i = 0; i < childCount; i++) {
                View childAt = this.cpO.getChildAt(i);
                if (childAt != null) {
                    childAt.clearAnimation();
                }
            }
        }
    }

    private void a(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar) {
        this.cpQ.setImageResource(cVar.getIconResId());
        bhs.x(this.cpQ, cVar.qF());
        int dip2px = bgt.dip2px(getContext(), 10.0f);
        int dip2px2 = bgt.dip2px(getContext(), 21.0f);
        if (cVar.alh()) {
            this.cpQ.setPadding(dip2px, dip2px2, dip2px, dip2px);
        } else if (cVar.ali() || cVar.alj()) {
            this.cpQ.setPadding(dip2px, dip2px, dip2px, dip2px);
        }
    }

    private Drawable getBlurBackground() {
        Bitmap E = bhw.E(bhw.gv(getContext()));
        if (E == null) {
            return new ColorDrawable(getResources().getColor(ba.f.contentBackgroundCustom));
        }
        int[] iArr = new int[2];
        this.cpW.getLocationOnScreen(iArr);
        int i = iArr[0];
        int i2 = iArr[1];
        int i3 = this.bVQ - i;
        int i4 = this.bVR - i2;
        if (i < 0 || i2 < 0 || i3 <= 0 || i4 <= 0) {
            return new ColorDrawable(getResources().getColor(ba.f.contentBackgroundCustom));
        }
        if (E.getWidth() != this.bVQ || E.getWidth() != this.bVR) {
            E = Bitmap.createScaledBitmap(E, this.bVQ, this.bVR, true);
        }
        Bitmap a2 = bhx.a(getContext(), Bitmap.createBitmap(E, i, i2, i3, i4), 10, 0.125f);
        Bitmap createBitmap = Bitmap.createBitmap(a2.getWidth(), a2.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint(1);
        canvas.drawBitmap(a2, 0.0f, 0.0f, (Paint) null);
        paint.setColor(getResources().getColor(ba.f.backgroundAeroDark));
        canvas.drawRect(0.0f, 0.0f, createBitmap.getWidth(), createBitmap.getHeight(), paint);
        paint.setColor(getResources().getColor(ba.f.contentBackgroundCustom));
        canvas.drawRect(0.0f, 0.0f, createBitmap.getWidth(), createBitmap.getHeight(), paint);
        return new BitmapDrawable(getResources(), createBitmap);
    }

    private RecyclerView.LayoutManager c(final List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> list, final boolean z) {
        GridLayoutManager gridLayoutManager = new GridLayoutManager(getContext(), 4) { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.ShortcutMenuContainer.2
            @Override // android.support.v7.widget.LinearLayoutManager, android.support.v7.widget.RecyclerView.LayoutManager
            public boolean canScrollVertically() {
                return z && super.canScrollVertically();
            }
        };
        gridLayoutManager.setSpanSizeLookup(new GridLayoutManager.SpanSizeLookup() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.ShortcutMenuContainer.3
            @Override // android.support.v7.widget.GridLayoutManager.SpanSizeLookup
            public int getSpanSize(int i) {
                com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar;
                if (i < 0 || i >= list.size() || (cVar = (com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c) list.get(i)) == null) {
                    return 1;
                }
                return cVar.getSpan();
            }
        });
        return gridLayoutManager;
    }

    public boolean onBackPressed() {
        if (aku()) {
            return true;
        }
        if (this.mMode == 2) {
            akO();
            return true;
        }
        if (this.mMode != 3) {
            return false;
        }
        akP();
        return true;
    }

    public boolean lC(final int i) {
        if (alb()) {
            return false;
        }
        bh();
        setVisibility(0);
        this.cpT.setVisibility(8);
        this.coJ.setAlpha(0.0f);
        post(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$P4gVxIzoTRiFimO9iMi4G8tscLc
            @Override // java.lang.Runnable
            public final void run() {
                ShortcutMenuContainer.this.lE(i);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lE(int i) {
        this.mAnimator = com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.b.a(i, true, this.coJ, this.cpO, new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$bMU950nfD4MqG1huzh51ucHTDUM
            @Override // java.lang.Runnable
            public final void run() {
                ShortcutMenuContainer.this.ald();
            }
        });
        this.mAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ald() {
        int indexOf;
        bgl.d(TAG, "animateShow end: ");
        akO();
        if (e.alm().et(getContext())) {
            bgl.d(TAG, "animateShow: checkBangumiCover = true");
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c es = e.alm().es(getContext());
            if (es == null || (indexOf = this.cpR.getData().indexOf(es)) == -1) {
                return;
            }
            this.cpR.notifyItemChanged(indexOf);
        }
    }

    @Override // android.widget.RelativeLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        this.cqg = true;
    }

    public boolean lD(int i) {
        if (alb()) {
            return false;
        }
        bh();
        this.mAnimator = com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.b.a(i, false, this.coJ, this.cpO, new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.-$$Lambda$ShortcutMenuContainer$jz07IdrfZEOeEOKz7wLYbzyumkc
            @Override // java.lang.Runnable
            public final void run() {
                ShortcutMenuContainer.this.alc();
            }
        });
        this.mAnimator.start();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void alc() {
        setVisibility(8);
    }

    private void bh() {
        if (this.mAnimator != null && this.mAnimator.isRunning()) {
            bgl.d(TAG, "cancelAnimation: ");
            this.mAnimator.cancel();
        }
        this.mAnimator = null;
    }

    private boolean alb() {
        return this.mAnimator != null && this.mAnimator.isRunning();
    }

    class a extends ItemTouchHelper.Callback {
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a cql;
        boolean cqm;
        long cqn;

        @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
        public void onSwiped(RecyclerView.ViewHolder viewHolder, int i) {
        }

        public a(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.a aVar) {
            this.cql = aVar;
        }

        @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
        public int getMovementFlags(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder) {
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c lB = this.cql.lB(viewHolder.getAdapterPosition());
            return makeMovementFlags((lB == null || !lB.alg()) ? 0 : 51, 0);
        }

        @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
        public boolean onMove(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, RecyclerView.ViewHolder viewHolder2) {
            int adapterPosition = viewHolder.getAdapterPosition();
            int adapterPosition2 = viewHolder2.getAdapterPosition();
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c lB = this.cql.lB(adapterPosition);
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c lB2 = this.cql.lB(adapterPosition2);
            if (lB == null || lB2 == null || lB.alj() || lB2.alj()) {
                return false;
            }
            ShortcutMenuContainer.this.cqh.clear();
            ShortcutMenuContainer.this.cqh.addAll(this.cql.getData());
            if (adapterPosition < adapterPosition2) {
                int i = adapterPosition;
                while (i < adapterPosition2) {
                    int i2 = i + 1;
                    Collections.swap(this.cql.getData(), i, i2);
                    i = i2;
                }
            } else {
                for (int i3 = adapterPosition; i3 > adapterPosition2; i3--) {
                    Collections.swap(this.cql.getData(), i3, i3 - 1);
                }
            }
            int aD = e.aD(this.cql.getData());
            if (aD > 16) {
                bgl.d(ShortcutMenuContainer.TAG, "onMove: checkCountValid=false");
                this.cql.getData().clear();
                this.cql.getData().addAll(ShortcutMenuContainer.this.cqh);
                if (SystemClock.uptimeMillis() - this.cqn > UserCardPresenter.cxy) {
                    this.cqn = SystemClock.uptimeMillis();
                    bht.K(recyclerView.getContext(), ba.q.shortcut_menu_no_replace);
                }
                return false;
            }
            List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c> data = this.cql.getData();
            int size = data.size() - 1;
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.shortcut.c cVar = data.get(size);
            if (aD == 16) {
                if (cVar.alj()) {
                    data.remove(size);
                    this.cql.notifyItemRemoved(size);
                }
            } else if (!cVar.alj()) {
                data.add(e.alm().ep(ShortcutMenuContainer.this.getContext()));
                this.cql.notifyItemInserted(size + 1);
            }
            this.cql.notifyItemMoved(adapterPosition, adapterPosition2);
            this.cqm = true;
            return true;
        }

        @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
        public boolean isLongPressDragEnabled() {
            return this.cql != null && this.cql.aks();
        }

        @Override // android.support.v7.widget.helper.ItemTouchHelper.Callback
        public void onSelectedChanged(RecyclerView.ViewHolder viewHolder, int i) {
            super.onSelectedChanged(viewHolder, i);
            bgl.d(ShortcutMenuContainer.TAG, "onSelectedChanged: actionState=" + i + ", mDataChanged=" + this.cqm);
            if (i == 0 && this.cqm) {
                this.cql.akJ();
                this.cqm = false;
            }
        }
    }

    class c extends RecyclerView.ItemDecoration {
        int cqo;

        public c(int i) {
            this.cqo = i;
        }

        @Override // android.support.v7.widget.RecyclerView.ItemDecoration
        public void getItemOffsets(Rect rect, View view, RecyclerView recyclerView, RecyclerView.State state) {
            if (recyclerView.getLayoutManager() instanceof GridLayoutManager) {
                int i = this.cqo / 2;
                rect.set(i, i, i, i);
            }
        }
    }
}
