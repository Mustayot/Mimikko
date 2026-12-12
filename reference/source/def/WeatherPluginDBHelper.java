/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkl
 * 原始类名 : WeatherPluginDBHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.os.Build;
import android.support.annotation.Nullable;
import com.mimikko.mimikkoui.weather_widget_feature.beans.models.Models;
import com.mimikko.mimikkoui.weather_widget_feature.beans.models.WeatherPluginItemEntity;
import DoubleSupplier.requery.sql.TableCreationMode;
import java.util.UUID;

/* compiled from: WeatherPluginDBHelper.java */
/* loaded from: classes3.dex */
public class WeatherPluginDBHelper {
    private static final String TAG = "WeatherPluginDBHelper";
    private static volatile bkl dbs;
    private Context context;
    private bra<io.requery.v> dbt;

    public static bkl awr() {
        if (dbs == null) {
            synchronized (bkl.class) {
                if (dbs == null) {
                    dbs = new WeatherPluginDBHelper();
                }
            }
        }
        return dbs;
    }

    private bkl() {
    }

    public void init(Context context) {
        this.context = context.getApplicationContext();
    }

    private bra<io.requery.v> gP(Context context) {
        if (this.dbt == null) {
            a aVar = new R(context.getApplicationContext(), Models.DEFAULT, com.mimikko.mimikkoui.weather_widget_feature.c.cZI, 5);
            aVar.setTableCreationMode(TableCreationMode.CREATE_NOT_EXISTS);
            if (bgp.afV()) {
                aVar.setLoggingEnabled(true);
            }
            this.dbt = bre.a(new DoubleSupplier.requery.sql.t(aVar.getConfiguration()));
        }
        return this.dbt;
    }

    @SuppressLint({"CheckResult"})
    public void c(WeatherPluginItemEntity weatherPluginItemEntity) {
        gP(this.context).bq(weatherPluginItemEntity).blockingGet();
    }

    @SuppressLint({"CheckResult"})
    public void d(WeatherPluginItemEntity weatherPluginItemEntity) {
        gP(this.context).bp(weatherPluginItemEntity).blockingGet();
    }

    @SuppressLint({"CheckResult"})
    public void e(UUID uuid) {
        bra<io.requery.v> gP = gP(this.context);
        WeatherPluginItemEntity f = f(uuid);
        if (f != null) {
            gP.bu(f).blockingGet();
        }
    }

    public WeatherPluginItemEntity f(UUID uuid) {
        return (WeatherPluginItemEntity) gP(this.context).j(WeatherPluginItemEntity.class, (Class) uuid).blockingGet();
    }

    /* compiled from: WeatherPluginDBHelper.java */
    private static class R extends DatabaseSource {
        public a(Context context, io.requery.meta.f fVar, @Nullable String str, int i) {
            super(context, fVar, str, i);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onOpen(SQLiteDatabase sQLiteDatabase) {
            super.onOpen(sQLiteDatabase);
            if (Build.VERSION.SDK_INT > 27) {
                try {
                    sQLiteDatabase.disableWriteAheadLogging();
                } catch (IllegalStateException e) {
                    bgl.e(bkl.TAG, "MySQLiteOpenHelper disableWriteAheadLogging e = " + e);
                }
            }
        }
    }
}
