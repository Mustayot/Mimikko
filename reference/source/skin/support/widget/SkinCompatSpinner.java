package skin.support.widget;

import android.R;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Build;
import android.support.annotation.DrawableRes;
import android.support.v7.widget.AppCompatSpinner;
import android.util.AttributeSet;
import android.util.Log;
import def.clm;
import def.clw;

/* loaded from: classes2.dex */
public class SkinCompatSpinner extends AppCompatSpinner implements g {
    private static final int[] ATTRS_ANDROID_SPINNERMODE = {R.attr.spinnerMode};
    private static final int MODE_DIALOG = 0;
    private static final int MODE_DROPDOWN = 1;
    private static final int MODE_THEME = -1;
    private static final String TAG = "SkinCompatSpinner";
    private a cnK;
    private int eio;

    public SkinCompatSpinner(Context context) {
        this(context, (AttributeSet) null);
    }

    public SkinCompatSpinner(Context context, int i) {
        this(context, null, clm.b.spinnerStyle, i);
    }

    public SkinCompatSpinner(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, clm.b.spinnerStyle);
    }

    public SkinCompatSpinner(Context context, AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, -1);
    }

    public SkinCompatSpinner(Context context, AttributeSet attributeSet, int i, int i2) {
        this(context, attributeSet, i, i2, null);
    }

    /* JADX WARN: Removed duplicated region for block: B:35:0x0055  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public SkinCompatSpinner(Context context, AttributeSet attributeSet, int i, int i2, Resources.Theme theme) {
        super(context, attributeSet, i, i2, theme);
        TypedArray obtainStyledAttributes;
        this.eio = 0;
        TypedArray obtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, clm.l.Spinner, i, 0);
        if (getPopupContext() != null) {
            if (i2 == -1) {
                if (Build.VERSION.SDK_INT >= 11) {
                    TypedArray typedArray = null;
                    try {
                        try {
                            obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ATTRS_ANDROID_SPINNERMODE, i, 0);
                        } catch (Exception e) {
                            e = e;
                        }
                    } catch (Throwable th) {
                        th = th;
                    }
                    try {
                        i2 = obtainStyledAttributes.hasValue(0) ? obtainStyledAttributes.getInt(0, 0) : i2;
                        if (obtainStyledAttributes != null) {
                            obtainStyledAttributes.recycle();
                        }
                    } catch (Exception e2) {
                        typedArray = obtainStyledAttributes;
                        e = e2;
                        Log.i(TAG, "Could not read android:spinnerMode", e);
                        if (typedArray != null) {
                            typedArray.recycle();
                        }
                        if (i2 == 1) {
                        }
                        obtainStyledAttributes2.recycle();
                        this.cnK = new a(this);
                        this.cnK.loadFromAttributes(attributeSet, i);
                    } catch (Throwable th2) {
                        th = th2;
                        typedArray = obtainStyledAttributes;
                        if (typedArray != null) {
                            typedArray.recycle();
                        }
                        throw th;
                    }
                } else {
                    i2 = 1;
                }
            }
            if (i2 == 1) {
                TypedArray obtainStyledAttributes3 = getPopupContext().obtainStyledAttributes(attributeSet, clm.l.Spinner, i, 0);
                this.eio = obtainStyledAttributes3.getResourceId(clm.l.Spinner_android_popupBackground, 0);
                obtainStyledAttributes3.recycle();
            }
        }
        obtainStyledAttributes2.recycle();
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, i);
    }

    @Override // android.support.v7.widget.AppCompatSpinner, android.widget.Spinner
    public void setPopupBackgroundResource(@DrawableRes int i) {
        super.setPopupBackgroundResource(i);
        this.eio = i;
        bcu();
    }

    private void bcu() {
        this.eio = c.tq(this.eio);
        if (this.eio != 0) {
            setPopupBackgroundDrawable(clw.as(getContext(), this.eio));
        }
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.cnK != null) {
            this.cnK.aeq();
        }
        bcu();
    }
}
