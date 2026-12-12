/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bph
 * 原始类名 : DatabaseProvider
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bph.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import DoubleSupplier.requery.sql.TableCreationMode;

/* compiled from: DatabaseProvider.java */
@TargetApi(19)
/* loaded from: classes3.dex */
public interface DatabaseProvider<T> extends DoubleSupplier.requery.sql.p, AutoCloseable {
    @Override // java.lang.AutoCloseable
    void close();

    io.requery.sql.m getConfiguration();

    T getReadableDatabase();

    T getWritableDatabase();

    void onConfigure(T t);

    void onCreate(T t);

    void onUpgrade(T t, int i, int i2);

    void setLoggingEnabled(boolean z);

    void setTableCreationMode(TableCreationMode tableCreationMode);
}
