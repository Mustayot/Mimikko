package com.mimikko.mimikkoui.note.widgets;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.note.widgets.TextColorLayout;
import com.mimikko.mimikkoui.note.widgets.TextSizeLayout;
import def.baw;
import def.bgl;

/* loaded from: classes2.dex */
public class ControllerLayout extends FrameLayout {
    private final String TAG;
    TextColorLayout cCn;
    TextSizeLayout cCo;

    public ControllerLayout(@NonNull Context context) {
        this(context, null);
    }

    public ControllerLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ControllerLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.TAG = getClass().getSimpleName();
        Qz();
    }

    private void Qz() {
        this.cCn = new TextColorLayout(getContext());
        this.cCo = new TextSizeLayout(getContext());
        addView(this.cCn);
        addView(this.cCo);
        this.cCo.setVisibility(8);
        this.cCn.setVisibility(8);
        apI();
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int childCount = getChildCount();
        for (int i3 = 0; i3 < childCount; i3++) {
            measureChild(getChildAt(i3), i, i2);
        }
    }

    public boolean getSelectorTextColorsStatus() {
        return this.cCn != null && this.cCn.getVisibility() == 0;
    }

    public boolean getSelectorTextSizeStatus() {
        return this.cCo != null && this.cCo.getVisibility() == 0;
    }

    public void apG() {
        if (getSelectorTextColorsStatus()) {
            baw.bL(this.cCn);
        }
    }

    public void apH() {
        if (getSelectorTextSizeStatus()) {
            baw.bL(this.cCo);
        }
    }

    public void apI() {
        apG();
        apH();
    }

    public void apJ() {
        if (this.cCn == null) {
            return;
        }
        if (getSelectorTextColorsStatus()) {
            baw.bL(this.cCn);
        } else if (getSelectorTextSizeStatus()) {
            baw.b(this.cCo, new baw.a() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$ControllerLayout$OGvmtShhvgzb2kdiYAyVGbQ9-6I
                @Override // def.baw.a
                public final void onAnimatorEnd() {
                    ControllerLayout.this.apM();
                }
            });
        } else {
            baw.bK(this.cCn);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void apM() {
        baw.bK(this.cCn);
    }

    public void apK() {
        if (this.cCn == null || this.cCo == null) {
            bgl.d(this.TAG, " mTextColorLayout , mNotePaperLayout Or mTextSizeLayout is null ");
            return;
        }
        if (getSelectorTextSizeStatus()) {
            baw.bL(this.cCo);
        } else if (getSelectorTextColorsStatus()) {
            baw.b(this.cCn, new baw.a() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$ControllerLayout$92IAXHRlHHCz6rA9BvJoIcghoNE
                @Override // def.baw.a
                public final void onAnimatorEnd() {
                    ControllerLayout.this.apL();
                }
            });
        } else {
            baw.bK(this.cCo);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void apL() {
        baw.bK(this.cCo);
    }

    public void setSelectedTextColor(int i, boolean z) {
        if (this.cCn == null) {
            return;
        }
        this.cCn.setSelectedColors(i, z);
    }

    public void setSelectedTextSize(int i, boolean z) {
        if (this.cCo == null) {
            return;
        }
        this.cCo.setSelectedTextSize(i, z);
    }

    public void setOnTextColorChangedListener(TextColorLayout.a aVar) {
        if (this.cCn == null) {
            return;
        }
        this.cCn.setOnTextColorChangedListener(aVar);
    }

    public void setOnTextSizeChangedListener(TextSizeLayout.a aVar) {
        if (this.cCo == null) {
            return;
        }
        this.cCo.setOnTextSizeChangedListener(aVar);
    }
}
