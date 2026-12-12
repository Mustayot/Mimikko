/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chq
 * 原始类名 : AbstractDao
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.CrossProcessCursor;
import android.database.Cursor;
import android.database.CursorWindow;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteStatement;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import Preconditions.schedulers.Schedulers;

/* compiled from: AbstractDao.java */
/* loaded from: classes3.dex */
public abstract class AbstractDao<T, K> {
    protected final cik ecg;
    protected final cid ech;
    protected final boolean eci;
    protected final org.greenrobot.greendao.identityscope.a<K, T> ecj;
    protected final org.greenrobot.greendao.identityscope.b<T> eck;
    protected final cio ecl;
    protected final chs ecm;
    protected final int ecn;
    private volatile cjd<T, K> eco;
    private volatile cjd<T, K> ecp;

    protected abstract void a(Cursor cursor, T t, int i);

    protected abstract void a(SQLiteStatement sQLiteStatement, T t);

    protected abstract void a(cif cifVar, T t);

    protected abstract boolean aK(T t);

    protected abstract K aL(T t);

    protected abstract boolean aov();

    protected abstract K b(T t, long j);

    protected abstract K c(Cursor cursor, int i);

    protected abstract T d(Cursor cursor, int i);

    protected void ec(T t) {
    }

    public chq(cik cikVar) {
        this(cikVar, null);
    }

    public chq(cik cikVar, chs chsVar) {
        this.ecg = cikVar;
        this.ecm = chsVar;
        this.ech = cikVar.ech;
        this.eci = this.ech.aYi() instanceof SQLiteDatabase;
        this.ecj = (org.greenrobot.greendao.identityscope.a<K, T>) cikVar.aYq();
        if (this.ecj instanceof org.greenrobot.greendao.identityscope.b) {
            this.eck = (org.greenrobot.greendao.identityscope.b) this.ecj;
        } else {
            this.eck = null;
        }
        this.ecl = cikVar.ecl;
        this.ecn = cikVar.edo != null ? cikVar.edo.ecw : -1;
    }

    public chs aXm() {
        return this.ecm;
    }

    cio aXn() {
        return this.ecg.ecl;
    }

    public String aXo() {
        return this.ecg.edj;
    }

    public chy[] aXp() {
        return this.ecg.edk;
    }

    public chy aXq() {
        return this.ecg.edo;
    }

    public String[] aXr() {
        return this.ecg.edl;
    }

    public String[] aXs() {
        return this.ecg.edm;
    }

    public String[] aXt() {
        return this.ecg.edn;
    }

    public T y(K k) {
        T t;
        aXy();
        if (k == null) {
            return null;
        }
        return (this.ecj == null || (t = this.ecj.get(k)) == null) ? j(this.ech.rawQuery(this.ecl.aYA(), new String[]{k.toString()})) : t;
    }

    public T dV(long j) {
        return j(this.ech.rawQuery(this.ecl.aYB(), new String[]{Long.toString(j)}));
    }

    protected T j(Cursor cursor) {
        try {
            return k(cursor);
        } finally {
            cursor.close();
        }
    }

    protected T k(Cursor cursor) {
        if (!cursor.moveToFirst()) {
            return null;
        }
        if (!cursor.isLast()) {
            throw new DaoException("Expected unique result, but count was " + cursor.getCount());
        }
        return a(cursor, 0, true);
    }

    public List<T> aXu() {
        return l(this.ech.rawQuery(this.ecl.aYy(), null));
    }

    public boolean dT(T t) {
        if (this.ecj == null) {
            return false;
        }
        return this.ecj.r(ed(t), t);
    }

    public void aXv() {
        if (this.ecj != null) {
            this.ecj.clear();
        }
    }

    protected List<T> l(Cursor cursor) {
        try {
            return m(cursor);
        } finally {
            cursor.close();
        }
    }

    public void aM(Iterable<T> iterable) {
        b(iterable, aov());
    }

    public void ak(T... tArr) {
        b(Arrays.asList(tArr), aov());
    }

    public void b(Iterable<T> iterable, boolean z) {
        a(this.ecl.aYt(), iterable, z);
    }

    public void c(Iterable<T> iterable, boolean z) {
        a(this.ecl.aYu(), iterable, z);
    }

    public void aN(Iterable<T> iterable) {
        c(iterable, aov());
    }

    public void al(T... tArr) {
        c(Arrays.asList(tArr), aov());
    }

    private void a(cif cifVar, Iterable<T> iterable, boolean z) {
        this.ech.beginTransaction();
        try {
            synchronized (cifVar) {
                if (this.ecj != null) {
                    this.ecj.lock();
                }
                try {
                    if (this.eci) {
                        SQLiteStatement sQLiteStatement = (SQLiteStatement) cifVar.aYm();
                        for (T t : iterable) {
                            a(sQLiteStatement, (SQLiteStatement) t);
                            if (z) {
                                a((chq<T, K>) t, sQLiteStatement.executeInsert(), false);
                            } else {
                                sQLiteStatement.execute();
                            }
                        }
                    } else {
                        for (T t2 : iterable) {
                            a(cifVar, (cif) t2);
                            if (z) {
                                a((chq<T, K>) t2, cifVar.executeInsert(), false);
                            } else {
                                cifVar.execute();
                            }
                        }
                    }
                } finally {
                    if (this.ecj != null) {
                        this.ecj.unlock();
                    }
                }
            }
            this.ech.setTransactionSuccessful();
        } finally {
            this.ech.endTransaction();
        }
    }

    public long dU(T t) {
        return a((chq<T, K>) t, this.ecl.aYt(), true);
    }

    public long dV(T t) {
        return a((chq<T, K>) t, this.ecl.aYu(), false);
    }

    public long dW(T t) {
        return a((chq<T, K>) t, this.ecl.aYu(), true);
    }

    private long a(T t, cif cifVar, boolean z) {
        long a;
        if (this.ech.isDbLockedByCurrentThread()) {
            a = a((chq<T, K>) t, cifVar);
        } else {
            this.ech.beginTransaction();
            try {
                a = a((chq<T, K>) t, cifVar);
                this.ech.setTransactionSuccessful();
            } finally {
                this.ech.endTransaction();
            }
        }
        if (z) {
            a((chq<T, K>) t, a, true);
        }
        return a;
    }

    private long a(T t, cif cifVar) {
        synchronized (cifVar) {
            if (this.eci) {
                SQLiteStatement sQLiteStatement = (SQLiteStatement) cifVar.aYm();
                a(sQLiteStatement, (SQLiteStatement) t);
                return sQLiteStatement.executeInsert();
            }
            a(cifVar, (cif) t);
            return cifVar.executeInsert();
        }
    }

    protected void a(T t, long j, boolean z) {
        if (j != -1) {
            b((chq<T, K>) b((chq<T, K>) t, j), (K) t, z);
        } else {
            chu.pv("Could not insert row (executeInsert returned -1)");
        }
    }

    public void dX(T t) {
        if (aK(t)) {
            eb(t);
        } else {
            dU(t);
        }
    }

    public void am(T... tArr) {
        aO(Arrays.asList(tArr));
    }

    public void aO(Iterable<T> iterable) {
        Iterator<T> it = iterable.iterator();
        int i = 0;
        int i2 = 0;
        while (it.hasNext()) {
            if (aK(it.next())) {
                i++;
            } else {
                i2++;
            }
        }
        if (i <= 0 || i2 <= 0) {
            if (i2 > 0) {
                aM(iterable);
                return;
            } else {
                if (i > 0) {
                    aR(iterable);
                    return;
                }
                return;
            }
        }
        ArrayList arrayList = new ArrayList(i);
        ArrayList arrayList2 = new ArrayList(i2);
        for (T t : iterable) {
            if (aK(t)) {
                arrayList.add(t);
            } else {
                arrayList2.add(t);
            }
        }
        this.ech.beginTransaction();
        try {
            aR(arrayList);
            aM(arrayList2);
            this.ech.setTransactionSuccessful();
        } finally {
            this.ech.endTransaction();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x0054  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x007f  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected List<T> m(Cursor cursor) {
        boolean z;
        int count = cursor.getCount();
        if (count == 0) {
            return new ArrayList();
        }
        ArrayList arrayList = new ArrayList(count);
        CursorWindow cursorWindow = null;
        if ((cursor instanceof CrossProcessCursor) && (cursorWindow = ((CrossProcessCursor) cursor).getWindow()) != null) {
            if (cursorWindow.getNumRows() == count) {
                cursor = new FastCursor(cursorWindow);
                z = true;
                if (cursor.moveToFirst()) {
                    if (this.ecj != null) {
                        this.ecj.lock();
                        this.ecj.sX(count);
                    }
                    if (!z && cursorWindow != null) {
                        try {
                            if (this.ecj != null) {
                                a(cursor, cursorWindow, arrayList);
                                if (this.ecj != null) {
                                    this.ecj.unlock();
                                }
                            }
                        } finally {
                            if (this.ecj != null) {
                                this.ecj.unlock();
                            }
                        }
                    }
                    do {
                        arrayList.add(a(cursor, 0, false));
                    } while (cursor.moveToNext());
                    if (this.ecj != null) {
                    }
                }
                return arrayList;
            }
            chu.d("Window vs. result size: " + cursorWindow.getNumRows() + atp.bKk + count);
        }
        z = false;
        if (cursor.moveToFirst()) {
        }
        return arrayList;
    }

    private void a(Cursor cursor, CursorWindow cursorWindow, List<T> list) {
        int startPosition = cursorWindow.getStartPosition() + cursorWindow.getNumRows();
        int i = 0;
        while (true) {
            list.add(a(cursor, 0, false));
            int i2 = i + 1;
            if (i2 >= startPosition) {
                CursorWindow n = n(cursor);
                if (n == null) {
                    return;
                } else {
                    startPosition = n.getStartPosition() + n.getNumRows();
                }
            } else if (!cursor.moveToNext()) {
                return;
            }
            i = i2 + 1;
        }
    }

    private CursorWindow n(Cursor cursor) {
        this.ecj.unlock();
        try {
            return cursor.moveToNext() ? ((CrossProcessCursor) cursor).getWindow() : null;
        } finally {
            this.ecj.lock();
        }
    }

    protected final T a(Cursor cursor, int i, boolean z) {
        if (this.eck != null) {
            if (i != 0 && cursor.isNull(this.ecn + i)) {
                return null;
            }
            long j = cursor.getLong(this.ecn + i);
            T dW = z ? this.eck.dW(j) : this.eck.dX(j);
            if (dW != null) {
                return dW;
            }
            T d = d(cursor, i);
            ec(d);
            if (z) {
                this.eck.a(j, (long) d);
            } else {
                this.eck.b(j, (long) d);
            }
            return d;
        }
        if (this.ecj != null) {
            K c = c(cursor, i);
            if (i != 0 && c == null) {
                return null;
            }
            T es = z ? this.ecj.get(c) : this.ecj.es(c);
            if (es != null) {
                return es;
            }
            T d2 = d(cursor, i);
            b((chq<T, K>) c, (K) d2, z);
            return d2;
        }
        if (i != 0 && c(cursor, i) == null) {
            return null;
        }
        T d3 = d(cursor, i);
        ec(d3);
        return d3;
    }

    protected final <O> O a(chq<O, ?> chqVar, Cursor cursor, int i) {
        return chqVar.a(cursor, i, true);
    }

    public List<T> e(String str, String... strArr) {
        return l(this.ech.rawQuery(this.ecl.aYy() + str, strArr));
    }

    public ciy<T> o(String str, Object... objArr) {
        return a(str, Arrays.asList(objArr));
    }

    public ciy<T> a(String str, Collection<Object> collection) {
        return ciy.d(this, this.ecl.aYy() + str, collection.toArray());
    }

    public void aXw() {
        this.ech.execSQL("DELETE FROM '" + this.ecg.edj + "'");
        if (this.ecj != null) {
            this.ecj.clear();
        }
    }

    public void dY(T t) {
        aXy();
        dZ(ed(t));
    }

    public void dZ(K k) {
        aXy();
        cif aYv = this.ecl.aYv();
        if (this.ech.isDbLockedByCurrentThread()) {
            synchronized (aYv) {
                b((chq<T, K>) k, aYv);
            }
        } else {
            this.ech.beginTransaction();
            try {
                synchronized (aYv) {
                    b((chq<T, K>) k, aYv);
                }
                this.ech.setTransactionSuccessful();
            } finally {
                this.ech.endTransaction();
            }
        }
        if (this.ecj != null) {
            this.ecj.remove(k);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void b(K k, cif cifVar) {
        if (k instanceof Long) {
            cifVar.bindLong(1, ((Long) k).longValue());
        } else {
            if (k == 0) {
                throw new DaoException("Cannot delete entity, key is null");
            }
            cifVar.bindString(1, k.toString());
        }
        cifVar.execute();
    }

    private void h(Iterable<T> iterable, Iterable<K> iterable2) {
        ArrayList arrayList;
        aXy();
        cif aYv = this.ecl.aYv();
        this.ech.beginTransaction();
        try {
            synchronized (aYv) {
                if (this.ecj != null) {
                    this.ecj.lock();
                    arrayList = new ArrayList();
                } else {
                    arrayList = null;
                }
                if (iterable != null) {
                    try {
                        Iterator<T> it = iterable.iterator();
                        while (it.hasNext()) {
                            K ed = ed(it.next());
                            b((chq<T, K>) ed, aYv);
                            if (arrayList != null) {
                                arrayList.add(ed);
                            }
                        }
                    } catch (Throwable th) {
                        if (this.ecj != null) {
                            this.ecj.unlock();
                        }
                        throw th;
                    }
                }
                if (iterable2 != null) {
                    for (K k : iterable2) {
                        b((chq<T, K>) k, aYv);
                        if (arrayList != null) {
                            arrayList.add(k);
                        }
                    }
                }
                if (this.ecj != null) {
                    this.ecj.unlock();
                }
            }
            this.ech.setTransactionSuccessful();
            if (arrayList != null && this.ecj != null) {
                this.ecj.aS(arrayList);
            }
        } finally {
            this.ech.endTransaction();
        }
    }

    public void aP(Iterable<T> iterable) {
        h(iterable, null);
    }

    public void an(T... tArr) {
        h(Arrays.asList(tArr), null);
    }

    public void aQ(Iterable<K> iterable) {
        h(null, iterable);
    }

    public void ao(K... kArr) {
        h(null, Arrays.asList(kArr));
    }

    public void ea(T t) {
        aXy();
        K ed = ed(t);
        Cursor rawQuery = this.ech.rawQuery(this.ecl.aYA(), new String[]{ed.toString()});
        try {
            if (!rawQuery.moveToFirst()) {
                throw new DaoException("Entity does not exist in the database anymore: " + t.getClass() + " with key " + ed);
            }
            if (!rawQuery.isLast()) {
                throw new DaoException("Expected unique result, but count was " + rawQuery.getCount());
            }
            a(rawQuery, (Cursor) t, 0);
            b((chq<T, K>) ed, (K) t, true);
        } finally {
            rawQuery.close();
        }
    }

    public void eb(T t) {
        aXy();
        cif aYw = this.ecl.aYw();
        if (this.ech.isDbLockedByCurrentThread()) {
            synchronized (aYw) {
                if (this.eci) {
                    a((chq<T, K>) t, (SQLiteStatement) aYw.aYm(), true);
                } else {
                    b((chq<T, K>) t, aYw, true);
                }
            }
            return;
        }
        this.ech.beginTransaction();
        try {
            synchronized (aYw) {
                b((chq<T, K>) t, aYw, true);
            }
            this.ech.setTransactionSuccessful();
        } finally {
            this.ech.endTransaction();
        }
    }

    public ciz<T> aXx() {
        return ciz.b(this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void b(T t, cif cifVar, boolean z) {
        a(cifVar, (cif) t);
        int length = this.ecg.edl.length + 1;
        Object aL = aL(t);
        if (aL instanceof Long) {
            cifVar.bindLong(length, ((Long) aL).longValue());
        } else {
            if (aL == null) {
                throw new DaoException("Cannot update entity without key - was it inserted before?");
            }
            cifVar.bindString(length, aL.toString());
        }
        cifVar.execute();
        b((chq<T, K>) aL, t, z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void a(T t, SQLiteStatement sQLiteStatement, boolean z) {
        a(sQLiteStatement, (SQLiteStatement) t);
        int length = this.ecg.edl.length + 1;
        Object aL = aL(t);
        if (aL instanceof Long) {
            sQLiteStatement.bindLong(length, ((Long) aL).longValue());
        } else {
            if (aL == null) {
                throw new DaoException("Cannot update entity without key - was it inserted before?");
            }
            sQLiteStatement.bindString(length, aL.toString());
        }
        sQLiteStatement.execute();
        b((chq<T, K>) aL, t, z);
    }

    protected final void b(K k, T t, boolean z) {
        ec(t);
        if (this.ecj == null || k == null) {
            return;
        }
        if (z) {
            this.ecj.put(k, t);
        } else {
            this.ecj.q(k, t);
        }
    }

    public void aR(Iterable<T> iterable) {
        cif aYw = this.ecl.aYw();
        this.ech.beginTransaction();
        try {
            synchronized (aYw) {
                if (this.ecj != null) {
                    this.ecj.lock();
                }
                try {
                    if (this.eci) {
                        SQLiteStatement sQLiteStatement = (SQLiteStatement) aYw.aYm();
                        Iterator<T> it = iterable.iterator();
                        while (it.hasNext()) {
                            a((chq<T, K>) it.next(), sQLiteStatement, false);
                        }
                    } else {
                        Iterator<T> it2 = iterable.iterator();
                        while (it2.hasNext()) {
                            b((chq<T, K>) it2.next(), aYw, false);
                        }
                    }
                } finally {
                    if (this.ecj != null) {
                        this.ecj.unlock();
                    }
                }
            }
            this.ech.setTransactionSuccessful();
            try {
                this.ech.endTransaction();
                e = null;
            } catch (RuntimeException e) {
                throw e;
            }
        } catch (RuntimeException e2) {
            e = e2;
            try {
                this.ech.endTransaction();
            } catch (RuntimeException e3) {
                chu.w("Could not end transaction (rethrowing initial exception)", e3);
                throw e;
            }
        } catch (Throwable th) {
            try {
                this.ech.endTransaction();
                throw th;
            } catch (RuntimeException e4) {
                throw e4;
            }
        }
        if (e != null) {
            throw e;
        }
    }

    public void ap(T... tArr) {
        aR(Arrays.asList(tArr));
    }

    protected void aXy() {
        if (this.ecg.edm.length == 1) {
            return;
        }
        throw new DaoException(this + " (" + this.ecg.edj + ") does not have a single-column primary key");
    }

    public long count() {
        return this.ecl.aYx().simpleQueryForLong();
    }

    protected K ed(T t) {
        K aL = aL(t);
        if (aL != null) {
            return aL;
        }
        if (t == null) {
            throw new NullPointerException("Entity may not be null");
        }
        throw new DaoException("Entity has no key");
    }

    @cia
    public cjd<T, K> aXz() {
        if (this.ecp == null) {
            this.ecp = new RxDao<>(this);
        }
        return this.ecp;
    }

    @cia
    public cjd<T, K> aXA() {
        if (this.eco == null) {
            this.eco = new RxDao<>(this, Schedulers.io());
        }
        return this.eco;
    }

    public cid aXB() {
        return this.ech;
    }
}
