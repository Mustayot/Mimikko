/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qy
 * 原始类名 : ViewTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.support.annotation.CallSuper;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: ViewTarget.java */
/* loaded from: classes.dex */
public abstract class ViewTarget<T extends View, Z> extends BaseTarget<Z> {
    private static final String TAG = "ViewTarget";
    private static boolean aJa;

    @Nullable
    private static Integer aJb;
    private final a aJc;

    @Nullable
    private View.OnAttachStateChangeListener aJd;
    private boolean aJe;
    private boolean aJf;
    protected final T view;

    public qy(@NonNull T t) {
        this.view = (T) rx.checkNotNull(t);
        this.aJc = new R(t);
    }

    @Deprecated
    public qy(@NonNull T t, boolean z) {
        this(t);
        if (z) {
            Bq();
        }
    }

    @NonNull
    public final qy<T, Z> Bn() {
        if (this.aJd != null) {
            return this;
        }
        this.aJd = new View.OnAttachStateChangeListener() { // from class: def.qy.1
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                qy.this.Bo();
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                qy.this.Bp();
            }
        };
        Br();
        return this;
    }

    void Bo() {
        com.bumptech.glide.request.c Ai = Ai();
        if (Ai == null || !Ai.isPaused()) {
            return;
        }
        Ai.begin();
    }

    void Bp() {
        com.bumptech.glide.request.c Ai = Ai();
        if (Ai == null || Ai.isCancelled() || Ai.isPaused()) {
            return;
        }
        this.aJe = true;
        Ai.pause();
        this.aJe = false;
    }

    @NonNull
    public final qy<T, Z> Bq() {
        this.aJc.aJj = true;
        return this;
    }

    @Override // def.qk, def.qw
    @CallSuper
    public void j(@Nullable Drawable drawable) {
        super.j(drawable);
        Br();
    }

    private void Br() {
        if (this.aJd == null || this.aJf) {
            return;
        }
        this.view.addOnAttachStateChangeListener(this.aJd);
        this.aJf = true;
    }

    private void Bs() {
        if (this.aJd == null || !this.aJf) {
            return;
        }
        this.view.removeOnAttachStateChangeListener(this.aJd);
        this.aJf = false;
    }

    @NonNull
    public T getView() {
        return this.view;
    }

    @Override // def.qw
    @CallSuper
    public void a(@NonNull qv qvVar) {
        this.aJc.a(qvVar);
    }

    @Override // def.qw
    @CallSuper
    public void b(@NonNull qv qvVar) {
        this.aJc.b(qvVar);
    }

    @Override // def.qk, def.qw
    @CallSuper
    public void i(@Nullable Drawable drawable) {
        super.i(drawable);
        this.aJc.Bu();
        if (this.aJe) {
            return;
        }
        Bs();
    }

    @Override // def.qk, def.qw
    public void k(@Nullable com.bumptech.glide.request.c cVar) {
        setTag(cVar);
    }

    @Override // def.qk, def.qw
    @Nullable
    public com.bumptech.glide.request.c Ai() {
        Object tag = getTag();
        if (tag == null) {
            return null;
        }
        if (tag instanceof com.bumptech.glide.request.c) {
            return (com.bumptech.glide.request.c) tag;
        }
        throw new IllegalArgumentException("You must not call setTag() on a view Glide is targeting");
    }

    public String toString() {
        return "Target for: " + this.view;
    }

    private void setTag(@Nullable Object obj) {
        if (aJb == null) {
            aJa = true;
            this.view.setTag(obj);
        } else {
            this.view.setTag(aJb.intValue(), obj);
        }
    }

    @Nullable
    private Object getTag() {
        if (aJb == null) {
            return this.view.getTag();
        }
        return this.view.getTag(aJb.intValue());
    }

    public static void cZ(int i) {
        if (aJb != null || aJa) {
            throw new IllegalArgumentException("You cannot set the tag id more than once or change the tag id after the first request has been made");
        }
        aJb = Integer.valueOf(i);
    }

    /* compiled from: ViewTarget.java */
    @VisibleForTesting
    static final class R {
        private static final int aJh = 0;

        @VisibleForTesting
        @Nullable
        static Integer aJi;
        private final List<qv> aAl = new ArrayList();
        boolean aJj;

        @Nullable
        private ViewTreeObserverOnPreDrawListenerC0149a aJk;
        private final View view;

        private boolean da(int i) {
            return i > 0 || i == Integer.MIN_VALUE;
        }

        a(@NonNull View view) {
            this.view = view;
        }

        private static int bj(@NonNull Context context) {
            if (aJi == null) {
                Display defaultDisplay = ((WindowManager) rx.checkNotNull((WindowManager) context.getSystemService("window"))).getDefaultDisplay();
                Point point = new Point();
                defaultDisplay.getSize(point);
                aJi = Integer.valueOf(Math.max(point.x, point.y));
            }
            return aJi.intValue();
        }

        private void aw(int i, int i2) {
            Iterator it = new ArrayList(this.aAl).iterator();
            while (it.hasNext()) {
                ((qv) it.next()).av(i, i2);
            }
        }

        void Bt() {
            if (this.aAl.isEmpty()) {
                return;
            }
            int Bw = Bw();
            int Bv = Bv();
            if (ax(Bw, Bv)) {
                aw(Bw, Bv);
                Bu();
            }
        }

        void a(@NonNull qv qvVar) {
            int Bw = Bw();
            int Bv = Bv();
            if (ax(Bw, Bv)) {
                qvVar.av(Bw, Bv);
                return;
            }
            if (!this.aAl.contains(qvVar)) {
                this.aAl.add(qvVar);
            }
            if (this.aJk == null) {
                ViewTreeObserver viewTreeObserver = this.view.getViewTreeObserver();
                this.aJk = new ViewTreeObserverOnPreDrawListenerC0149a(this);
                viewTreeObserver.addOnPreDrawListener(this.aJk);
            }
        }

        void b(@NonNull qv qvVar) {
            this.aAl.remove(qvVar);
        }

        void Bu() {
            ViewTreeObserver viewTreeObserver = this.view.getViewTreeObserver();
            if (viewTreeObserver.isAlive()) {
                viewTreeObserver.removeOnPreDrawListener(this.aJk);
            }
            this.aJk = null;
            this.aAl.clear();
        }

        private boolean ax(int i, int i2) {
            return da(i) && da(i2);
        }

        private int Bv() {
            int paddingTop = this.view.getPaddingTop() + this.view.getPaddingBottom();
            ViewGroup.LayoutParams layoutParams = this.view.getLayoutParams();
            return k(this.view.getHeight(), layoutParams != null ? layoutParams.height : 0, paddingTop);
        }

        private int Bw() {
            int paddingLeft = this.view.getPaddingLeft() + this.view.getPaddingRight();
            ViewGroup.LayoutParams layoutParams = this.view.getLayoutParams();
            return k(this.view.getWidth(), layoutParams != null ? layoutParams.width : 0, paddingLeft);
        }

        private int k(int i, int i2, int i3) {
            int i4 = i2 - i3;
            if (i4 > 0) {
                return i4;
            }
            if (this.aJj && this.view.isLayoutRequested()) {
                return 0;
            }
            int i5 = i - i3;
            if (i5 > 0) {
                return i5;
            }
            if (this.view.isLayoutRequested() || i2 != -2) {
                return 0;
            }
            if (Log.isLoggable(qy.TAG, 4)) {
                Log.i(qy.TAG, "Glide treats LayoutParams.WRAP_CONTENT as a request for an image the size of this device's screen dimensions. If you want to load the original image and are ok with the corresponding memory cost and OOMs (depending on the input size), use .override(Target.SIZE_ORIGINAL). Otherwise, use LayoutParams.MATCH_PARENT, set layout_width and layout_height to fixed dimension, or use .override() with fixed dimensions.");
            }
            return bj(this.view.getContext());
        }

        /* compiled from: ViewTarget.java */
        /* renamed from: def.qy$a$a, reason: collision with other inner class name */
        private static final class ViewTreeObserverOnPreDrawListenerC0149a implements ViewTreeObserver.OnPreDrawListener {
            private final WeakReference<a> aJl;

            ViewTreeObserverOnPreDrawListenerC0149a(@NonNull a aVar) {
                this.aJl = new WeakReference<>(aVar);
            }

            @Override // android.view.ViewTreeObserver.OnPreDrawListener
            public boolean onPreDraw() {
                if (Log.isLoggable(qy.TAG, 2)) {
                    Log.v(qy.TAG, "OnGlobalLayoutListener called attachStateListener=" + this);
                }
                a aVar = this.aJl.get();
                if (aVar == null) {
                    return true;
                }
                aVar.Bt();
                return true;
            }
        }
    }
}
