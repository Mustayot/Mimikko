package skin.support.widget;

import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.widget.ImageView;
import def.clm;
import def.clw;

/* compiled from: SkinCompatImageHelper.java */
/* loaded from: classes2.dex */
public class d extends c {
    private static final String TAG = "d";
    private int eig = 0;
    private int eih = 0;
    private final ImageView mView;

    public d(ImageView imageView) {
        this.mView = imageView;
    }

    public void loadFromAttributes(AttributeSet attributeSet, int i) {
        TypedArray typedArray;
        try {
            typedArray = this.mView.getContext().obtainStyledAttributes(attributeSet, clm.l.SkinCompatImageView, i, 0);
            try {
                this.eig = typedArray.getResourceId(clm.l.SkinCompatImageView_android_src, 0);
                this.eih = typedArray.getResourceId(clm.l.SkinCompatImageView_srcCompat, 0);
                if (typedArray != null) {
                    typedArray.recycle();
                }
                aeq();
            } catch (Throwable th) {
                th = th;
                if (typedArray != null) {
                    typedArray.recycle();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            typedArray = null;
        }
    }

    public void setImageResource(int i) {
        this.eig = i;
        aeq();
    }

    @Override // skin.support.widget.c
    public void aeq() {
        Drawable as;
        this.eih = tq(this.eih);
        if (this.eih != 0) {
            Drawable as2 = clw.as(this.mView.getContext(), this.eih);
            if (as2 != null) {
                this.mView.setImageDrawable(as2);
                return;
            }
            return;
        }
        this.eig = tq(this.eig);
        if (this.eig == 0 || (as = clw.as(this.mView.getContext(), this.eig)) == null) {
            return;
        }
        this.mView.setImageDrawable(as);
    }
}
