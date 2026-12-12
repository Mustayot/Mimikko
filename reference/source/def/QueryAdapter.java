/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bot
 * 原始类名 : QueryAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bot.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.os.Handler;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import java.io.Closeable;
import java.sql.SQLException;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

/* compiled from: QueryAdapter.java */
/* loaded from: classes3.dex */
public abstract class QueryAdapter<E> extends BaseAdapter implements Closeable {
    private final bts<E, io.requery.proxy.i<E>> dCX;
    private io.requery.sql.az<E> dCY;
    private boolean dCZ;
    private Future<io.requery.query.aj<E>> dDa;
    private ExecutorService executor;
    private final Handler handler;

    public abstract View a(E e, View view, ViewGroup viewGroup);

    public abstract io.requery.query.aj<E> aGb();

    protected bot(io.requery.meta.f fVar, Class<E> cls) {
        this(fVar.ap(cls));
    }

    protected bot() {
        this(null);
    }

    protected bot(io.requery.meta.r<E> rVar) {
        this.dCX = rVar == null ? null : rVar.aHj();
        this.handler = new Handler();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.dDa != null) {
            this.dDa.cancel(true);
        }
        if (this.dCY != null) {
            this.dCY.close();
            this.dCY = null;
        }
    }

    public void b(ExecutorService executorService) {
        if (this.dCZ && this.executor != null) {
            this.executor.shutdown();
        }
        this.executor = executorService;
    }

    public void a(io.requery.sql.az<E> azVar) {
        close();
        this.dCY = azVar;
        notifyDataSetChanged();
    }

    public void aGa() {
        if (this.executor == null) {
            this.executor = Executors.newSingleThreadExecutor();
            this.dCZ = true;
        }
        if (this.dDa != null && !this.dDa.isDone()) {
            this.dDa.cancel(true);
        }
        this.dDa = this.executor.submit(new Callable<io.requery.query.aj<E>>() { // from class: def.bot.1
            @Override // java.util.concurrent.Callable
            /* renamed from: aGc, reason: merged with bridge method [inline-methods] */
            public io.requery.query.aj<E> call() {
                final io.requery.query.aj<E> aGb = bot.this.aGb();
                bot.this.handler.post(new Runnable() { // from class: def.bot.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        bot.this.a((io.requery.sql.az) aGb.iterator());
                    }
                });
                return aGb;
            }
        });
    }

    @Override // android.widget.Adapter
    public E getItem(int i) {
        if (this.dCY == null) {
            return null;
        }
        return this.dCY.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        return a(getItem(i), view, viewGroup);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (this.dCX != null ? this.dCX.apply(this.dCY.get(i)).aHz() : null) == null ? r3.hashCode() : r0.hashCode();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        if (this.dCY == null) {
            return 0;
        }
        try {
            return ((Cursor) this.dCY.unwrap(Cursor.class)).getCount();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
}
