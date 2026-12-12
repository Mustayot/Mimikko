package com.android.launcher3;

import android.content.Context;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;

/* loaded from: classes.dex */
public class ExtendedEditText extends EditText {
    private boolean wA;
    private boolean wB;
    private boolean wC;
    private a wD;

    public interface a {
        boolean iv();
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onDragEvent(DragEvent dragEvent) {
        return false;
    }

    public ExtendedEditText(Context context) {
        super(context);
        this.wB = false;
        this.wC = false;
    }

    public ExtendedEditText(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.wB = false;
        this.wC = false;
    }

    public ExtendedEditText(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.wB = false;
        this.wC = false;
    }

    public void setOnBackKeyListener(a aVar) {
        this.wD = aVar;
    }

    public void setNeedBlockTouchEvent(boolean z) {
        this.wC = z;
    }

    @Override // android.widget.TextView, android.view.View
    public boolean onKeyPreIme(int i, KeyEvent keyEvent) {
        if (i == 4 && keyEvent.getAction() == 1) {
            if (this.wD != null) {
                return this.wD.iv();
            }
            return false;
        }
        return super.onKeyPreIme(i, keyEvent);
    }

    @Override // android.widget.TextView, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (this.wA) {
            post(new Runnable() { // from class: com.android.launcher3.ExtendedEditText.1
                @Override // java.lang.Runnable
                public void run() {
                    ExtendedEditText.this.it();
                    ExtendedEditText.this.wA = false;
                }
            });
        }
    }

    public void is() {
        this.wA = !it();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean it() {
        return requestFocus() && ((InputMethodManager) getContext().getSystemService("input_method")).showSoftInput(this, 1);
    }

    public void iu() {
        ((InputMethodManager) getContext().getSystemService("input_method")).hideSoftInputFromWindow(getWindowToken(), 0);
        if (this.wD != null) {
            this.wD.iv();
        }
    }

    public void X(boolean z) {
        this.wB = z;
    }

    @Override // android.widget.TextView
    public boolean isSuggestionsEnabled() {
        return !this.wB && super.isSuggestionsEnabled();
    }

    @Override // android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (this.wC) {
            return false;
        }
        return super.dispatchTouchEvent(motionEvent);
    }
}
