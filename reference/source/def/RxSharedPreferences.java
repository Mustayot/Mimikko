/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.yw
 * 原始类名 : RxSharedPreferences
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/yw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.content.SharedPreferences;
import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.Preference;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.ObservableEmitter;
import DoubleSupplier.reactivex.ObservableOnSubscribe;
import DoubleSupplier.reactivex.functions.Cancellable;
import java.util.Collections;
import java.util.Set;

/* compiled from: RxSharedPreferences.java */
/* loaded from: classes.dex */
public final class RxSharedPreferences {
    private static final Float aRP = Float.valueOf(0.0f);
    private static final Integer aRQ = 0;
    private static final Boolean aRR = false;
    private static final Long aRS = 0L;
    private final SharedPreferences aRK;
    private final Observable<String> aRT;

    @CheckResult
    @NonNull
    public static yw b(@NonNull SharedPreferences sharedPreferences) {
        ys.b(sharedPreferences, "preferences == null");
        return new RxSharedPreferences(sharedPreferences);
    }

    private yw(final SharedPreferences sharedPreferences) {
        this.aRK = sharedPreferences;
        this.aRT = Observable.create(new ObservableOnSubscribe<String>() { // from class: def.yw.1
            @Override // io.reactivex.ObservableOnSubscribe
            public void subscribe(final ObservableEmitter<String> observableEmitter) throws Exception {
                final SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener = new SharedPreferences.OnSharedPreferenceChangeListener() { // from class: def.yw.1.1
                    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
                    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences2, String str) {
                        observableEmitter.onNext(str);
                    }
                };
                observableEmitter.setCancellable(new Cancellable() { // from class: def.yw.1.2
                    @Override // io.reactivex.functions.Cancellable
                    public void cancel() throws Exception {
                        sharedPreferences.unregisterOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
                    }
                });
                sharedPreferences.registerOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
            }
        }).share();
    }

    @CheckResult
    @NonNull
    public yt<Boolean> bZ(@NonNull String str) {
        return a(str, aRR);
    }

    @CheckResult
    @NonNull
    public yt<Boolean> a(@NonNull String str, @Nullable Boolean bool) {
        ys.b(str, "key == null");
        return new RealPreference(this.aRK, str, bool, ym.aRF, this.aRT);
    }

    @CheckResult
    @NonNull
    public <T extends Enum<T>> yt<T> d(@NonNull String str, @NonNull Class<T> cls) {
        return a(str, (String) null, (Class<String>) cls);
    }

    @CheckResult
    @NonNull
    public <T extends Enum<T>> yt<T> a(@NonNull String str, @Nullable T t, @NonNull Class<T> cls) {
        ys.b(str, "key == null");
        ys.b(cls, "enumClass == null");
        return new RealPreference(this.aRK, str, t, new EnumAdapter(cls), this.aRT);
    }

    @CheckResult
    @NonNull
    public yt<Float> ca(@NonNull String str) {
        return a(str, aRP);
    }

    @CheckResult
    @NonNull
    public yt<Float> a(@NonNull String str, @Nullable Float f) {
        ys.b(str, "key == null");
        return new RealPreference(this.aRK, str, f, yp.aRH, this.aRT);
    }

    @CheckResult
    @NonNull
    public yt<Integer> cb(@NonNull String str) {
        return b(str, aRQ);
    }

    @CheckResult
    @NonNull
    public yt<Integer> b(@NonNull String str, @Nullable Integer num) {
        ys.b(str, "key == null");
        return new RealPreference(this.aRK, str, num, yq.aRI, this.aRT);
    }

    @CheckResult
    @NonNull
    public yt<Long> cc(@NonNull String str) {
        return b(str, aRS);
    }

    @CheckResult
    @NonNull
    public yt<Long> b(@NonNull String str, @Nullable Long l) {
        ys.b(str, "key == null");
        return new RealPreference(this.aRK, str, l, yr.aRJ, this.aRT);
    }

    @CheckResult
    @NonNull
    public <T> yt<T> a(@NonNull String str, @NonNull yt.a<T> aVar) {
        return a(str, (String) null, (yt.a<String>) aVar);
    }

    @CheckResult
    @NonNull
    public <T> yt<T> a(@NonNull String str, @Nullable T t, @NonNull yt.a<T> aVar) {
        ys.b(str, "key == null");
        ys.b(aVar, "adapter == null");
        return new RealPreference(this.aRK, str, t, aVar, this.aRT);
    }

    @CheckResult
    @NonNull
    public yt<String> cd(@NonNull String str) {
        return B(str, null);
    }

    @CheckResult
    @NonNull
    public yt<String> B(@NonNull String str, @Nullable String str2) {
        ys.b(str, "key == null");
        return new RealPreference(this.aRK, str, str2, yx.aRZ, this.aRT);
    }

    @CheckResult
    @NonNull
    @TargetApi(11)
    public yt<Set<String>> ce(@NonNull String str) {
        return a(str, Collections.emptySet());
    }

    @CheckResult
    @NonNull
    @TargetApi(11)
    public yt<Set<String>> a(@NonNull String str, @NonNull Set<String> set) {
        ys.b(str, "key == null");
        return new RealPreference(this.aRK, str, set, yy.aSa, this.aRT);
    }
}
