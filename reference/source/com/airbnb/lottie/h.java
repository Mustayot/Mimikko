package com.airbnb.lottie;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Typeface;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.FloatRange;
import android.support.annotation.IntRange;
import android.support.annotation.MainThread;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import android.view.View;
import def.ax;
import def.ay;
import def.be;
import def.cp;
import def.dk;
import def.dm;
import def.dq;
import def.dy;
import def.ea;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* compiled from: LottieDrawable.java */
/* loaded from: classes.dex */
public class h extends Drawable implements Animatable, Drawable.Callback {
    public static final int INFINITE = -1;
    public static final int RESTART = 1;
    public static final int REVERSE = 2;
    private static final String TAG = "h";
    private f eA;

    @Nullable
    private String eF;

    @Nullable
    private ay fg;

    @Nullable
    private d fh;

    @Nullable
    private ax fi;

    @Nullable
    com.airbnb.lottie.c fj;

    @Nullable
    s fk;
    private boolean fl;

    @Nullable
    private com.airbnb.lottie.model.layer.b fm;
    private boolean fn;
    private final Matrix matrix = new Matrix();
    private final dk fc = new dk();
    private float scale = 1.0f;
    private final Set<a> fe = new HashSet();
    private final ArrayList<b> ff = new ArrayList<>();
    private int alpha = 255;

    /* compiled from: LottieDrawable.java */
    private interface b {
        void c(f fVar);
    }

    /* compiled from: LottieDrawable.java */
    @Retention(RetentionPolicy.SOURCE)
    public @interface c {
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    public h() {
        this.fc.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.airbnb.lottie.h.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                if (h.this.fm != null) {
                    h.this.fm.setProgress(h.this.fc.dV());
                }
            }
        });
    }

    public boolean bb() {
        return this.fm != null && this.fm.bb();
    }

    public boolean bc() {
        return this.fm != null && this.fm.bc();
    }

    public boolean by() {
        return this.fl;
    }

    public void m(boolean z) {
        if (this.fl == z) {
            return;
        }
        if (Build.VERSION.SDK_INT < 19) {
            Log.w(TAG, "Merge paths are not supported pre-Kit Kat.");
            return;
        }
        this.fl = z;
        if (this.eA != null) {
            bz();
        }
    }

    public boolean aX() {
        return this.fl;
    }

    public void r(@Nullable String str) {
        this.eF = str;
    }

    @Nullable
    public String getImageAssetsFolder() {
        return this.eF;
    }

    public void aW() {
        if (this.fg != null) {
            this.fg.aW();
        }
    }

    public boolean b(f fVar) {
        if (this.eA == fVar) {
            return false;
        }
        bj();
        this.eA = fVar;
        bz();
        this.fc.setComposition(fVar);
        setProgress(this.fc.getAnimatedFraction());
        setScale(this.scale);
        bD();
        Iterator it = new ArrayList(this.ff).iterator();
        while (it.hasNext()) {
            ((b) it.next()).c(fVar);
            it.remove();
        }
        this.ff.clear();
        fVar.setPerformanceTrackingEnabled(this.fn);
        return true;
    }

    public void setPerformanceTrackingEnabled(boolean z) {
        this.fn = z;
        if (this.eA != null) {
            this.eA.setPerformanceTrackingEnabled(z);
        }
    }

    @Nullable
    public p getPerformanceTracker() {
        if (this.eA != null) {
            return this.eA.getPerformanceTracker();
        }
        return null;
    }

    private void bz() {
        this.fm = new com.airbnb.lottie.model.layer.b(this, cp.e(this.eA), this.eA.bq(), this.eA);
    }

    public void bj() {
        aW();
        if (this.fc.isRunning()) {
            this.fc.cancel();
        }
        this.eA = null;
        this.fm = null;
        this.fg = null;
        this.fc.bj();
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void invalidateSelf() {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.invalidateDrawable(this);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(@IntRange(from = 0, to = 255) int i) {
        this.alpha = i;
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.alpha;
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(@Nullable ColorFilter colorFilter) {
        Log.w(e.TAG, "Use addColorFilter instead.");
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(@NonNull Canvas canvas) {
        float f;
        e.beginSection("Drawable#draw");
        if (this.fm == null) {
            return;
        }
        float f2 = this.scale;
        float a2 = a(canvas);
        if (f2 > a2) {
            f = this.scale / a2;
        } else {
            a2 = f2;
            f = 1.0f;
        }
        if (f > 1.0f) {
            canvas.save();
            float width = this.eA.getBounds().width() / 2.0f;
            float height = this.eA.getBounds().height() / 2.0f;
            float f3 = width * a2;
            float f4 = height * a2;
            canvas.translate((getScale() * width) - f3, (getScale() * height) - f4);
            canvas.scale(f, f, f3, f4);
        }
        this.matrix.reset();
        this.matrix.preScale(a2, a2);
        this.fm.a(canvas, this.matrix, this.alpha);
        e.n("Drawable#draw");
        if (f > 1.0f) {
            canvas.restore();
        }
    }

    @Override // android.graphics.drawable.Animatable
    @MainThread
    public void start() {
        bd();
    }

    @Override // android.graphics.drawable.Animatable
    @MainThread
    public void stop() {
        bA();
    }

    @Override // android.graphics.drawable.Animatable
    public boolean isRunning() {
        return isAnimating();
    }

    @MainThread
    public void bd() {
        if (this.fm == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.6
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.bd();
                }
            });
        } else {
            this.fc.bd();
        }
    }

    @MainThread
    public void bA() {
        this.ff.clear();
        this.fc.bA();
    }

    @MainThread
    public void be() {
        if (this.fm == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.7
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.be();
                }
            });
        } else {
            this.fc.be();
        }
    }

    public void setMinFrame(final int i) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.8
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setMinFrame(i);
                }
            });
        } else {
            this.fc.setMinFrame(i);
        }
    }

    public float getMinFrame() {
        return this.fc.getMinFrame();
    }

    public void setMinProgress(final float f) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.9
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setMinProgress(f);
                }
            });
        } else {
            setMinFrame((int) dm.lerp(this.eA.bo(), this.eA.bp(), f));
        }
    }

    public void setMaxFrame(final int i) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.10
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setMaxFrame(i);
                }
            });
        } else {
            this.fc.setMaxFrame(i);
        }
    }

    public float getMaxFrame() {
        return this.fc.getMaxFrame();
    }

    public void setMaxProgress(@FloatRange(from = 0.0d, to = 1.0d) final float f) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.11
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setMaxProgress(f);
                }
            });
        } else {
            setMaxFrame((int) dm.lerp(this.eA.bo(), this.eA.bp(), f));
        }
    }

    public void setMinAndMaxFrame(final int i, final int i2) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.12
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setMinAndMaxFrame(i, i2);
                }
            });
        } else {
            this.fc.d(i, i2);
        }
    }

    public void setMinAndMaxProgress(@FloatRange(from = 0.0d, to = 1.0d) final float f, @FloatRange(from = 0.0d, to = 1.0d) final float f2) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.13
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setMinAndMaxProgress(f, f2);
                }
            });
        } else {
            setMinAndMaxFrame((int) dm.lerp(this.eA.bo(), this.eA.bp(), f), (int) dm.lerp(this.eA.bo(), this.eA.bp(), f2));
        }
    }

    public void bf() {
        this.fc.bf();
    }

    public void setSpeed(float f) {
        this.fc.setSpeed(f);
    }

    public float getSpeed() {
        return this.fc.getSpeed();
    }

    public void a(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        this.fc.addUpdateListener(animatorUpdateListener);
    }

    public void b(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        this.fc.removeUpdateListener(animatorUpdateListener);
    }

    public void removeAllUpdateListeners() {
        this.fc.removeAllUpdateListeners();
    }

    public void a(Animator.AnimatorListener animatorListener) {
        this.fc.addListener(animatorListener);
    }

    public void b(Animator.AnimatorListener animatorListener) {
        this.fc.removeListener(animatorListener);
    }

    public void bg() {
        this.fc.removeAllListeners();
    }

    public void setFrame(final int i) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.2
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setFrame(i);
                }
            });
        } else {
            this.fc.setFrame(i);
        }
    }

    public int getFrame() {
        return (int) this.fc.dW();
    }

    public void setProgress(@FloatRange(from = 0.0d, to = 1.0d) final float f) {
        if (this.eA == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.3
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.setProgress(f);
                }
            });
        } else {
            setFrame((int) dm.lerp(this.eA.bo(), this.eA.bp(), f));
        }
    }

    @Deprecated
    public void p(boolean z) {
        this.fc.setRepeatCount(z ? -1 : 0);
    }

    public void setRepeatMode(int i) {
        this.fc.setRepeatMode(i);
    }

    public int getRepeatMode() {
        return this.fc.getRepeatMode();
    }

    public void setRepeatCount(int i) {
        this.fc.setRepeatCount(i);
    }

    public int getRepeatCount() {
        return this.fc.getRepeatCount();
    }

    public boolean isLooping() {
        return this.fc.getRepeatCount() == -1;
    }

    public boolean isAnimating() {
        return this.fc.isRunning();
    }

    public void setScale(float f) {
        this.scale = f;
        bD();
    }

    public void setImageAssetDelegate(d dVar) {
        this.fh = dVar;
        if (this.fg != null) {
            this.fg.a(dVar);
        }
    }

    public void setFontAssetDelegate(com.airbnb.lottie.c cVar) {
        this.fj = cVar;
        if (this.fi != null) {
            this.fi.a(cVar);
        }
    }

    public void setTextDelegate(s sVar) {
        this.fk = sVar;
    }

    @Nullable
    public s bB() {
        return this.fk;
    }

    public boolean bC() {
        return this.fk == null && this.eA.br().size() > 0;
    }

    public float getScale() {
        return this.scale;
    }

    public f getComposition() {
        return this.eA;
    }

    private void bD() {
        if (this.eA == null) {
            return;
        }
        float scale = getScale();
        setBounds(0, 0, (int) (this.eA.getBounds().width() * scale), (int) (this.eA.getBounds().height() * scale));
    }

    public void bh() {
        this.ff.clear();
        this.fc.cancel();
    }

    public void bi() {
        this.ff.clear();
        this.fc.bi();
    }

    @FloatRange(from = 0.0d, to = 1.0d)
    public float getProgress() {
        return this.fc.dV();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        if (this.eA == null) {
            return -1;
        }
        return (int) (this.eA.getBounds().width() * getScale());
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        if (this.eA == null) {
            return -1;
        }
        return (int) (this.eA.getBounds().height() * getScale());
    }

    public List<be> a(be beVar) {
        if (this.fm == null) {
            Log.w(e.TAG, "Cannot resolve KeyPath. Composition is not set yet.");
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        this.fm.a(beVar, 0, arrayList, new be(new String[0]));
        return arrayList;
    }

    public <T> void a(final be beVar, final T t, final dy<T> dyVar) {
        if (this.fm == null) {
            this.ff.add(new b() { // from class: com.airbnb.lottie.h.4
                @Override // com.airbnb.lottie.h.b
                public void c(f fVar) {
                    h.this.a(beVar, (be) t, (dy<be>) dyVar);
                }
            });
            return;
        }
        boolean z = true;
        if (beVar.cx() != null) {
            beVar.cx().a(t, dyVar);
        } else {
            List<be> a2 = a(beVar);
            for (int i = 0; i < a2.size(); i++) {
                a2.get(i).cx().a(t, dyVar);
            }
            z = true ^ a2.isEmpty();
        }
        if (z) {
            invalidateSelf();
            if (t == l.fZ) {
                setProgress(getProgress());
            }
        }
    }

    public <T> void a(be beVar, T t, final ea<T> eaVar) {
        a(beVar, (be) t, (dy<be>) new dy<T>() { // from class: com.airbnb.lottie.h.5
            @Override // def.dy
            public T a(dq<T> dqVar) {
                return (T) eaVar.a(dqVar);
            }
        });
    }

    @Nullable
    public Bitmap a(String str, @Nullable Bitmap bitmap) {
        ay bE = bE();
        if (bE == null) {
            Log.w(e.TAG, "Cannot update bitmap. Most likely the drawable is not added to a View which prevents Lottie from getting a Context.");
            return null;
        }
        Bitmap a2 = bE.a(str, bitmap);
        invalidateSelf();
        return a2;
    }

    @Nullable
    public Bitmap s(String str) {
        ay bE = bE();
        if (bE != null) {
            return bE.A(str);
        }
        return null;
    }

    private ay bE() {
        if (getCallback() == null) {
            return null;
        }
        if (this.fg != null && !this.fg.u(getContext())) {
            this.fg.aW();
            this.fg = null;
        }
        if (this.fg == null) {
            this.fg = new ay(getCallback(), this.eF, this.fh, this.eA.bu());
        }
        return this.fg;
    }

    @Nullable
    public Typeface j(String str, String str2) {
        ax bF = bF();
        if (bF != null) {
            return bF.j(str, str2);
        }
        return null;
    }

    private ax bF() {
        if (getCallback() == null) {
            return null;
        }
        if (this.fi == null) {
            this.fi = new ax(getCallback(), this.fj);
        }
        return this.fi;
    }

    @Nullable
    private Context getContext() {
        Drawable.Callback callback = getCallback();
        if (callback != null && (callback instanceof View)) {
            return ((View) callback).getContext();
        }
        return null;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void invalidateDrawable(@NonNull Drawable drawable) {
        Drawable.Callback callback = getCallback();
        if (callback == null) {
            return;
        }
        callback.invalidateDrawable(this);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void scheduleDrawable(@NonNull Drawable drawable, @NonNull Runnable runnable, long j) {
        Drawable.Callback callback = getCallback();
        if (callback == null) {
            return;
        }
        callback.scheduleDrawable(this, runnable, j);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void unscheduleDrawable(@NonNull Drawable drawable, @NonNull Runnable runnable) {
        Drawable.Callback callback = getCallback();
        if (callback == null) {
            return;
        }
        callback.unscheduleDrawable(this, runnable);
    }

    private float a(@NonNull Canvas canvas) {
        return Math.min(canvas.getWidth() / this.eA.getBounds().width(), canvas.getHeight() / this.eA.getBounds().height());
    }

    /* compiled from: LottieDrawable.java */
    private static class a {

        @Nullable
        final ColorFilter colorFilter;
        final String fy;

        @Nullable
        final String fz;

        a(@Nullable String str, @Nullable String str2, @Nullable ColorFilter colorFilter) {
            this.fy = str;
            this.fz = str2;
            this.colorFilter = colorFilter;
        }

        public int hashCode() {
            int hashCode = this.fy != null ? 527 * this.fy.hashCode() : 17;
            return this.fz != null ? hashCode * 31 * this.fz.hashCode() : hashCode;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return hashCode() == aVar.hashCode() && this.colorFilter == aVar.colorFilter;
        }
    }
}
