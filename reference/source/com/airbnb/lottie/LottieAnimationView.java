package com.airbnb.lottie;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.annotation.FloatRange;
import android.support.annotation.MainThread;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RawRes;
import android.support.annotation.VisibleForTesting;
import android.support.v7.widget.AppCompatImageView;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.JsonReader;
import android.util.Log;
import android.view.View;
import com.airbnb.lottie.q;
import def.be;
import def.dq;
import def.dy;
import def.ea;
import java.io.StringReader;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* loaded from: classes.dex */
public class LottieAnimationView extends AppCompatImageView {
    private static final String TAG = "LottieAnimationView";

    @Nullable
    private f eA;
    private final j<f> eq;
    private final j<Throwable> er;
    private final h es;
    private String et;

    @RawRes
    private int eu;
    private boolean ev;
    private boolean ew;
    private boolean ex;
    private Set<k> ey;

    @Nullable
    private n<f> ez;

    public LottieAnimationView(Context context) {
        super(context);
        this.eq = new j<f>() { // from class: com.airbnb.lottie.LottieAnimationView.1
            @Override // com.airbnb.lottie.j
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onResult(f fVar) {
                LottieAnimationView.this.setComposition(fVar);
            }
        };
        this.er = new j<Throwable>() { // from class: com.airbnb.lottie.LottieAnimationView.2
            @Override // com.airbnb.lottie.j
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void onResult(Throwable th) {
                throw new IllegalStateException("Unable to parse composition", th);
            }
        };
        this.es = new h();
        this.ev = false;
        this.ew = false;
        this.ex = false;
        this.ey = new HashSet();
        init(null);
    }

    public LottieAnimationView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.eq = new j<f>() { // from class: com.airbnb.lottie.LottieAnimationView.1
            @Override // com.airbnb.lottie.j
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onResult(f fVar) {
                LottieAnimationView.this.setComposition(fVar);
            }
        };
        this.er = new j<Throwable>() { // from class: com.airbnb.lottie.LottieAnimationView.2
            @Override // com.airbnb.lottie.j
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void onResult(Throwable th) {
                throw new IllegalStateException("Unable to parse composition", th);
            }
        };
        this.es = new h();
        this.ev = false;
        this.ew = false;
        this.ex = false;
        this.ey = new HashSet();
        init(attributeSet);
    }

    public LottieAnimationView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.eq = new j<f>() { // from class: com.airbnb.lottie.LottieAnimationView.1
            @Override // com.airbnb.lottie.j
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onResult(f fVar) {
                LottieAnimationView.this.setComposition(fVar);
            }
        };
        this.er = new j<Throwable>() { // from class: com.airbnb.lottie.LottieAnimationView.2
            @Override // com.airbnb.lottie.j
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void onResult(Throwable th) {
                throw new IllegalStateException("Unable to parse composition", th);
            }
        };
        this.es = new h();
        this.ev = false;
        this.ew = false;
        this.ex = false;
        this.ey = new HashSet();
        init(attributeSet);
    }

    private void init(@Nullable AttributeSet attributeSet) {
        String string;
        TypedArray obtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, q.l.LottieAnimationView);
        if (!isInEditMode()) {
            boolean hasValue = obtainStyledAttributes.hasValue(q.l.LottieAnimationView_lottie_rawRes);
            boolean hasValue2 = obtainStyledAttributes.hasValue(q.l.LottieAnimationView_lottie_fileName);
            boolean hasValue3 = obtainStyledAttributes.hasValue(q.l.LottieAnimationView_lottie_url);
            if (hasValue && hasValue2) {
                throw new IllegalArgumentException("lottie_rawRes and lottie_fileName cannot be used at the same time. Please use only one at once.");
            }
            if (hasValue) {
                int resourceId = obtainStyledAttributes.getResourceId(q.l.LottieAnimationView_lottie_rawRes, 0);
                if (resourceId != 0) {
                    setAnimation(resourceId);
                }
            } else if (hasValue2) {
                String string2 = obtainStyledAttributes.getString(q.l.LottieAnimationView_lottie_fileName);
                if (string2 != null) {
                    setAnimation(string2);
                }
            } else if (hasValue3 && (string = obtainStyledAttributes.getString(q.l.LottieAnimationView_lottie_url)) != null) {
                setAnimationFromUrl(string);
            }
        }
        if (obtainStyledAttributes.getBoolean(q.l.LottieAnimationView_lottie_autoPlay, false)) {
            this.ev = true;
            this.ew = true;
        }
        if (obtainStyledAttributes.getBoolean(q.l.LottieAnimationView_lottie_loop, false)) {
            this.es.setRepeatCount(-1);
        }
        if (obtainStyledAttributes.hasValue(q.l.LottieAnimationView_lottie_repeatMode)) {
            setRepeatMode(obtainStyledAttributes.getInt(q.l.LottieAnimationView_lottie_repeatMode, 1));
        }
        if (obtainStyledAttributes.hasValue(q.l.LottieAnimationView_lottie_repeatCount)) {
            setRepeatCount(obtainStyledAttributes.getInt(q.l.LottieAnimationView_lottie_repeatCount, -1));
        }
        setImageAssetsFolder(obtainStyledAttributes.getString(q.l.LottieAnimationView_lottie_imageAssetsFolder));
        setProgress(obtainStyledAttributes.getFloat(q.l.LottieAnimationView_lottie_progress, 0.0f));
        m(obtainStyledAttributes.getBoolean(q.l.LottieAnimationView_lottie_enableMergePathsForKitKatAndAbove, false));
        if (obtainStyledAttributes.hasValue(q.l.LottieAnimationView_lottie_colorFilter)) {
            a(new be("**"), (be) l.ga, (dy<be>) new dy(new r(obtainStyledAttributes.getColor(q.l.LottieAnimationView_lottie_colorFilter, 0))));
        }
        if (obtainStyledAttributes.hasValue(q.l.LottieAnimationView_lottie_scale)) {
            this.es.setScale(obtainStyledAttributes.getFloat(q.l.LottieAnimationView_lottie_scale, 1.0f));
        }
        obtainStyledAttributes.recycle();
        bk();
    }

    @Override // android.support.v7.widget.AppCompatImageView, android.widget.ImageView
    public void setImageResource(int i) {
        aW();
        ba();
        super.setImageResource(i);
    }

    @Override // android.support.v7.widget.AppCompatImageView, android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        a(drawable, true);
    }

    private void a(Drawable drawable, boolean z) {
        if (z && drawable != this.es) {
            aW();
        }
        ba();
        super.setImageDrawable(drawable);
    }

    @Override // android.support.v7.widget.AppCompatImageView, android.widget.ImageView
    public void setImageBitmap(Bitmap bitmap) {
        aW();
        ba();
        super.setImageBitmap(bitmap);
    }

    @Override // android.widget.ImageView, android.view.View, android.graphics.drawable.Drawable.Callback
    public void invalidateDrawable(@NonNull Drawable drawable) {
        if (getDrawable() == this.es) {
            super.invalidateDrawable(this.es);
        } else {
            super.invalidateDrawable(drawable);
        }
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        savedState.et = this.et;
        savedState.eu = this.eu;
        savedState.eD = this.es.getProgress();
        savedState.eE = this.es.isAnimating();
        savedState.eF = this.es.getImageAssetsFolder();
        savedState.repeatMode = this.es.getRepeatMode();
        savedState.repeatCount = this.es.getRepeatCount();
        return savedState;
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.getSuperState());
        this.et = savedState.et;
        if (!TextUtils.isEmpty(this.et)) {
            setAnimation(this.et);
        }
        this.eu = savedState.eu;
        if (this.eu != 0) {
            setAnimation(this.eu);
        }
        setProgress(savedState.eD);
        if (savedState.eE) {
            bd();
        }
        this.es.r(savedState.eF);
        setRepeatMode(savedState.repeatMode);
        setRepeatCount(savedState.repeatCount);
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.ew && this.ev) {
            bd();
        }
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onDetachedFromWindow() {
        if (isAnimating()) {
            bh();
            this.ev = true;
        }
        aW();
        super.onDetachedFromWindow();
    }

    @VisibleForTesting
    void aW() {
        this.es.aW();
    }

    public void m(boolean z) {
        this.es.m(z);
    }

    public boolean aX() {
        return this.es.aX();
    }

    @Deprecated
    public void aY() {
        o(true);
    }

    @Deprecated
    public void n(boolean z) {
        o(z);
    }

    public void aZ() {
        o(true);
    }

    public void o(boolean z) {
        if (this.ex == z) {
            return;
        }
        this.ex = z;
        bk();
    }

    public boolean getUseHardwareAcceleration() {
        return this.ex;
    }

    public void setAnimation(@RawRes int i) {
        this.eu = i;
        this.et = null;
        setCompositionTask(g.b(getContext(), i));
    }

    public void setAnimation(String str) {
        this.et = str;
        this.eu = 0;
        setCompositionTask(g.l(getContext(), str));
    }

    @Deprecated
    public void setAnimationFromJson(String str) {
        setAnimationFromJson(str, null);
    }

    public void setAnimationFromJson(String str, @Nullable String str2) {
        setAnimation(new JsonReader(new StringReader(str)), str2);
    }

    public void setAnimation(JsonReader jsonReader, @Nullable String str) {
        setCompositionTask(g.a(jsonReader, str));
    }

    public void setAnimationFromUrl(String str) {
        setCompositionTask(g.j(getContext(), str));
    }

    private void setCompositionTask(n<f> nVar) {
        bj();
        ba();
        this.ez = nVar.a(this.eq).c(this.er);
    }

    private void ba() {
        if (this.ez != null) {
            this.ez.b(this.eq);
            this.ez.d(this.er);
        }
    }

    public void setComposition(@NonNull f fVar) {
        if (e.DBG) {
            Log.v(TAG, "Set Composition \n" + fVar);
        }
        this.es.setCallback(this);
        this.eA = fVar;
        boolean b = this.es.b(fVar);
        bk();
        if (getDrawable() != this.es || b) {
            setImageDrawable(null);
            setImageDrawable(this.es);
            requestLayout();
            Iterator<k> it = this.ey.iterator();
            while (it.hasNext()) {
                it.next().d(fVar);
            }
        }
    }

    @Nullable
    public f getComposition() {
        return this.eA;
    }

    public boolean bb() {
        return this.es.bb();
    }

    public boolean bc() {
        return this.es.bc();
    }

    @MainThread
    public void bd() {
        this.es.bd();
        bk();
    }

    @MainThread
    public void be() {
        this.es.be();
        bk();
    }

    public void setMinFrame(int i) {
        this.es.setMinFrame(i);
    }

    public float getMinFrame() {
        return this.es.getMinFrame();
    }

    public void setMinProgress(float f) {
        this.es.setMinProgress(f);
    }

    public void setMaxFrame(int i) {
        this.es.setMaxFrame(i);
    }

    public float getMaxFrame() {
        return this.es.getMaxFrame();
    }

    public void setMaxProgress(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        this.es.setMaxProgress(f);
    }

    public void setMinAndMaxFrame(int i, int i2) {
        this.es.setMinAndMaxFrame(i, i2);
    }

    public void setMinAndMaxProgress(@FloatRange(from = 0.0d, to = 1.0d) float f, @FloatRange(from = 0.0d, to = 1.0d) float f2) {
        this.es.setMinAndMaxProgress(f, f2);
    }

    public void bf() {
        this.es.bf();
    }

    public void setSpeed(float f) {
        this.es.setSpeed(f);
    }

    public float getSpeed() {
        return this.es.getSpeed();
    }

    public void a(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        this.es.a(animatorUpdateListener);
    }

    public void removeUpdateListener(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        this.es.b(animatorUpdateListener);
    }

    public void removeAllUpdateListeners() {
        this.es.removeAllUpdateListeners();
    }

    public void a(Animator.AnimatorListener animatorListener) {
        this.es.a(animatorListener);
    }

    public void b(Animator.AnimatorListener animatorListener) {
        this.es.b(animatorListener);
    }

    public void bg() {
        this.es.bg();
    }

    @Deprecated
    public void p(boolean z) {
        this.es.setRepeatCount(z ? -1 : 0);
    }

    public void setRepeatMode(int i) {
        this.es.setRepeatMode(i);
    }

    public int getRepeatMode() {
        return this.es.getRepeatMode();
    }

    public void setRepeatCount(int i) {
        this.es.setRepeatCount(i);
    }

    public int getRepeatCount() {
        return this.es.getRepeatCount();
    }

    public boolean isAnimating() {
        return this.es.isAnimating();
    }

    public void setImageAssetsFolder(String str) {
        this.es.r(str);
    }

    @Nullable
    public String getImageAssetsFolder() {
        return this.es.getImageAssetsFolder();
    }

    @Nullable
    public Bitmap a(String str, @Nullable Bitmap bitmap) {
        return this.es.a(str, bitmap);
    }

    public void setImageAssetDelegate(d dVar) {
        this.es.setImageAssetDelegate(dVar);
    }

    public void setFontAssetDelegate(c cVar) {
        this.es.setFontAssetDelegate(cVar);
    }

    public void setTextDelegate(s sVar) {
        this.es.setTextDelegate(sVar);
    }

    public List<be> a(be beVar) {
        return this.es.a(beVar);
    }

    public <T> void a(be beVar, T t, dy<T> dyVar) {
        this.es.a(beVar, (be) t, (dy<be>) dyVar);
    }

    public <T> void a(be beVar, T t, final ea<T> eaVar) {
        this.es.a(beVar, (be) t, (dy<be>) new dy<T>() { // from class: com.airbnb.lottie.LottieAnimationView.3
            @Override // def.dy
            public T a(dq<T> dqVar) {
                return (T) eaVar.a(dqVar);
            }
        });
    }

    public void setScale(float f) {
        this.es.setScale(f);
        if (getDrawable() == this.es) {
            a((Drawable) null, false);
            a((Drawable) this.es, false);
        }
    }

    public float getScale() {
        return this.es.getScale();
    }

    @MainThread
    public void bh() {
        this.es.bh();
        bk();
    }

    @MainThread
    public void bi() {
        this.es.bi();
        bk();
    }

    public void setFrame(int i) {
        this.es.setFrame(i);
    }

    public int getFrame() {
        return this.es.getFrame();
    }

    public void setProgress(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        this.es.setProgress(f);
    }

    @FloatRange(from = 0.0d, to = 1.0d)
    public float getProgress() {
        return this.es.getProgress();
    }

    public long getDuration() {
        if (this.eA != null) {
            return (long) this.eA.bn();
        }
        return 0L;
    }

    public void setPerformanceTrackingEnabled(boolean z) {
        this.es.setPerformanceTrackingEnabled(z);
    }

    @Nullable
    public p getPerformanceTracker() {
        return this.es.getPerformanceTracker();
    }

    private void bj() {
        this.eA = null;
        this.es.bj();
    }

    private void bk() {
        setLayerType(this.ex && this.es.isAnimating() ? 2 : 1, null);
    }

    public boolean a(@NonNull k kVar) {
        return this.ey.add(kVar);
    }

    public boolean b(@NonNull k kVar) {
        return this.ey.remove(kVar);
    }

    public void bl() {
        this.ey.clear();
    }

    private static class SavedState extends View.BaseSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new Parcelable.Creator<SavedState>() { // from class: com.airbnb.lottie.LottieAnimationView.SavedState.1
            @Override // android.os.Parcelable.Creator
            /* renamed from: d, reason: merged with bridge method [inline-methods] */
            public SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* renamed from: s, reason: merged with bridge method [inline-methods] */
            public SavedState[] newArray(int i) {
                return new SavedState[i];
            }
        };
        float eD;
        boolean eE;
        String eF;
        String et;
        int eu;
        int repeatCount;
        int repeatMode;

        SavedState(Parcelable parcelable) {
            super(parcelable);
        }

        private SavedState(Parcel parcel) {
            super(parcel);
            this.et = parcel.readString();
            this.eD = parcel.readFloat();
            this.eE = parcel.readInt() == 1;
            this.eF = parcel.readString();
            this.repeatMode = parcel.readInt();
            this.repeatCount = parcel.readInt();
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeString(this.et);
            parcel.writeFloat(this.eD);
            parcel.writeInt(this.eE ? 1 : 0);
            parcel.writeString(this.eF);
            parcel.writeInt(this.repeatMode);
            parcel.writeInt(this.repeatCount);
        }
    }
}
