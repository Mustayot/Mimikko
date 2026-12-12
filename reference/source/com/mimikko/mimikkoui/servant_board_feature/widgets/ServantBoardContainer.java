package com.mimikko.mimikkoui.servant_board_feature.widgets;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.support.v4.content.ContextCompat;
import android.support.v4.widget.ImageViewCompat;
import android.support.v7.widget.AppCompatImageView;
import android.support.v7.widget.AppCompatTextView;
import android.text.SpannableString;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import com.android.launcher3.al;
import com.mimikko.mimikkoui.servant_board_feature.widgets.a;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.FadeTextView;
import def.atf;
import def.bej;
import def.bgl;
import def.bhv;
import def.bjk;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import kotlin.s;
import kotlin.text.aa;

/* compiled from: ServantBoardContainer.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\u0018\u0000 -2\u00020\u00012\u00020\u0002:\u0001-B\u000f\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005B\u0019\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\bB!\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bJ\b\u0010\u001b\u001a\u00020\u001cH\u0016J\b\u0010\u001d\u001a\u00020\u001cH\u0014J\b\u0010\u001e\u001a\u00020\u001cH\u0014J\b\u0010\u001f\u001a\u00020\u001cH\u0014J\u0012\u0010 \u001a\u00020\u001c2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\b\u0010#\u001a\u00020\u001cH\u0002J$\u0010$\u001a\u00020\u001c2\u0006\u0010%\u001a\u00020&2\b\u0010'\u001a\u0004\u0018\u00010\"2\b\u0010(\u001a\u0004\u0018\u00010)H\u0016J\u0010\u0010*\u001a\u00020\u001c2\u0006\u0010+\u001a\u00020,H\u0016R\u0010\u0010\f\u001a\u0004\u0018\u00010\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082.¢\u0006\u0002\n\u0000¨\u0006."}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;", "Landroid/widget/LinearLayout;", "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IView;", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "(Landroid/content/Context;)V", "attributeSet", "Landroid/util/AttributeSet;", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "defStyle", "", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "mDialog", "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog;", "mIconSize", "mPrintView", "Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/FadeTextView;", "mServantHistoryIcon", "Landroid/support/v7/widget/AppCompatImageView;", "mServantName", "Landroid/support/v7/widget/AppCompatTextView;", "mTextCallBack", "Ljava/lang/Runnable;", "mTitleContainer", "Landroid/view/View;", "presenter", "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContract$IPresenter;", "clearContent", "", "onAttachedToWindow", "onDetachedFromWindow", "onFinishInflate", "setServantName", "servantName", "", "showHistoryDialog", "showServantTease", "duration", "", "word", al.b.ICON, "Landroid/graphics/drawable/Drawable;", "switchTheme", "isDay", "", "Companion", "servant_board_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class ServantBoardContainer extends LinearLayout implements a.b {

    @cka
    public static final String TAG = "ServantBoardContainer";
    public static final a cLf = new a(null);
    private View cKY;
    private AppCompatTextView cKZ;
    private AppCompatImageView cLa;
    private FadeTextView cLb;
    private a.InterfaceC0072a cLc;
    private com.mimikko.mimikkoui.servant_board_feature.widgets.c cLd;
    private Runnable cLe;
    private int mIconSize;

    /* compiled from: ServantBoardContainer.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer$Companion;", "", "()V", "TAG", "", "servant_board_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ServantBoardContainer(@cka Context context) {
        this(context, null);
        bzs.j(context, com.umeng.analytics.pro.b.M);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ServantBoardContainer(@cka Context context, @ckb AttributeSet attributeSet) {
        this(context, attributeSet, 0);
        bzs.j(context, com.umeng.analytics.pro.b.M);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ServantBoardContainer(@cka Context context, @ckb AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        bzs.j(context, com.umeng.analytics.pro.b.M);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        View findViewById = findViewById(bej.i.servant_board_content);
        bzs.f(findViewById, "findViewById(R.id.servant_board_content)");
        this.cLb = (FadeTextView) findViewById;
        View findViewById2 = findViewById(bej.i.title_container);
        bzs.f(findViewById2, "findViewById(R.id.title_container)");
        this.cKY = findViewById2;
        View findViewById3 = findViewById(bej.i.servant_name);
        bzs.f(findViewById3, "findViewById(R.id.servant_name)");
        this.cKZ = (AppCompatTextView) findViewById3;
        View findViewById4 = findViewById(bej.i.servant_history_icon);
        bzs.f(findViewById4, "findViewById(R.id.servant_history_icon)");
        this.cLa = (AppCompatImageView) findViewById4;
        AppCompatImageView appCompatImageView = this.cLa;
        if (appCompatImageView == null) {
            bzs.nd("mServantHistoryIcon");
        }
        appCompatImageView.setOnClickListener(new b());
        this.cLe = new c();
        this.cLc = new com.mimikko.mimikkoui.servant_board_feature.widgets.b(this);
        FadeTextView fadeTextView = this.cLb;
        if (fadeTextView == null) {
            bzs.nd("mPrintView");
        }
        this.mIconSize = bhv.D(fadeTextView.getTextSize());
        post(new d());
    }

    /* compiled from: ServantBoardContainer.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "it", "Landroid/view/View;", "kotlin.jvm.PlatformType", "onClick"}, k = 3)
    static final class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            ServantBoardContainer.this.asq();
        }
    }

    /* compiled from: ServantBoardContainer.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class c implements Runnable {
        c() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ServantBoardContainer.this.asr();
        }
    }

    /* compiled from: ServantBoardContainer.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class d implements Runnable {
        d() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ServantBoardContainer.this.asr();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void asq() {
        if (this.cLd != null) {
            com.mimikko.mimikkoui.servant_board_feature.widgets.c cVar = this.cLd;
            Boolean valueOf = cVar != null ? Boolean.valueOf(cVar.isShowing()) : null;
            if (valueOf == null) {
                bzs.aPe();
            }
            if (valueOf.booleanValue()) {
                return;
            }
        }
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIm, (Object) false);
        this.cLd = new com.mimikko.mimikkoui.servant_board_feature.widgets.c(getContext());
        com.mimikko.mimikkoui.servant_board_feature.widgets.c cVar2 = this.cLd;
        if (cVar2 != null) {
            cVar2.setOnDismissListener(new e());
        }
        com.mimikko.mimikkoui.servant_board_feature.widgets.c cVar3 = this.cLd;
        if (cVar3 != null) {
            cVar3.show();
        }
    }

    /* compiled from: ServantBoardContainer.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "it", "Landroid/content/DialogInterface;", "kotlin.jvm.PlatformType", "onDismiss"}, k = 3)
    static final class e implements DialogInterface.OnDismissListener {
        e() {
        }

        @Override // android.content.DialogInterface.OnDismissListener
        public final void onDismiss(DialogInterface dialogInterface) {
            ServantBoardContainer.this.cLd = (com.mimikko.mimikkoui.servant_board_feature.widgets.c) null;
            com.mimikko.common.utils.eventbus.a.XT().h(atf.bIm, (Object) true);
        }
    }

    @Override // com.mimikko.mimikkoui.servant_board_feature.widgets.a.b
    public void asr() {
        FadeTextView fadeTextView = this.cLb;
        if (fadeTextView == null) {
            bzs.nd("mPrintView");
        }
        Context context = getContext();
        a.InterfaceC0072a interfaceC0072a = this.cLc;
        if (interfaceC0072a == null) {
            bzs.nd("presenter");
        }
        fadeTextView.setText(context.getString(interfaceC0072a.ass() ? bej.m.servant_board_idol_day : bej.m.servant_board_idol_night));
    }

    @Override // com.mimikko.mimikkoui.servant_board_feature.widgets.a.b
    public void setServantName(@ckb String str) {
        AppCompatTextView appCompatTextView = this.cKZ;
        if (appCompatTextView == null) {
            bzs.nd("mServantName");
        }
        appCompatTextView.setText(str);
    }

    @Override // com.mimikko.mimikkoui.servant_board_feature.widgets.a.b
    public void ex(boolean z) {
        int i;
        int i2;
        if (z) {
            setBackground(ContextCompat.getDrawable(getContext(), bej.h.bg_servant_board_day));
            View view = this.cKY;
            if (view == null) {
                bzs.nd("mTitleContainer");
            }
            view.setBackground(ContextCompat.getDrawable(getContext(), bej.h.bg_servant_board_upper_day));
            i = bej.f.servant_board_text_color;
            i2 = bej.f.servant_board_theme_color;
        } else {
            setBackground(ContextCompat.getDrawable(getContext(), bej.h.bg_servant_board_night));
            View view2 = this.cKY;
            if (view2 == null) {
                bzs.nd("mTitleContainer");
            }
            view2.setBackground(ContextCompat.getDrawable(getContext(), bej.h.bg_servant_board_upper_night));
            i = bej.f.servant_board_text_color_night;
            i2 = bej.f.servant_board_theme_color_night;
        }
        FadeTextView fadeTextView = this.cLb;
        if (fadeTextView == null) {
            bzs.nd("mPrintView");
        }
        fadeTextView.setTextColor(ContextCompat.getColor(getContext(), i));
        AppCompatTextView appCompatTextView = this.cKZ;
        if (appCompatTextView == null) {
            bzs.nd("mServantName");
        }
        appCompatTextView.setTextColor(ContextCompat.getColor(getContext(), i2));
        AppCompatImageView appCompatImageView = this.cLa;
        if (appCompatImageView == null) {
            bzs.nd("mServantHistoryIcon");
        }
        ImageViewCompat.setImageTintList(appCompatImageView, ColorStateList.valueOf(ContextCompat.getColor(getContext(), i2)));
        FadeTextView fadeTextView2 = this.cLb;
        if (fadeTextView2 == null) {
            bzs.nd("mPrintView");
        }
        if (fadeTextView2.isAnimating()) {
            return;
        }
        post(new f());
    }

    /* compiled from: ServantBoardContainer.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\b\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "", "run"}, k = 3)
    static final class f implements Runnable {
        f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ServantBoardContainer.this.asr();
        }
    }

    @Override // com.mimikko.mimikkoui.servant_board_feature.widgets.a.b
    public void a(long j, @ckb String str, @ckb Drawable drawable) {
        if (str == null) {
            return;
        }
        FadeTextView fadeTextView = this.cLb;
        if (fadeTextView == null) {
            bzs.nd("mPrintView");
        }
        if (fadeTextView.isAnimating()) {
            FadeTextView fadeTextView2 = this.cLb;
            if (fadeTextView2 == null) {
                bzs.nd("mPrintView");
            }
            fadeTextView2.setForceToShow(true);
        }
        if (drawable != null) {
            SpannableString spannableString = new SpannableString(str + aa.dRQ);
            bjk bjkVar = new bjk(drawable);
            drawable.setBounds(0, 0, this.mIconSize, this.mIconSize);
            spannableString.setSpan(bjkVar, str.length(), str.length() + 1, 33);
            FadeTextView fadeTextView3 = this.cLb;
            if (fadeTextView3 == null) {
                bzs.nd("mPrintView");
            }
            fadeTextView3.setText(spannableString);
        } else {
            FadeTextView fadeTextView4 = this.cLb;
            if (fadeTextView4 == null) {
                bzs.nd("mPrintView");
            }
            fadeTextView4.setText(str);
        }
        Runnable runnable = this.cLe;
        if (runnable == null) {
            bzs.nd("mTextCallBack");
        }
        removeCallbacks(runnable);
        Runnable runnable2 = this.cLe;
        if (runnable2 == null) {
            bzs.nd("mTextCallBack");
        }
        postDelayed(runnable2, j + com.mimikko.mimikkoui.servant_board_feature.widgets.b.cLm);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        a.InterfaceC0072a interfaceC0072a = this.cLc;
        if (interfaceC0072a == null) {
            bzs.nd("presenter");
        }
        interfaceC0072a.onAttachedToWindow();
        bgl.d(TAG, "onAttachedToWindow...");
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        a.InterfaceC0072a interfaceC0072a = this.cLc;
        if (interfaceC0072a == null) {
            bzs.nd("presenter");
        }
        interfaceC0072a.onDetachedFromWindow();
        bgl.d(TAG, "onDetachedFromWindow...");
    }
}
