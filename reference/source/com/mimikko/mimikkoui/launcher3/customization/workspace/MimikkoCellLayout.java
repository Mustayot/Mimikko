package com.mimikko.mimikkoui.launcher3.customization.workspace;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Point;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.android.launcher3.CellLayout;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView;

/* loaded from: classes2.dex */
public class MimikkoCellLayout extends CellLayout implements View.OnClickListener {
    private final String TAG;
    private State ctJ;
    private a ctK;
    private FrameLayout ctL;
    private FrameLayout ctM;
    private LinearLayout ctN;
    private VectorCompatTextView ctO;
    private VectorCompatTextView ctP;

    public enum State {
        NORMAL,
        EDIT_ADD_EMPTY,
        EDIT_ADD_SERVANT
    }

    public interface a {
        void amo();

        void amp();
    }

    @Override // com.android.launcher3.CellLayout, android.view.View
    protected void onDraw(Canvas canvas) {
    }

    @Override // com.android.launcher3.CellLayout, android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view.getId() == ba.j.fl_mode_empty_parent || view.getId() == ba.j.fl_mode_servant_empty) {
            if (this.ctK != null) {
                this.ctK.amo();
            }
        } else {
            if (view.getId() != ba.j.fl_mode_servant || this.ctK == null) {
                return;
            }
            this.ctK.amp();
        }
    }

    public MimikkoCellLayout(Context context) {
        this(context, null);
    }

    public MimikkoCellLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MimikkoCellLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.TAG = getClass().getSimpleName();
        this.ctJ = State.NORMAL;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.ctL = (FrameLayout) findViewById(ba.j.workspace_edit_parent);
        this.ctM = (FrameLayout) findViewById(ba.j.fl_mode_empty_parent);
        this.ctN = (LinearLayout) findViewById(ba.j.ll_mode_servant_parent);
        this.ctO = (VectorCompatTextView) findViewById(ba.j.tv_full_add_empty);
        this.ctP = (VectorCompatTextView) findViewById(ba.j.tv_with_servant_add_empty);
        this.ctN = (LinearLayout) findViewById(ba.j.ll_mode_servant_parent);
        findViewById(ba.j.fl_mode_servant_empty).setOnClickListener(this);
        findViewById(ba.j.fl_mode_servant).setOnClickListener(this);
        this.ctM.setOnClickListener(this);
    }

    @Override // com.android.launcher3.CellLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        this.ctL.measure(View.MeasureSpec.makeMeasureSpec(size - (getPaddingLeft() + getPaddingRight()), 1073741824), View.MeasureSpec.makeMeasureSpec(size2 - (getPaddingTop() + getPaddingBottom()), 1073741824));
        super.onMeasure(i, i2);
    }

    @Override // com.android.launcher3.CellLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int paddingLeft = getPaddingLeft();
        int paddingRight = (i3 - i) - getPaddingRight();
        this.ctL.layout(paddingLeft, getPaddingTop(), paddingRight, (i4 - i2) - getPaddingBottom());
        super.onLayout(z, i, i2, i3, i4);
    }

    public void setState(State state) {
        if (this.ctJ == state) {
            return;
        }
        this.ctJ = state;
        amm();
    }

    public State getState() {
        return this.ctJ;
    }

    private void amm() {
        if (this.ctM == null || this.ctN == null) {
            return;
        }
        this.ctM.setVisibility(8);
        this.ctN.setVisibility(8);
        switch (this.ctJ) {
            case EDIT_ADD_EMPTY:
                this.ctM.setVisibility(0);
                break;
            case EDIT_ADD_SERVANT:
                this.ctN.setVisibility(0);
                break;
        }
    }

    @Override // com.android.launcher3.CellLayout
    public void setBackgroundAlpha(float f) {
        super.setBackgroundAlpha(f);
    }

    public void setWorkSpaceEditClickListener(a aVar) {
        this.ctK = aVar;
    }

    public float b(Point point) {
        float b;
        int[] iArr = new int[2];
        if (this.ctJ == State.EDIT_ADD_EMPTY) {
            b = this.pD.jq().b(this.ctO, iArr);
        } else {
            b = this.pD.jq().b(this.ctP, iArr);
        }
        point.x = iArr[0];
        point.y = iArr[1];
        return b;
    }

    public boolean amn() {
        return this.ctJ == State.EDIT_ADD_EMPTY;
    }
}
