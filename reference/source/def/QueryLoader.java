/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bou
 * 原始类名 : QueryLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bou.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.v4.content.AsyncTaskLoader;

/* compiled from: QueryLoader.java */
@Deprecated
/* loaded from: classes3.dex */
public abstract class QueryLoader<E> extends AsyncTaskLoader<io.requery.query.aj<E>> {
    private final io.requery.g dDe;
    private io.requery.query.aj<E> dDf;

    public abstract io.requery.query.aj<E> a(io.requery.g gVar);

    public bou(io.requery.g gVar, Context context) {
        super(context);
        this.dDe = gVar;
    }

    @Override // android.support.v4.content.Loader
    protected void onStartLoading() {
        if (this.dDf != null) {
            deliverResult(this.dDf);
        } else {
            forceLoad();
        }
    }

    @Override // android.support.v4.content.Loader
    protected void onReset() {
        super.onReset();
        onStopLoading();
        if (this.dDf != null) {
            this.dDf.close();
            this.dDf = null;
        }
    }

    @Override // android.support.v4.content.AsyncTaskLoader
    /* renamed from: aGd, reason: merged with bridge method [inline-methods] */
    public io.requery.query.aj<E> loadInBackground() {
        return a(this.dDe);
    }

    @Override // android.support.v4.content.Loader
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void deliverResult(io.requery.query.aj<E> ajVar) {
        if (isReset()) {
            if (this.dDf != null) {
                this.dDf.close();
                return;
            }
            return;
        }
        io.requery.query.aj<E> ajVar2 = this.dDf;
        this.dDf = ajVar;
        if (isStarted()) {
            super.deliverResult(this.dDf);
        }
        if (ajVar2 == null || ajVar2 == ajVar) {
            return;
        }
        ajVar2.close();
    }
}
