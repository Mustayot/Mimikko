/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bov
 * 原始类名 : QueryRecyclerAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bov.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.os.Handler;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.RecyclerView.ViewHolder;
import java.io.Closeable;
import java.sql.SQLException;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

/* compiled from: QueryRecyclerAdapter.java */
/* loaded from: classes3.dex */
public abstract class QueryRecyclerAdapter<E, VH extends RecyclerView.ViewHolder> extends RecyclerView.Adapter<VH> implements Closeable {
    private final bts<E, io.requery.proxy.i<E>> dCX;
    private io.requery.sql.az<E> dCY;
    private boolean dCZ;
    private Future<io.requery.query.aj<E>> dDa;
    private ExecutorService executor;
    private final Handler handler;

    public abstract void a(E e, VH vh, int i);

    public abstract io.requery.query.aj<E> aGb();

    protected int bC(E e) {
        return 0;
    }

    protected bov(io.requery.meta.f fVar, Class<E> cls) {
        this(fVar.ap(cls));
    }

    protected bov() {
        this(null);
    }

    protected bov(io.requery.meta.r<E> rVar) {
        setHasStableIds(true);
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
        b(null);
    }

    protected io.requery.sql.az<E> aGe() {
        return this.dCY;
    }

    public void b(ExecutorService executorService) {
        if (this.dCZ && this.executor != null) {
            this.executor.shutdown();
        }
        this.executor = executorService;
    }

    public void a(io.requery.sql.az<E> azVar) {
        if (this.dCY != null) {
            this.dCY.close();
        }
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
        this.dDa = this.executor.submit(new Callable<io.requery.query.aj<E>>() { // from class: def.bov.1
            @Override // java.util.concurrent.Callable
            /* renamed from: aGc, reason: merged with bridge method [inline-methods] */
            public io.requery.query.aj<E> call() {
                io.requery.query.aj<E> aGb = bov.this.aGb();
                final io.requery.sql.az azVar = (io.requery.sql.az) aGb.iterator();
                bov.this.handler.post(new Runnable() { // from class: def.bov.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        bov.this.a(azVar);
                    }
                });
                return aGb;
            }
        });
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onBindViewHolder(VH vh, int i) {
        a(this.dCY.get(i), vh, i);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public long getItemId(int i) {
        E e = this.dCY.get(i);
        if (e == null) {
            throw new IllegalStateException();
        }
        return (this.dCX != null ? this.dCX.apply(e).aHz() : null) == null ? e.hashCode() : r0.hashCode();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        if (this.dCY == null) {
            return 0;
        }
        try {
            return ((Cursor) this.dCY.unwrap(Cursor.class)).getCount();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        return bC(this.dCY.get(i));
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        super.onDetachedFromRecyclerView(recyclerView);
        close();
        b(null);
    }
}
