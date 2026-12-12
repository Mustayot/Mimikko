package com.android.launcher3.allapps.search;

import android.content.Context;
import android.graphics.Rect;
import android.support.animation.FloatValueHolder;
import android.support.animation.SpringAnimation;
import android.support.animation.SpringForce;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.Selection;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.method.TextKeyListener;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.android.launcher3.ExtendedEditText;
import com.android.launcher3.Launcher;
import com.android.launcher3.allapps.AllAppsGridAdapter;
import com.android.launcher3.allapps.AllAppsRecyclerView;
import com.android.launcher3.allapps.e;
import com.android.launcher3.allapps.g;
import com.android.launcher3.allapps.search.a;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.discovery.AppDiscoveryUpdateState;
import com.android.launcher3.graphics.TintedDrawableSpan;
import com.android.launcher3.k;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class AppsSearchContainerLayout extends FrameLayout implements g, a.InterfaceC0013a {
    private e NW;
    private AllAppsGridAdapter NX;
    private AllAppsRecyclerView NZ;
    private final SpannableStringBuilder Oc;
    private final int QD;
    private final a QE;
    private ExtendedEditText QF;
    private View QG;
    private c QH;
    private SpringAnimation QI;
    private final int mMinHeight;
    private final Launcher pD;

    public AppsSearchContainerLayout(Context context) {
        this(context, null);
    }

    public AppsSearchContainerLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AppsSearchContainerLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.pD = Launcher.S(context);
        this.mMinHeight = getResources().getDimensionPixelSize(ba.g.all_apps_search_bar_height);
        this.QD = getResources().getDimensionPixelSize(ba.g.all_apps_search_bar_field_height);
        this.QE = new a();
        this.Oc = new SpannableStringBuilder();
        Selection.setSelection(this.Oc, 0);
        this.QI = new SpringAnimation(new FloatValueHolder()).setSpring(new SpringForce(0.0f));
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.QF = (ExtendedEditText) findViewById(ba.j.search_box_input);
        this.QG = findViewById(ba.j.search_divider);
        if (bf.Jv) {
            this.QH = new c(this.QG);
            SpannableString spannableString = new SpannableString("  " + ((Object) this.QF.getHint()));
            spannableString.setSpan(new TintedDrawableSpan(getContext(), ba.h.ic_allapps_search), 0, 1, 34);
            this.QF.setHint(spannableString);
        }
        k gT = this.pD.gT();
        if (gT.ih()) {
            return;
        }
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.QG.getLayoutParams();
        int i = gT.vo;
        layoutParams.rightMargin = i;
        layoutParams.leftMargin = i;
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        if (!this.pD.gT().ih()) {
            getLayoutParams().height = this.pD.jq().getInsets().top + this.mMinHeight;
        }
        super.onMeasure(i, i2);
    }

    @Override // com.android.launcher3.allapps.g
    public void a(e eVar, AllAppsRecyclerView allAppsRecyclerView) {
        this.NW = eVar;
        this.NZ = allAppsRecyclerView;
        if (bf.Jv) {
            this.NZ.addOnScrollListener(this.QH);
        }
        this.NX = (AllAppsGridAdapter) this.NZ.getAdapter();
        this.QE.a(new b(eVar.od()), this.QF, this.pD, this);
    }

    @Override // com.android.launcher3.allapps.g
    @NonNull
    public SpringAnimation getSpringForFling() {
        return this.QI;
    }

    @Override // com.android.launcher3.allapps.g
    public void ot() {
        this.QE.ot();
    }

    @Override // com.android.launcher3.allapps.g
    public void reset() {
        if (bf.Jv) {
            this.QH.reset();
        }
        this.QE.reset();
    }

    @Override // com.android.launcher3.allapps.g
    public void a(KeyEvent keyEvent) {
        if (this.QE.ox() || keyEvent.getAction() != 0) {
            return;
        }
        int unicodeChar = keyEvent.getUnicodeChar();
        if (((unicodeChar <= 0 || Character.isWhitespace(unicodeChar) || Character.isSpaceChar(unicodeChar)) ? false : true) && TextKeyListener.getInstance().onKeyDown(this, this.Oc, keyEvent.getKeyCode(), keyEvent) && this.Oc.length() > 0) {
            this.QE.ow();
        }
    }

    @Override // com.android.launcher3.allapps.search.a.InterfaceC0013a
    public void e(String str, ArrayList<com.android.launcher3.util.b> arrayList) {
        if (arrayList != null) {
            this.NW.j(arrayList);
            oz();
            this.NX.aE(str);
        }
    }

    @Override // com.android.launcher3.allapps.search.a.InterfaceC0013a
    public void oy() {
        if (this.NW.j(null)) {
            oz();
        }
        this.Oc.clear();
        this.Oc.clearSpans();
        Selection.setSelection(this.Oc, 0);
    }

    @Override // com.android.launcher3.allapps.search.a.InterfaceC0013a
    public void a(@Nullable com.android.launcher3.discovery.b bVar, @NonNull AppDiscoveryUpdateState appDiscoveryUpdateState) {
        if (this.pD.isDestroyed()) {
            return;
        }
        this.NW.a(bVar, appDiscoveryUpdateState);
        oz();
    }

    private void oz() {
        if (bf.Jv) {
            this.QH.reset();
        }
        this.NZ.nS();
    }

    @Override // com.android.launcher3.allapps.g
    public void a(final g.a aVar) {
        this.pD.ju().addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.android.launcher3.allapps.search.AppsSearchContainerLayout.1
            @Override // android.view.View.OnLayoutChangeListener
            public void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                k gT = AppsSearchContainerLayout.this.pD.gT();
                if (!gT.ih()) {
                    Rect insets = AppsSearchContainerLayout.this.pD.jq().getInsets();
                    aVar.aM(((i4 - gT.vR) - insets.bottom) - ((insets.top + (AppsSearchContainerLayout.this.mMinHeight - AppsSearchContainerLayout.this.QD)) + ((ViewGroup.MarginLayoutParams) AppsSearchContainerLayout.this.getLayoutParams()).bottomMargin));
                    return;
                }
                aVar.aM(i4);
            }
        });
    }
}
