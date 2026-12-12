package org.greenrobot.greendao.async;

import def.chs;
import def.ciy;
import java.util.concurrent.Callable;
import org.greenrobot.greendao.async.AsyncOperation;

/* compiled from: AsyncSession.java */
/* loaded from: classes2.dex */
public class d {
    private final chs ecW;
    private final b ecX = new b();
    private int ecY;

    public d(chs chsVar) {
        this.ecW = chsVar;
    }

    public int aYc() {
        return this.ecX.aYc();
    }

    public void sU(int i) {
        this.ecX.sU(i);
    }

    public int aYd() {
        return this.ecX.aYd();
    }

    public void sV(int i) {
        this.ecX.sV(i);
    }

    public c aYe() {
        return this.ecX.aYe();
    }

    public void a(c cVar) {
        this.ecX.a(cVar);
    }

    public c aYf() {
        return this.ecX.aYf();
    }

    public void b(c cVar) {
        this.ecX.b(cVar);
    }

    public boolean isCompleted() {
        return this.ecX.isCompleted();
    }

    public void aYg() {
        this.ecX.aYg();
    }

    public boolean sT(int i) {
        return this.ecX.sT(i);
    }

    public AsyncOperation ek(Object obj) {
        return f(obj, 0);
    }

    public AsyncOperation f(Object obj, int i) {
        return b(AsyncOperation.OperationType.Insert, obj, i);
    }

    public <E> AsyncOperation a(Class<E> cls, E... eArr) {
        return a(cls, 0, eArr);
    }

    public <E> AsyncOperation a(Class<E> cls, int i, E... eArr) {
        return a(AsyncOperation.OperationType.InsertInTxArray, cls, eArr, i);
    }

    public <E> AsyncOperation a(Class<E> cls, Iterable<E> iterable) {
        return a(cls, iterable, 0);
    }

    public <E> AsyncOperation a(Class<E> cls, Iterable<E> iterable, int i) {
        return a(AsyncOperation.OperationType.InsertInTxIterable, cls, iterable, i);
    }

    public AsyncOperation el(Object obj) {
        return g(obj, 0);
    }

    public AsyncOperation g(Object obj, int i) {
        return b(AsyncOperation.OperationType.InsertOrReplace, obj, i);
    }

    public <E> AsyncOperation b(Class<E> cls, E... eArr) {
        return b(cls, 0, eArr);
    }

    public <E> AsyncOperation b(Class<E> cls, int i, E... eArr) {
        return a(AsyncOperation.OperationType.InsertOrReplaceInTxArray, cls, eArr, i);
    }

    public <E> AsyncOperation b(Class<E> cls, Iterable<E> iterable) {
        return b(cls, iterable, 0);
    }

    public <E> AsyncOperation b(Class<E> cls, Iterable<E> iterable, int i) {
        return a(AsyncOperation.OperationType.InsertOrReplaceInTxIterable, cls, iterable, i);
    }

    public AsyncOperation em(Object obj) {
        return h(obj, 0);
    }

    public AsyncOperation h(Object obj, int i) {
        return b(AsyncOperation.OperationType.Update, obj, i);
    }

    public <E> AsyncOperation c(Class<E> cls, E... eArr) {
        return c(cls, 0, eArr);
    }

    public <E> AsyncOperation c(Class<E> cls, int i, E... eArr) {
        return a(AsyncOperation.OperationType.UpdateInTxArray, cls, eArr, i);
    }

    public <E> AsyncOperation c(Class<E> cls, Iterable<E> iterable) {
        return c(cls, iterable, 0);
    }

    public <E> AsyncOperation c(Class<E> cls, Iterable<E> iterable, int i) {
        return a(AsyncOperation.OperationType.UpdateInTxIterable, cls, iterable, i);
    }

    public AsyncOperation en(Object obj) {
        return i(obj, 0);
    }

    public AsyncOperation i(Object obj, int i) {
        return b(AsyncOperation.OperationType.Delete, obj, i);
    }

    public AsyncOperation eo(Object obj) {
        return j(obj, 0);
    }

    public AsyncOperation j(Object obj, int i) {
        return b(AsyncOperation.OperationType.DeleteByKey, obj, i);
    }

    public <E> AsyncOperation d(Class<E> cls, E... eArr) {
        return d(cls, 0, eArr);
    }

    public <E> AsyncOperation d(Class<E> cls, int i, E... eArr) {
        return a(AsyncOperation.OperationType.DeleteInTxArray, cls, eArr, i);
    }

    public <E> AsyncOperation d(Class<E> cls, Iterable<E> iterable) {
        return d(cls, iterable, 0);
    }

    public <E> AsyncOperation d(Class<E> cls, Iterable<E> iterable, int i) {
        return a(AsyncOperation.OperationType.DeleteInTxIterable, cls, iterable, i);
    }

    public <E> AsyncOperation bb(Class<E> cls) {
        return d(cls, 0);
    }

    public <E> AsyncOperation d(Class<E> cls, int i) {
        return a(AsyncOperation.OperationType.DeleteAll, cls, null, i);
    }

    public AsyncOperation L(Runnable runnable) {
        return c(runnable, 0);
    }

    public AsyncOperation c(Runnable runnable, int i) {
        return a(AsyncOperation.OperationType.TransactionRunnable, runnable, i);
    }

    public AsyncOperation d(Callable<?> callable) {
        return a(callable, 0);
    }

    public AsyncOperation a(Callable<?> callable, int i) {
        return a(AsyncOperation.OperationType.TransactionCallable, callable, i);
    }

    public AsyncOperation a(ciy<?> ciyVar) {
        return a(ciyVar, 0);
    }

    public AsyncOperation a(ciy<?> ciyVar, int i) {
        return a(AsyncOperation.OperationType.QueryList, ciyVar, i);
    }

    public AsyncOperation b(ciy<?> ciyVar) {
        return b(ciyVar, 0);
    }

    public AsyncOperation b(ciy<?> ciyVar, int i) {
        return a(AsyncOperation.OperationType.QueryUnique, ciyVar, i);
    }

    public AsyncOperation r(Class<?> cls, Object obj) {
        return a(cls, obj, 0);
    }

    public AsyncOperation a(Class<?> cls, Object obj, int i) {
        return a(AsyncOperation.OperationType.Load, cls, obj, i);
    }

    public AsyncOperation bc(Class<?> cls) {
        return e(cls, 0);
    }

    public AsyncOperation e(Class<?> cls, int i) {
        return a(AsyncOperation.OperationType.LoadAll, cls, null, i);
    }

    public AsyncOperation bd(Class<?> cls) {
        return f(cls, 0);
    }

    public AsyncOperation f(Class<?> cls, int i) {
        return a(AsyncOperation.OperationType.Count, cls, null, i);
    }

    public AsyncOperation ep(Object obj) {
        return k(obj, 0);
    }

    public AsyncOperation k(Object obj, int i) {
        return b(AsyncOperation.OperationType.Refresh, obj, i);
    }

    private AsyncOperation a(AsyncOperation.OperationType operationType, Object obj, int i) {
        AsyncOperation asyncOperation = new AsyncOperation(operationType, null, this.ecW.aXB(), obj, i | this.ecY);
        this.ecX.b(asyncOperation);
        return asyncOperation;
    }

    private AsyncOperation b(AsyncOperation.OperationType operationType, Object obj, int i) {
        return a(operationType, obj.getClass(), obj, i);
    }

    private <E> AsyncOperation a(AsyncOperation.OperationType operationType, Class<E> cls, Object obj, int i) {
        AsyncOperation asyncOperation = new AsyncOperation(operationType, this.ecW.ba(cls), null, obj, i | this.ecY);
        this.ecX.b(asyncOperation);
        return asyncOperation;
    }

    public int aYh() {
        return this.ecY;
    }

    public void sW(int i) {
        this.ecY = i;
    }
}
