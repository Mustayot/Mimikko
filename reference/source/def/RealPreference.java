/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.yv
 * 原始类名 : RealPreference
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/yv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.SharedPreferences;
import android.support.annotation.CheckResult;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.Preference;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;

/* compiled from: RealPreference.java */
/* loaded from: classes.dex */
final class RealPreference<T> implements Preference<T> {
    private final SharedPreferences aRK;
    private final yt.a<T> aRL;
    private final Observable<T> aRM;
    private final T defaultValue;
    private final String key;

    yv(SharedPreferences sharedPreferences, final String str, T t, yt.a<T> aVar, Observable<String> observable) {
        this.aRK = sharedPreferences;
        this.key = str;
        this.defaultValue = t;
        this.aRL = aVar;
        this.aRM = (Observable<T>) observable.filter(new Predicate<String>() { // from class: def.yv.2
            @Override // io.reactivex.functions.Predicate
            /* renamed from: bY, reason: merged with bridge method [inline-methods] */
            public boolean test(String str2) throws Exception {
                return str.equals(str2);
            }
        }).startWith((Observable<String>) "<init>").map(new Function<String, T>() { // from class: def.yv.1
            @Override // io.reactivex.functions.Function
            /* renamed from: bX, reason: merged with bridge method [inline-methods] */
            public T apply(String str2) throws Exception {
                return (T) yv.this.get();
            }
        });
    }

    @Override // def.yt
    @NonNull
    public String key() {
        return this.key;
    }

    @Override // def.yt
    @Nullable
    public T GH() {
        return this.defaultValue;
    }

    @Override // def.yt
    @Nullable
    public T get() {
        if (!this.aRK.contains(this.key)) {
            return this.defaultValue;
        }
        return this.aRL.b(this.key, this.aRK);
    }

    @Override // def.yt
    public void set(@Nullable T t) {
        SharedPreferences.Editor edit = this.aRK.edit();
        if (t == null) {
            edit.remove(this.key);
        } else {
            this.aRL.a(this.key, t, edit);
        }
        edit.apply();
    }

    @Override // def.yt
    public boolean GI() {
        return this.aRK.contains(this.key);
    }

    @Override // def.yt
    public void delete() {
        set(null);
    }

    @Override // def.yt
    @CheckResult
    @NonNull
    public Observable<T> GJ() {
        return this.aRM;
    }

    @Override // def.yt
    @CheckResult
    @NonNull
    public Consumer<? super T> GK() {
        return new Consumer<T>() { // from class: def.yv.3
            @Override // io.reactivex.functions.Consumer
            public void accept(T t) throws Exception {
                yv.this.set(t);
            }
        };
    }
}
