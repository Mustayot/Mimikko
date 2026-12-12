package com.mimikko.mimikkoui.note.ui.pswd;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.inputmethod.BaseInputConnection;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.view.inputmethod.InputMethodManager;
import def.bbe;
import def.bgl;
import def.bhv;

/* loaded from: classes2.dex */
public class InputPswdView extends View implements View.OnKeyListener {
    private static final String TAG = "InputPswdView";
    private static final String cBj = "*";
    private boolean cBA;
    private boolean cBB;
    private InputMethodManager cBC;
    private a cBD;
    private int cBk;
    private int cBl;
    private int cBm;
    private int cBn;
    private int cBo;
    private int cBp;
    private int cBq;
    private String cBr;
    private int cBs;
    private int cBt;
    private int cBu;
    private int cBv;
    private int cBw;
    private String[] cBx;
    private int cBy;
    private boolean cBz;
    private Paint mPaint;
    private int mPosition;

    interface a {
        void onClickConfirm();
    }

    @Override // android.view.View.OnKeyListener
    public boolean onKey(View view, int i, KeyEvent keyEvent) {
        return false;
    }

    public InputPswdView(Context context) {
        this(context, null);
    }

    public InputPswdView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public InputPswdView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bbe.q.InputPswdView, i, 0);
        if (obtainStyledAttributes != null) {
            this.cBk = obtainStyledAttributes.getDimensionPixelSize(bbe.q.InputPswdView_ipv_pswd_width, 27);
            this.cBo = obtainStyledAttributes.getDimensionPixelSize(bbe.q.InputPswdView_ipv_space, 30);
            this.cBy = obtainStyledAttributes.getInt(bbe.q.InputPswdView_ipv_pswd_length, 4);
            this.cBl = obtainStyledAttributes.getDimensionPixelSize(bbe.q.InputPswdView_ipv_pswd_height, 47);
            this.cBp = obtainStyledAttributes.getDimensionPixelSize(bbe.q.InputPswdView_ipv_board_width, 3);
            this.cBq = obtainStyledAttributes.getColor(bbe.q.InputPswdView_ipv_board_color, -16777216);
            this.cBn = obtainStyledAttributes.getColor(bbe.q.InputPswdView_ipv_pswd_color, -16777216);
            this.cBr = obtainStyledAttributes.getString(bbe.q.InputPswdView_ipv_hint_text);
            this.cBs = obtainStyledAttributes.getColor(bbe.q.InputPswdView_ipv_hint_color, -16777216);
            this.cBu = obtainStyledAttributes.getDimensionPixelSize(bbe.q.InputPswdView_ipv_hint_bottom_margin, 20);
            this.cBt = obtainStyledAttributes.getDimensionPixelSize(bbe.q.InputPswdView_ipv_hint_size, 13);
            this.cBz = obtainStyledAttributes.getBoolean(bbe.q.InputPswdView_ipv_cipher_enable, true);
            obtainStyledAttributes.recycle();
        }
        init();
    }

    private void init() {
        setFocusable(true);
        setFocusableInTouchMode(true);
        setOnKeyListener(this);
        this.mPaint = new Paint(1);
        this.cBC = (InputMethodManager) getContext().getSystemService("input_method");
        this.cBx = new String[this.cBy];
        this.mPosition = 0;
        hb(this.cBr);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int max;
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        int i3 = 0;
        if (mode == Integer.MIN_VALUE || mode == 0) {
            max = Math.max((this.cBk * this.cBy) + (this.cBo * (this.cBy - 1)), this.cBw);
        } else if (mode != 1073741824) {
            max = 0;
        } else {
            max = View.MeasureSpec.getSize(i);
            this.cBk = (max - (this.cBo * (this.cBy - 1))) / this.cBy;
        }
        if (mode2 == Integer.MIN_VALUE || mode2 == 0) {
            i3 = this.cBB ? this.cBv + this.cBu + this.cBl : this.cBl;
        } else if (mode2 == 1073741824) {
            i3 = View.MeasureSpec.getSize(i2);
            this.cBl = this.cBB ? (i3 - this.cBv) - this.cBu : i3;
        }
        if ((this.cBB && max < this.cBw) || i3 < this.cBv) {
            throw new RuntimeException(" onMeasure totalWidth < mHintWidth || totalHeight < mHintHeight");
        }
        setMeasuredDimension(max, i3);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.cBB) {
            c(canvas, this.mPaint);
        }
        d(canvas, this.mPaint);
        e(canvas, this.mPaint);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.cBm = this.cBl / 2;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            requestFocus();
            this.cBC.showSoftInput(this, 2);
            return true;
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            return;
        }
        this.cBC.hideSoftInputFromWindow(getWindowToken(), 0);
    }

    @Override // android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        editorInfo.inputType = 18;
        editorInfo.imeOptions = 6;
        return new b(this);
    }

    public boolean mm(int i) {
        bgl.d(TAG, " onKeyDown keyCode = " + i);
        if (i == 67) {
            if (TextUtils.isEmpty(this.cBx[0])) {
                return true;
            }
            delete();
            postInvalidate();
            return true;
        }
        if (i >= 7 && i <= 16) {
            mn(i - 7);
            return true;
        }
        if (i != 66) {
            return false;
        }
        if (this.cBD != null) {
            this.cBD.onClickConfirm();
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mn(int i) {
        if (this.cBA) {
            return;
        }
        ha(i + "");
        postInvalidate();
    }

    private String ha(String str) {
        if (this.mPosition >= this.cBy) {
            return null;
        }
        this.cBx[this.mPosition] = str;
        this.mPosition++;
        apx();
        return str;
    }

    private void delete() {
        if (this.mPosition > 0) {
            this.mPosition--;
            this.cBx[this.mPosition] = null;
            apx();
        }
    }

    private void c(Canvas canvas, Paint paint) {
        paint.setColor(this.cBs);
        paint.setTextSize(this.cBt);
        paint.setTextAlign(Paint.Align.LEFT);
        paint.setStyle(Paint.Style.FILL);
        canvas.drawText(this.cBr, (getMeasuredWidth() - this.cBw) / 2, this.cBv, paint);
    }

    private void d(Canvas canvas, Paint paint) {
        paint.setColor(this.cBq);
        paint.setStrokeWidth(this.cBp);
        paint.setStyle(Paint.Style.FILL);
        paint.setAntiAlias(true);
        for (int i = 0; i < this.cBy; i++) {
            float f = (this.cBk + this.cBo) * i;
            float f2 = ((this.cBk + this.cBo) * i) + this.cBk;
            float f3 = this.cBB ? this.cBl + this.cBv + this.cBu : this.cBl;
            canvas.drawLine(f, f3, f2, f3, paint);
        }
    }

    private void e(Canvas canvas, Paint paint) {
        paint.setColor(this.cBn);
        paint.setTextSize(this.cBm);
        paint.setTextAlign(Paint.Align.LEFT);
        paint.setStyle(Paint.Style.FILL);
        float f = this.cBv + this.cBu;
        float D = bhv.D(this.cBm);
        float measuredHeight = f + D + (((getMeasuredHeight() - f) - D) / 2.0f);
        for (int i = 0; i < this.cBx.length; i++) {
            if (!TextUtils.isEmpty(this.cBx[i])) {
                String str = this.cBz ? "*" : this.cBx[i];
                canvas.drawText(str, ((this.cBk / 2) + ((this.cBk + this.cBo) * i)) - (paint.measureText(str) / 2.0f), measuredHeight, paint);
            }
        }
    }

    private void apx() {
        this.cBA = this.mPosition >= this.cBy;
    }

    public void reset() {
        this.cBA = false;
        this.mPosition = 0;
        this.cBx = new String[this.cBy];
        postInvalidate();
    }

    public void setHintText(String str) {
        hb(str);
        postInvalidate();
    }

    private void hb(String str) {
        this.cBr = str;
        this.cBB = !TextUtils.isEmpty(this.cBr);
        if (this.cBB) {
            this.mPaint.setTextSize(this.cBt);
            this.cBw = (int) this.mPaint.measureText(this.cBr);
            this.cBv = bhv.D(this.cBt);
        }
    }

    public String getPassword() {
        if (!this.cBA) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (String str : this.cBx) {
            sb.append(str);
        }
        return sb.toString();
    }

    public void setOnKeyBoardListener(a aVar) {
        this.cBD = aVar;
    }

    private class b extends BaseInputConnection {
        public b(View view) {
            super(view, true);
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean sendKeyEvent(KeyEvent keyEvent) {
            if (keyEvent.getAction() != 0) {
                return true;
            }
            bgl.d(InputPswdView.TAG, "sendKeyEvent: " + keyEvent.getKeyCode());
            InputPswdView.this.mm(keyEvent.getKeyCode());
            return true;
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean deleteSurroundingText(int i, int i2) {
            if (i != 1 || i2 != 0) {
                return false;
            }
            bgl.d(InputPswdView.TAG, "### deleteSurroundingText::");
            return sendKeyEvent(new KeyEvent(0, 67)) && sendKeyEvent(new KeyEvent(1, 67));
        }

        @Override // android.view.inputmethod.BaseInputConnection, android.view.inputmethod.InputConnection
        public boolean commitText(CharSequence charSequence, int i) {
            char charAt;
            bgl.d(InputPswdView.TAG, "### commitText::" + ((Object) charSequence));
            if (charSequence != null && charSequence.length() == 1 && (charAt = charSequence.charAt(0)) >= '0' && charAt <= '9') {
                InputPswdView.this.mn(charAt - '0');
            }
            return true;
        }
    }
}
