package com.dd.processbutton;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.GradientDrawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import com.dd.processbutton.b;

/* loaded from: classes.dex */
public abstract class ProcessButton extends FlatButton {
    private int aRg;
    private int aRh;
    private GradientDrawable aRi;
    private GradientDrawable aRj;
    private GradientDrawable aRk;
    private CharSequence aRl;
    private CharSequence aRm;
    private CharSequence aRn;
    private int mProgress;

    public abstract void l(Canvas canvas);

    public ProcessButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context, attributeSet);
    }

    public ProcessButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context, attributeSet);
    }

    public ProcessButton(Context context) {
        super(context);
        init(context, null);
    }

    private void init(Context context, AttributeSet attributeSet) {
        this.aRh = 0;
        this.aRg = 100;
        this.aRi = (GradientDrawable) getDrawable(b.d.rect_progress).mutate();
        this.aRi.setCornerRadius(getCornerRadius());
        this.aRj = (GradientDrawable) getDrawable(b.d.rect_complete).mutate();
        this.aRj.setCornerRadius(getCornerRadius());
        this.aRk = (GradientDrawable) getDrawable(b.d.rect_error).mutate();
        this.aRk.setCornerRadius(getCornerRadius());
        if (attributeSet != null) {
            a(context, attributeSet);
        }
    }

    private void a(Context context, AttributeSet attributeSet) {
        TypedArray a = a(context, attributeSet, b.f.ProcessButton);
        if (a == null) {
            return;
        }
        try {
            this.aRl = a.getString(b.f.ProcessButton_pb_textProgress);
            this.aRm = a.getString(b.f.ProcessButton_pb_textComplete);
            this.aRn = a.getString(b.f.ProcessButton_pb_textError);
            this.aRi.setColor(a.getColor(b.f.ProcessButton_pb_colorProgress, getColor(b.C0024b.purple_progress)));
            this.aRj.setColor(a.getColor(b.f.ProcessButton_pb_colorComplete, getColor(b.C0024b.green_complete)));
            this.aRk.setColor(a.getColor(b.f.ProcessButton_pb_colorError, getColor(b.C0024b.red_error)));
        } finally {
            a.recycle();
        }
    }

    public void setProgress(int i) {
        this.mProgress = i;
        if (this.mProgress == this.aRh) {
            GF();
        } else if (this.mProgress == this.aRg) {
            GE();
        } else if (this.mProgress < this.aRh) {
            GC();
        } else {
            GD();
        }
        invalidate();
    }

    protected void GC() {
        if (getErrorText() != null) {
            setText(getErrorText());
        }
        setBackgroundCompat(getErrorDrawable());
    }

    protected void GD() {
        if (getLoadingText() != null) {
            setText(getLoadingText());
        }
        setBackgroundCompat(getNormalDrawable());
    }

    protected void GE() {
        if (getCompleteText() != null) {
            setText(getCompleteText());
        }
        setBackgroundCompat(getCompleteDrawable());
    }

    protected void GF() {
        if (getNormalText() != null) {
            setText(getNormalText());
        }
        setBackgroundCompat(getNormalDrawable());
    }

    @Override // android.widget.TextView, android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.mProgress > this.aRh && this.mProgress < this.aRg) {
            l(canvas);
        }
        super.onDraw(canvas);
    }

    public int getProgress() {
        return this.mProgress;
    }

    public int getMaxProgress() {
        return this.aRg;
    }

    public int getMinProgress() {
        return this.aRh;
    }

    public GradientDrawable getProgressDrawable() {
        return this.aRi;
    }

    public GradientDrawable getCompleteDrawable() {
        return this.aRj;
    }

    public CharSequence getLoadingText() {
        return this.aRl;
    }

    public CharSequence getCompleteText() {
        return this.aRm;
    }

    public void setProgressDrawable(GradientDrawable gradientDrawable) {
        this.aRi = gradientDrawable;
    }

    public void setCompleteDrawable(GradientDrawable gradientDrawable) {
        this.aRj = gradientDrawable;
    }

    @Override // com.dd.processbutton.FlatButton
    public void setNormalText(CharSequence charSequence) {
        super.setNormalText(charSequence);
        if (this.mProgress == this.aRh) {
            setText(charSequence);
        }
    }

    public void setLoadingText(CharSequence charSequence) {
        this.aRl = charSequence;
    }

    public void setCompleteText(CharSequence charSequence) {
        this.aRm = charSequence;
    }

    public GradientDrawable getErrorDrawable() {
        return this.aRk;
    }

    public void setErrorDrawable(GradientDrawable gradientDrawable) {
        this.aRk = gradientDrawable;
    }

    public CharSequence getErrorText() {
        return this.aRn;
    }

    public void setErrorText(CharSequence charSequence) {
        this.aRn = charSequence;
    }

    @Override // android.widget.TextView, android.view.View
    public Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.mProgress = this.mProgress;
        return savedState;
    }

    @Override // android.widget.TextView, android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        if (parcelable instanceof SavedState) {
            SavedState savedState = (SavedState) parcelable;
            this.mProgress = savedState.mProgress;
            super.onRestoreInstanceState(savedState.getSuperState());
            setProgress(this.mProgress);
            return;
        }
        super.onRestoreInstanceState(parcelable);
    }

    public static class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() { // from class: com.dd.processbutton.ProcessButton.SavedState.1
            @Override // android.os.Parcelable.Creator
            /* renamed from: m, reason: merged with bridge method [inline-methods] */
            public SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* renamed from: eA, reason: merged with bridge method [inline-methods] */
            public SavedState[] newArray(int i) {
                return new SavedState[i];
            }
        };
        private int mProgress;

        public SavedState(Parcelable parcelable) {
            super(parcelable);
        }

        private SavedState(Parcel parcel) {
            super(parcel);
            this.mProgress = parcel.readInt();
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.mProgress);
        }
    }
}
