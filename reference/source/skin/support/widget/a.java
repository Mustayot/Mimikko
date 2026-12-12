package skin.support.widget;

import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.support.v4.view.ViewCompat;
import android.util.AttributeSet;
import android.view.View;
import def.clm;
import def.clw;

/* compiled from: SkinCompatBackgroundHelper.java */
/* loaded from: classes2.dex */
public class a extends c {
    private int mBackgroundResId = 0;
    private final View mView;

    public a(View view) {
        this.mView = view;
    }

    public void loadFromAttributes(AttributeSet attributeSet, int i) {
        TypedArray obtainStyledAttributes = this.mView.getContext().obtainStyledAttributes(attributeSet, clm.l.SkinBackgroundHelper, i, 0);
        try {
            if (obtainStyledAttributes.hasValue(clm.l.SkinBackgroundHelper_android_background)) {
                this.mBackgroundResId = obtainStyledAttributes.getResourceId(clm.l.SkinBackgroundHelper_android_background, 0);
            }
            obtainStyledAttributes.recycle();
            aeq();
        } catch (Throwable th) {
            obtainStyledAttributes.recycle();
            throw th;
        }
    }

    public void onSetBackgroundResource(int i) {
        this.mBackgroundResId = i;
        aeq();
    }

    @Override // skin.support.widget.c
    public void aeq() {
        Drawable as;
        this.mBackgroundResId = tq(this.mBackgroundResId);
        if (this.mBackgroundResId == 0 || (as = clw.as(this.mView.getContext(), this.mBackgroundResId)) == null) {
            return;
        }
        int paddingLeft = this.mView.getPaddingLeft();
        int paddingTop = this.mView.getPaddingTop();
        int paddingRight = this.mView.getPaddingRight();
        int paddingBottom = this.mView.getPaddingBottom();
        ViewCompat.setBackground(this.mView, as);
        this.mView.setPadding(paddingLeft, paddingTop, paddingRight, paddingBottom);
    }
}
