package com.mimikko.mimikkoui.task.ui;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.IBinder;
import android.os.SystemClock;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.support.v4.content.ContextCompat;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.d;
import def.bgl;
import def.bgt;
import def.bhk;
import def.bhm;
import def.bho;

/* compiled from: GuideMask.java */
/* loaded from: classes2.dex */
public class b implements com.mimikko.mimikkoui.task.c {
    private static final String TAG = "GuideMask";
    public static final long cCp = 500;
    private static final long cPU = 1200;
    private TaskEvent cPI;
    private int cPV;
    private int cPW;
    private ImageView cPY;
    private Drawable cPZ;
    private Point cQa;
    private int cQb;
    private ImageView cQc;
    private Drawable cQd;
    private Point cQe;
    private int cQf;
    private TextView cQg;
    private CharSequence cQh;
    private Point cQi;
    private int cQj;
    private int cQk;
    private int cQl;
    private GuideMaskLayout cQm;
    private RelativeLayout cQn;
    private View cQo;
    private int cQr;
    private d cQs;
    private boolean cQt;
    private Window cQu;
    private long cQv;
    private boolean cQx;
    private boolean cQy;
    private Context mContext;
    private ViewGroup mParent;
    private int cQp = 4;
    private boolean cQw = true;
    private boolean HG = false;
    private boolean cQq = true;
    private long cPX = cPU;

    private boolean bK(int i, int i2) {
        return (i & i2) != 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean bT(View view) {
        return true;
    }

    public b(@NonNull Context context, @NonNull TaskEvent taskEvent) {
        this.mContext = context;
        this.cPI = taskEvent;
        this.cPW = taskEvent.max;
        this.cQr = ContextCompat.getColor(context, d.f.guide_task_hot_text_color);
    }

    public b cz(long j) {
        this.cPX = j;
        return this;
    }

    public b nB(int i) {
        this.cQx = this.cPV != i;
        this.cPV = i;
        return this;
    }

    public b a(@NonNull Drawable drawable, int i, int i2, int i3) {
        this.cPZ = drawable;
        this.cQa = new Point(i2, i3);
        this.cQb = i;
        return this;
    }

    public b q(@DrawableRes int i, int i2, int i3, int i4) {
        return a(ContextCompat.getDrawable(this.mContext, i), i2, i3, i4);
    }

    public b b(@Nullable Drawable drawable, int i, int i2, int i3) {
        this.cQd = drawable;
        this.cQe = new Point(i2, i3);
        this.cQf = i;
        return this;
    }

    public b r(@DrawableRes int i, int i2, int i3, int i4) {
        return b(ContextCompat.getDrawable(this.mContext, i), i2, i3, i4);
    }

    public b d(@NonNull String str, int i, int i2, int i3) {
        this.cQh = bho.B(str, this.cQr);
        this.cQi = new Point(i2, i3);
        this.cQj = i;
        return this;
    }

    public b s(@StringRes int i, int i2, int i3, int i4) {
        return d(this.mContext.getString(i), i2, i3, i4);
    }

    public b nC(int i) {
        this.cQk = i;
        return this;
    }

    public b nD(int i) {
        this.cQl = i;
        return this;
    }

    public b nE(int i) {
        this.cQp = i;
        return this;
    }

    public b eB(boolean z) {
        this.cQq = z;
        return this;
    }

    public b eC(boolean z) {
        this.cQt = z;
        return this;
    }

    public b c(Window window) {
        this.cQu = window;
        return this;
    }

    public b asW() {
        this.cQy = true;
        return this;
    }

    private GuideMaskLayout asX() {
        this.cQm = new GuideMaskLayout(this.mContext);
        this.cQm.setId(d.i.guide_mask_view);
        this.cQm.setBackgroundColor(ContextCompat.getColor(this.mContext, d.f.guide_task_mask_color));
        this.cQm.setGuideMask(this);
        this.cQn = new RelativeLayout(this.mContext);
        this.cQm.addView(this.cQn, -1, -1);
        this.cQo = LayoutInflater.from(this.mContext).inflate(d.k.item_layout_guide_step, this.mParent, false);
        this.cQo.findViewById(d.i.tv_back).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$b$k3hHR4BAVqQUP7h6S_QskvCfLyk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                b.this.bV(view);
            }
        });
        this.cQm.addView(this.cQo);
        this.cPY = new ImageView(this.mContext);
        this.cPY.setId(d.i.guide_hot_image);
        this.cQn.addView(this.cPY);
        this.cQc = new ImageView(this.mContext);
        this.cQc.setId(d.i.guide_hot_next_image);
        this.cQn.addView(this.cQc);
        this.cQg = (TextView) LayoutInflater.from(this.mContext).inflate(d.k.item_layout_guide_tip_text, (ViewGroup) this.cQm, false);
        this.cQg.setId(d.i.guide_hot_text);
        this.cQn.addView(this.cQg);
        this.cQm.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$b$jxDcP6hbxPqx_VKgCLE0eoBzwrY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                b.this.bU(view);
            }
        });
        this.cQm.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$b$JaEqLzHMTg4_tboJnOf0JuTTK1U
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                boolean bT;
                bT = b.bT(view);
                return bT;
            }
        });
        return this.cQm;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bV(View view) {
        ate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bU(View view) {
        atf();
    }

    public void a(@NonNull ViewGroup viewGroup, @Nullable d dVar) {
        if (this.cQm == null) {
            this.mParent = viewGroup;
            this.cQm = asX();
            com.mimikko.mimikkoui.task.b.asG().a(this);
            if (this.cQu == null || !asY()) {
                this.mParent.addView(this.cQm, -1, -1);
            }
            this.cQm.setAlpha(0.0f);
            this.cQm.animate().alpha(1.0f).setDuration(500L);
        }
        a(dVar);
    }

    private boolean asY() {
        WindowManager windowManager = this.cQu.getWindowManager();
        IBinder windowToken = this.cQu.getDecorView().getWindowToken();
        if (windowManager == null || windowToken == null) {
            return false;
        }
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        layoutParams.type = 1003;
        layoutParams.token = this.cQu.getDecorView().getWindowToken();
        layoutParams.gravity = 8388659;
        layoutParams.x = 0;
        layoutParams.y = 0;
        layoutParams.format = 1;
        layoutParams.width = bhk.gl(this.mContext);
        layoutParams.height = bhk.gm(this.mContext);
        layoutParams.flags = 262400;
        if (Build.VERSION.SDK_INT >= 28) {
            layoutParams.layoutInDisplayCutoutMode = 1;
            this.cQm.setBackgroundColor(0);
        }
        windowManager.addView(this.cQm, layoutParams);
        return true;
    }

    public void a(@NonNull Activity activity, @Nullable d dVar) {
        if (activity.isDestroyed()) {
            return;
        }
        a((ViewGroup) activity.getWindow().getDecorView().findViewById(R.id.content), dVar);
    }

    public void aa(@NonNull Activity activity) {
        a(activity, (d) null);
    }

    public void s(@NonNull ViewGroup viewGroup) {
        a(viewGroup, (d) null);
    }

    public void a(d dVar) {
        this.cQs = dVar;
        this.cPY.setImageDrawable(this.cPZ);
        this.cPY.setLayoutParams(c(this.cQa));
        if (this.cQd != null) {
            int level = this.cQd.getLevel();
            this.cQc.setVisibility(0);
            this.cQc.setImageDrawable(this.cQd);
            this.cQc.setLayoutParams(atb());
            if (level != 0) {
                this.cQc.setImageLevel(level);
            }
        } else {
            this.cQc.setVisibility(8);
        }
        this.cQg.setText(this.cQh);
        this.cQg.setLayoutParams(atc());
        if (this.cQl != 0) {
            this.cQg.setGravity(this.cQj);
        }
        atd();
        ata();
        asZ();
        if (this.cQw) {
            this.cQv = SystemClock.elapsedRealtime();
        }
        this.cQw = true;
        ati();
        if (this.cQx) {
            this.HG = true;
            this.cQn.animate().alpha(1.0f).setDuration(500L).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$b$ADrqa48aQj4bxVl-cH7YdkMY7W8
                @Override // java.lang.Runnable
                public final void run() {
                    b.this.atk();
                }
            });
        } else {
            this.cQn.setAlpha(1.0f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void atk() {
        this.HG = false;
    }

    private void asZ() {
        if (this.cQt || this.mParent == null) {
            bgl.d(TAG, "cancel touch Event");
            long uptimeMillis = SystemClock.uptimeMillis();
            MotionEvent obtain = MotionEvent.obtain(uptimeMillis, uptimeMillis, 3, 0.0f, 0.0f, 0);
            this.mParent.dispatchTouchEvent(obtain);
            obtain.recycle();
            this.cQt = false;
        }
    }

    private void ata() {
        RelativeLayout.LayoutParams layoutParams;
        boolean z = false;
        if (this.cPV <= 0 || !this.cQq) {
            this.cQo.setVisibility(8);
        } else {
            this.cQo.setVisibility(0);
            TextView textView = (TextView) this.cQo.findViewById(d.i.tv_step);
            TextView textView2 = (TextView) this.cQo.findViewById(d.i.tv_max);
            textView.setText(String.valueOf(this.cPV));
            textView2.setText(String.valueOf(this.cPW));
        }
        if (bK(this.cQp, 192)) {
            z = true;
            int paddingRight = this.cQk != 0 ? this.cQk + this.cQo.getPaddingRight() + this.cQo.getPaddingLeft() : -1;
            int dip2px = bgt.dip2px(this.mContext, 10.0f);
            layoutParams = new RelativeLayout.LayoutParams(paddingRight, -2);
            if (bK(this.cQp, 128)) {
                layoutParams.addRule(3, d.i.guide_hot_text);
                layoutParams.topMargin = dip2px;
            } else {
                layoutParams.addRule(2, d.i.guide_hot_text);
                layoutParams.bottomMargin = dip2px;
            }
            layoutParams.addRule(14);
        } else if (bK(this.cQp, 8)) {
            layoutParams = new RelativeLayout.LayoutParams(-1, -2);
            layoutParams.addRule(12);
            layoutParams.bottomMargin = bgt.dip2px(this.mContext, 20.0f) + (this.cQu != null ? bhm.gs(this.mContext) : 0);
        } else {
            layoutParams = new RelativeLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = bhm.fn(this.mContext);
        }
        this.cQo.setLayoutParams(layoutParams);
        if (z && this.cQo.getParent() != this.cQn) {
            ((ViewGroup) this.cQo.getParent()).removeView(this.cQo);
            this.cQn.addView(this.cQo);
        } else {
            if (z || this.cQo == this.cQm) {
                return;
            }
            ((ViewGroup) this.cQo.getParent()).removeView(this.cQo);
            this.cQm.addView(this.cQo);
        }
    }

    private RelativeLayout.LayoutParams c(Point point) {
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        if (nF(16)) {
            layoutParams.addRule(14);
            layoutParams.setMarginStart(point.x);
        } else if (nF(2)) {
            layoutParams.addRule(21);
            layoutParams.setMarginEnd(point.x);
        } else {
            layoutParams.addRule(20);
            layoutParams.setMarginStart(point.x);
        }
        if (nF(32)) {
            layoutParams.addRule(15);
            layoutParams.topMargin = point.y;
        } else if (nF(8)) {
            layoutParams.addRule(12);
            layoutParams.bottomMargin = point.y;
        } else {
            layoutParams.addRule(10);
            layoutParams.topMargin = point.y;
        }
        return layoutParams;
    }

    private RelativeLayout.LayoutParams atb() {
        RelativeLayout.LayoutParams a = a(d.i.guide_hot_image, this.cQf, this.cQe);
        a(a, this.cQc);
        return a;
    }

    private RelativeLayout.LayoutParams atc() {
        RelativeLayout.LayoutParams a = a(this.cQd != null ? d.i.guide_hot_next_image : d.i.guide_hot_image, this.cQj, this.cQi);
        if (this.cQk != 0) {
            a.width = this.cQk;
        }
        a(a, this.cQg);
        return a;
    }

    @NonNull
    private RelativeLayout.LayoutParams a(int i, int i2, Point point) {
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        if (bK(i2, 32)) {
            layoutParams.addRule(15);
            layoutParams.topMargin = point.y;
        } else if (bK(i2, 64)) {
            layoutParams.addRule(2, i);
            layoutParams.bottomMargin = point.y;
        } else if (bK(i2, 128)) {
            layoutParams.addRule(3, i);
            layoutParams.topMargin = point.y;
        } else if (bK(i2, 4096)) {
            layoutParams.addRule(6, i);
            layoutParams.topMargin = point.y;
        } else if (bK(i2, 8192)) {
            layoutParams.addRule(8, i);
            layoutParams.topMargin = point.y;
        } else if (bK(i2, 8)) {
            layoutParams.addRule(12);
            layoutParams.bottomMargin = point.y;
        } else if (bK(i2, 32768)) {
            layoutParams.addRule(6, i);
        } else {
            layoutParams.addRule(10);
            layoutParams.topMargin = point.y;
        }
        if (bK(i2, 16)) {
            layoutParams.addRule(14);
            layoutParams.setMarginStart(point.x);
        } else if (bK(i2, 256)) {
            layoutParams.addRule(16, i);
            layoutParams.setMarginEnd(point.x);
        } else if (bK(i2, 512)) {
            layoutParams.addRule(17, i);
            layoutParams.setMarginStart(point.x);
        } else if (bK(i2, 1024)) {
            layoutParams.addRule(18, i);
            layoutParams.setMarginStart(point.x);
        } else if (bK(i2, 2048)) {
            layoutParams.addRule(19, i);
            layoutParams.setMarginEnd(point.x);
        } else if (bK(i2, 2)) {
            layoutParams.addRule(21);
            layoutParams.setMarginEnd(point.x);
        } else if (bK(i2, 16384)) {
            layoutParams.addRule(18, i);
        } else {
            layoutParams.addRule(20);
            layoutParams.setMarginStart(point.x);
        }
        return layoutParams;
    }

    private void a(@NonNull RelativeLayout.LayoutParams layoutParams, @NonNull View view) {
        boolean z;
        int measuredHeight;
        int i = view == this.cQc ? this.cQf : this.cQj;
        if (bK(i, 16384)) {
            z = false;
        } else if (!bK(i, 32768)) {
            return;
        } else {
            z = true;
        }
        Drawable drawable = ((view != this.cQc && this.cQd != null) ? this.cQc : this.cPY) == this.cPY ? this.cPZ : this.cQd;
        if (drawable == null) {
            return;
        }
        int intrinsicHeight = z ? drawable.getIntrinsicHeight() : drawable.getIntrinsicWidth();
        if (view == this.cQc) {
            measuredHeight = z ? this.cQd.getIntrinsicHeight() : this.cQd.getIntrinsicWidth();
        } else {
            this.cQg.measure(View.MeasureSpec.makeMeasureSpec(bhk.gl(this.mContext), Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(bhk.gm(this.mContext) / 3, Integer.MIN_VALUE));
            bgl.d(TAG, "resoveCenterOffset Text MeasuredWidth=" + this.cQg.getMeasuredWidth() + " MeasuredHeight=" + this.cQg.getMeasuredHeight());
            measuredHeight = z ? this.cQg.getMeasuredHeight() : this.cQg.getMeasuredWidth();
        }
        int i2 = (intrinsicHeight - measuredHeight) / 2;
        bgl.d(TAG, "resolveCenterOffset offset=" + i2 + ", isVertical=" + z);
        if (z) {
            layoutParams.topMargin = i2;
        } else {
            layoutParams.setMarginStart(i2);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x001f, code lost:
    
        if (r10.cQi.x == 0) goto L11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:4:0x0010, code lost:
    
        if (r10.cQi.x == 0) goto L6;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void atd() {
        int width;
        int i = this.cQj;
        char c = 16;
        if (!bK(i, 1)) {
            if (!bK(i, 2)) {
                if (bK(i, 16384) && this.cQg.getMeasuredWidth() > 0) {
                    Drawable drawable = this.cQd != null ? this.cQd : this.cPZ;
                    Point point = this.cQd != null ? this.cQe : this.cQa;
                    int i2 = this.cQd != null ? this.cQf : this.cQb;
                    int i3 = -1;
                    if (bK(i2, 1)) {
                        i3 = point.x;
                    } else if (bK(i2, 2)) {
                        i3 = (this.mParent.getWidth() - point.x) - drawable.getIntrinsicWidth();
                    } else if (bK(i2, 16)) {
                        i3 = ((this.mParent.getWidth() - drawable.getIntrinsicWidth()) / 2) - point.x;
                    } else if (bK(i2, 16384) && drawable == this.cQd) {
                        if (bK(this.cQb, 1)) {
                            width = this.cQa.x;
                        } else if (bK(this.cQb, 2)) {
                            width = (this.mParent.getWidth() / 2) - (this.cPZ.getIntrinsicWidth() / 2);
                        } else {
                            width = (this.mParent.getWidth() - this.cPZ.getIntrinsicWidth()) - this.cQa.x;
                        }
                        i3 = (width + (this.cPZ.getIntrinsicWidth() / 2)) - (this.cQd.getIntrinsicWidth() / 2);
                    }
                    if (i3 > 0) {
                        int intrinsicWidth = i3 + (drawable.getIntrinsicWidth() / 2);
                        int measuredWidth = this.cQg.getMeasuredWidth();
                        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.cQg.getLayoutParams();
                        int i4 = measuredWidth / 2;
                        if (intrinsicWidth - i4 <= 5) {
                            layoutParams.addRule(20);
                            layoutParams.removeRule(18);
                            layoutParams.setMarginStart(0);
                            c = 1;
                        } else if (intrinsicWidth + i4 >= this.mParent.getWidth() - 5) {
                            layoutParams.addRule(21);
                            layoutParams.removeRule(18);
                            layoutParams.setMarginStart(0);
                            layoutParams.setMarginEnd(0);
                            c = 2;
                        }
                    }
                }
            }
        }
        Resources resources = this.mContext.getResources();
        if (c == 1) {
            bgl.d(TAG, "adjustTipTextView start");
            this.cQg.setBackgroundResource(d.h.bg_guide_tip_text_left);
            this.cQg.setPadding(resources.getDimensionPixelOffset(d.g.guide_bg_corner_padding_edge), this.cQg.getPaddingTop(), resources.getDimensionPixelOffset(d.g.guide_bg_corner_padding_full), this.cQg.getPaddingBottom());
        } else if (c == 2) {
            bgl.d(TAG, "adjustTipTextView end");
            this.cQg.setBackgroundResource(d.h.bg_guide_tip_text_right);
            this.cQg.setPadding(resources.getDimensionPixelOffset(d.g.guide_bg_corner_padding_full), this.cQg.getPaddingTop(), resources.getDimensionPixelOffset(d.g.guide_bg_corner_padding_edge), this.cQg.getPaddingBottom());
        } else {
            this.cQg.setBackgroundResource(d.h.bg_guide_tip_text);
            this.cQg.setPadding(resources.getDimensionPixelOffset(d.g.guide_bg_corner_padding_full), this.cQg.getPaddingTop(), resources.getDimensionPixelOffset(d.g.guide_bg_corner_padding_full), this.cQg.getPaddingBottom());
        }
    }

    private void ate() {
        bgl.d(TAG, "removeGuide: ");
        com.mimikko.mimikkoui.task.b.asG().d(this.cPI);
        atg();
    }

    private void atf() {
        if (SystemClock.elapsedRealtime() - this.cQv < this.cPX) {
            bgl.e(TAG, "finishGuideStep too short in " + this.cPX);
            return;
        }
        if (this.HG) {
            bgl.e(TAG, "finishGuideStep is mIsAnimating");
            return;
        }
        if (this.cQs != null) {
            final Runnable runnable = new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$b$wDOV-jPNXIU_EPJVft6_QvH1fTk
                @Override // java.lang.Runnable
                public final void run() {
                    b.this.atj();
                }
            };
            if (this.cQy) {
                C(runnable);
                return;
            } else {
                this.HG = true;
                this.cQn.animate().alpha(0.0f).setDuration(500L).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$b$SeGn5FLEQBR_pp1ECOqm1dwkIuM
                    @Override // java.lang.Runnable
                    public final void run() {
                        b.this.E(runnable);
                    }
                });
                return;
            }
        }
        atg();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void atj() {
        this.cQs.onNextStep(this, this.cPV + 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void E(Runnable runnable) {
        this.HG = false;
        runnable.run();
    }

    private void atg() {
        C(null);
    }

    private void C(final Runnable runnable) {
        if (this.HG || this.cQm == null) {
            return;
        }
        this.HG = true;
        this.cQm.animate().alpha(0.0f).setDuration(500L).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$b$jMuyBDEGAjNTxMEpXXW8QYy1698
            @Override // java.lang.Runnable
            public final void run() {
                b.this.D(runnable);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void D(Runnable runnable) {
        ath();
        if (runnable != null) {
            runnable.run();
        }
    }

    private void ath() {
        if (this.mParent != null) {
            if (this.cQu != null) {
                try {
                    this.cQu.getWindowManager().removeView(this.cQm);
                } catch (Exception e) {
                    bgl.e(TAG, "removeView: ", e);
                }
            } else {
                this.mParent.removeView(this.cQm);
            }
        }
        com.mimikko.mimikkoui.task.b.asG().b(this);
    }

    private boolean nF(int i) {
        return (i & this.cQb) != 0;
    }

    @Override // com.mimikko.mimikkoui.task.c
    public Context getContext() {
        return this.mContext;
    }

    @Override // com.mimikko.mimikkoui.task.c
    public TaskEvent asL() {
        return this.cPI;
    }

    @Override // com.mimikko.mimikkoui.task.c
    public void close() {
        atg();
    }

    private void ati() {
        com.mimikko.mimikkoui.task.b.asG().a(this.cPI, this.cPV);
    }

    public void eD(boolean z) {
        this.cQw = z;
    }
}
