/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkv
 * 原始类名 : HistoryDataSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.content.Context;
import com.mimikko.servant.models.ServantHistoryRecordEntity;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.schedulers.Schedulers;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

/* compiled from: HistoryDataSource.java */
/* loaded from: classes3.dex */
public class HistoryDataSource {
    private static final String TAG = "HistoryDataSource";
    private static volatile bkv dfM;
    private int dfN;
    private bra<io.requery.v> dfO;
    private Context mContext;

    private bkv(Context context) {
        this.mContext = context.getApplicationContext();
        this.dfN = com.mimikko.common.utils.h.d(this.mContext, "key_clear_history_day", 0);
    }

    public static bkv gW(Context context) {
        if (dfM == null) {
            synchronized (bkv.class) {
                if (dfM == null) {
                    dfM = new HistoryDataSource(context);
                }
            }
        }
        return dfM;
    }

    public bra<io.requery.v> axp() {
        if (this.dfO == null) {
            this.dfO = com.mimikko.servant.utils.g.axp();
        }
        return this.dfO;
    }

    @SuppressLint({"CheckResult"})
    public void a(final ServantHistoryRecordEntity servantHistoryRecordEntity) {
        bgl.d(TAG, "saveRecord: ");
        axp().bo(servantHistoryRecordEntity).toObservable().subscribeOn(Schedulers.io()).subscribe(new Consumer() { // from class: def.-$$Lambda$bkv$6KjqgaKtPBXNC2RKTk0P48OxPaA
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bkv.a(ServantHistoryRecordEntity.this, (ServantHistoryRecordEntity) obj);
            }
        }, $$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY.INSTANCE);
        axq();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(ServantHistoryRecordEntity servantHistoryRecordEntity, ServantHistoryRecordEntity servantHistoryRecordEntity2) throws Exception {
        bgl.d(TAG, "saveRecord entity=" + servantHistoryRecordEntity);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<ServantHistoryRecordEntity> b(String str, Date date) {
        bgl.d(TAG, "getTodayHistoryRecords: ");
        return ((brc) axp().a(ServantHistoryRecordEntity.class, new DoubleSupplier.requery.meta.n[0]).g(ServantHistoryRecordEntity.SERVANT_ID.bS(str)).B(ServantHistoryRecordEntity.TIME_STAMP.aHT()).qG(20).get()).ve();
    }

    private void axq() {
        bhp.execute(new Runnable() { // from class: def.-$$Lambda$bkv$KZiFnt8Qn8JG7osiyNhxI8cEgyw
            @Override // java.lang.Runnable
            public final void run() {
                bkv.this.axr();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void axr() {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(System.currentTimeMillis());
        int i = calendar.get(6);
        if (this.dfN == i) {
            return;
        }
        bgl.d(TAG, "mayClearYesterdayRecord mClearDay=" + this.dfN);
        this.dfN = i;
        com.mimikko.common.utils.h.e(this.mContext, "key_clear_history_day", i);
        calendar.set(10, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        try {
            bgl.d(TAG, "mayClearYesterdayRecord count=" + axp().aFV().a(ServantHistoryRecordEntity.class).g((io.requery.query.f) ServantHistoryRecordEntity.TIME_STAMP.bU(Long.valueOf(calendar.getTime().getTime()))).get().call().intValue());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
