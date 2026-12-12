package skin.support.widget;

import android.R;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Shader;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.graphics.drawable.shapes.Shape;
import android.os.Build;
import android.util.AttributeSet;
import android.widget.ProgressBar;
import def.clm;
import def.clw;
import def.cmm;

/* compiled from: SkinCompatProgressBarHelper.java */
/* loaded from: classes2.dex */
public class e extends c {
    private int eij = 0;
    private int eik = 0;
    private int eil = 0;
    private Bitmap mSampleTile;
    private final ProgressBar mView;

    e(ProgressBar progressBar) {
        this.mView = progressBar;
    }

    void loadFromAttributes(AttributeSet attributeSet, int i) {
        TypedArray obtainStyledAttributes = this.mView.getContext().obtainStyledAttributes(attributeSet, clm.l.SkinCompatProgressBar, i, 0);
        this.eij = obtainStyledAttributes.getResourceId(clm.l.SkinCompatProgressBar_android_indeterminateDrawable, 0);
        this.eik = obtainStyledAttributes.getResourceId(clm.l.SkinCompatProgressBar_android_progressDrawable, 0);
        obtainStyledAttributes.recycle();
        if (Build.VERSION.SDK_INT > 21) {
            TypedArray obtainStyledAttributes2 = this.mView.getContext().obtainStyledAttributes(attributeSet, new int[]{R.attr.indeterminateTint}, i, 0);
            this.eil = obtainStyledAttributes2.getResourceId(0, 0);
            obtainStyledAttributes2.recycle();
        }
        aeq();
    }

    private Drawable tileify(Drawable drawable, boolean z) {
        if (cmm.J(drawable)) {
            Drawable K = cmm.K(drawable);
            if (K != null) {
                cmm.c(drawable, tileify(K, z));
            }
        } else if (cmm.L(drawable)) {
            Drawable M = cmm.M(drawable);
            if (M != null) {
                cmm.d(drawable, tileify(M, z));
            }
        } else {
            if (drawable instanceof LayerDrawable) {
                LayerDrawable layerDrawable = (LayerDrawable) drawable;
                int numberOfLayers = layerDrawable.getNumberOfLayers();
                Drawable[] drawableArr = new Drawable[numberOfLayers];
                for (int i = 0; i < numberOfLayers; i++) {
                    int id = layerDrawable.getId(i);
                    drawableArr[i] = tileify(layerDrawable.getDrawable(i), id == 16908301 || id == 16908303);
                }
                LayerDrawable layerDrawable2 = new LayerDrawable(drawableArr);
                for (int i2 = 0; i2 < numberOfLayers; i2++) {
                    layerDrawable2.setId(i2, layerDrawable.getId(i2));
                }
                return layerDrawable2;
            }
            if (drawable instanceof BitmapDrawable) {
                BitmapDrawable bitmapDrawable = (BitmapDrawable) drawable;
                Bitmap bitmap = bitmapDrawable.getBitmap();
                if (this.mSampleTile == null) {
                    this.mSampleTile = bitmap;
                }
                ShapeDrawable shapeDrawable = new ShapeDrawable(getDrawableShape());
                shapeDrawable.getPaint().setShader(new BitmapShader(bitmap, Shader.TileMode.REPEAT, Shader.TileMode.CLAMP));
                shapeDrawable.getPaint().setColorFilter(bitmapDrawable.getPaint().getColorFilter());
                return z ? new ClipDrawable(shapeDrawable, 3, 1) : shapeDrawable;
            }
        }
        return drawable;
    }

    private Drawable tileifyIndeterminate(Drawable drawable) {
        if (!(drawable instanceof AnimationDrawable)) {
            return drawable;
        }
        AnimationDrawable animationDrawable = (AnimationDrawable) drawable;
        int numberOfFrames = animationDrawable.getNumberOfFrames();
        AnimationDrawable animationDrawable2 = new AnimationDrawable();
        animationDrawable2.setOneShot(animationDrawable.isOneShot());
        for (int i = 0; i < numberOfFrames; i++) {
            Drawable tileify = tileify(animationDrawable.getFrame(i), true);
            tileify.setLevel(10000);
            animationDrawable2.addFrame(tileify, animationDrawable.getDuration(i));
        }
        animationDrawable2.setLevel(10000);
        return animationDrawable2;
    }

    private Shape getDrawableShape() {
        return new RoundRectShape(new float[]{5.0f, 5.0f, 5.0f, 5.0f, 5.0f, 5.0f, 5.0f, 5.0f}, null, null);
    }

    @Override // skin.support.widget.c
    public void aeq() {
        this.eij = tq(this.eij);
        if (this.eij != 0) {
            Drawable as = clw.as(this.mView.getContext(), this.eij);
            as.setBounds(this.mView.getIndeterminateDrawable().getBounds());
            this.mView.setIndeterminateDrawable(tileifyIndeterminate(as));
        }
        this.eik = tr(this.eik);
        if (this.eik != 0) {
            this.mView.setProgressDrawable(tileify(clw.as(this.mView.getContext(), this.eik), false));
        }
        if (Build.VERSION.SDK_INT > 21) {
            this.eil = tq(this.eil);
            if (this.eil != 0) {
                this.mView.setIndeterminateTintList(clw.getColorStateList(this.mView.getContext(), this.eil));
            }
        }
    }

    private int tr(int i) {
        if (i == clm.f.abc_ratingbar_material) {
            return 0;
        }
        return tq(i);
    }
}
