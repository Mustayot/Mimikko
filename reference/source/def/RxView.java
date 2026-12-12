/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahz
 * 原始类名 : RxView
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.support.annotation.RequiresApi;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Predicate;
import java.util.concurrent.Callable;

/* compiled from: RxView.java */
/* loaded from: classes3.dex */
public final class RxView {
    @CheckResult
    @NonNull
    public static Observable<Object> ac(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewAttachesObservable(view, true);
    }

    @CheckResult
    @NonNull
    public static Observable<aid> ad(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewAttachEventObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> ae(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewAttachesObservable(view, false);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> af(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewClickObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<DragEvent> ag(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewDragObservable(view, com.jakewharton.rxbinding2.internal.a.bpi);
    }

    @CheckResult
    @NonNull
    public static Observable<DragEvent> a(@NonNull View view, @NonNull Predicate<? super DragEvent> predicate) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(predicate, "handled == null");
        return new ViewDragObservable(view, predicate);
    }

    @CheckResult
    @NonNull
    @RequiresApi(16)
    public static Observable<Object> ah(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewTreeObserverDrawObservable(view);
    }

    @CheckResult
    @NonNull
    public static ahj<Boolean> ai(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewFocusChangeObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> aj(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewTreeObserverGlobalLayoutObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<MotionEvent> ak(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewHoverObservable(view, com.jakewharton.rxbinding2.internal.a.bpi);
    }

    @CheckResult
    @NonNull
    public static Observable<MotionEvent> b(@NonNull View view, @NonNull Predicate<? super MotionEvent> predicate) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(predicate, "handled == null");
        return new ViewHoverObservable(view, predicate);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> al(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewLayoutChangeObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<aip> am(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewLayoutChangeEventObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> an(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewLongClickObservable(view, com.jakewharton.rxbinding2.internal.a.bph);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> a(@NonNull View view, @NonNull Callable<Boolean> callable) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(callable, "handled == null");
        return new ViewLongClickObservable(view, callable);
    }

    @CheckResult
    @NonNull
    public static Observable<Object> b(@NonNull View view, @NonNull Callable<Boolean> callable) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(callable, "proceedDrawingPass == null");
        return new ViewTreeObserverPreDrawObservable(view, callable);
    }

    @CheckResult
    @NonNull
    @RequiresApi(23)
    public static Observable<ait> ao(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewScrollChangeEventObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<Integer> ap(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewSystemUiVisibilityChangeObservable(view);
    }

    @CheckResult
    @NonNull
    public static Observable<MotionEvent> aq(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewTouchObservable(view, com.jakewharton.rxbinding2.internal.a.bpi);
    }

    @CheckResult
    @NonNull
    public static Observable<MotionEvent> c(@NonNull View view, @NonNull Predicate<? super MotionEvent> predicate) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(predicate, "handled == null");
        return new ViewTouchObservable(view, predicate);
    }

    @CheckResult
    @NonNull
    public static Observable<KeyEvent> ar(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new ViewKeyObservable(view, com.jakewharton.rxbinding2.internal.a.bpi);
    }

    @CheckResult
    @NonNull
    public static Observable<KeyEvent> d(@NonNull View view, @NonNull Predicate<? super KeyEvent> predicate) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        com.jakewharton.rxbinding2.internal.c.b(predicate, "handled == null");
        return new ViewKeyObservable(view, predicate);
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> as(@NonNull final View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new Consumer<Boolean>() { // from class: def.ahz.1
            @Override // io.reactivex.functions.Consumer
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void accept(Boolean bool) {
                view.setActivated(bool.booleanValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> au(@NonNull final View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new Consumer<Boolean>() { // from class: def.ahz.2
            @Override // io.reactivex.functions.Consumer
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void accept(Boolean bool) {
                view.setClickable(bool.booleanValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> av(@NonNull final View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new Consumer<Boolean>() { // from class: def.ahz.3
            @Override // io.reactivex.functions.Consumer
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void accept(Boolean bool) {
                view.setEnabled(bool.booleanValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> aw(@NonNull final View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new Consumer<Boolean>() { // from class: def.ahz.4
            @Override // io.reactivex.functions.Consumer
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void accept(Boolean bool) {
                view.setPressed(bool.booleanValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> ax(@NonNull final View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return new Consumer<Boolean>() { // from class: def.ahz.5
            @Override // io.reactivex.functions.Consumer
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void accept(Boolean bool) {
                view.setSelected(bool.booleanValue());
            }
        };
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> ay(@NonNull View view) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        return k(view, 8);
    }

    @CheckResult
    @NonNull
    public static Consumer<? super Boolean> k(@NonNull final View view, final int i) {
        com.jakewharton.rxbinding2.internal.c.b(view, "view == null");
        if (i == 0) {
            throw new IllegalArgumentException("Setting visibility to VISIBLE when false would have no effect.");
        }
        if (i != 4 && i != 8) {
            throw new IllegalArgumentException("Must set visibility to INVISIBLE or GONE when false.");
        }
        return new Consumer<Boolean>() { // from class: def.ahz.6
            @Override // io.reactivex.functions.Consumer
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public void accept(Boolean bool) {
                view.setVisibility(bool.booleanValue() ? 0 : i);
            }
        };
    }

    private ahz() {
        throw new AssertionError("No instances.");
    }
}
