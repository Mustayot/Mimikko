/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjk
 * 原始类名 : AbstractDaoTestSinglePk
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cjk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.SQLException;
import def.AbstractDao;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* compiled from: AbstractDaoTestSinglePk.java */
/* loaded from: classes3.dex */
public abstract class AbstractDaoTestSinglePk<D extends AbstractDao<T, K>, T, K> extends AbstractDaoTest<D, T, K> {
    protected Set<K> eeA;
    private chy eey;

    protected abstract K aZC();

    protected abstract T eB(K k);

    public cjk(Class<D> cls) {
        super(cls);
        this.eeA = new HashSet();
    }

    @Override // def.cji, def.cjm
    protected void setUp() throws Exception {
        super.setUp();
        for (chy chyVar : this.eex.aXp()) {
            if (chyVar.ecx) {
                if (this.eey != null) {
                    throw new RuntimeException("Test does not work with multiple PK columns");
                }
                this.eey = chyVar;
            }
        }
        if (this.eey == null) {
            throw new RuntimeException("Test does not work without a PK column");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void aZD() {
        K aZX = aZX();
        T eB = eB(aZX);
        this.ecv.dU(eB);
        assertEquals(aZX, this.eex.aL(eB));
        Object y = this.ecv.y(aZX);
        assertNotNull(y);
        assertEquals(this.eex.aL(eB), this.eex.aL(y));
    }

    public void aZE() {
        this.ecv.aXw();
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 20; i++) {
            arrayList.add(aZY());
        }
        this.ecv.aM(arrayList);
        assertEquals(arrayList.size(), this.ecv.count());
    }

    public void aZF() {
        this.ecv.aXw();
        assertEquals(0L, this.ecv.count());
        this.ecv.dU(aZY());
        assertEquals(1L, this.ecv.count());
        this.ecv.dU(aZY());
        assertEquals(2L, this.ecv.count());
    }

    public void aZG() {
        T eB = eB(aZX());
        this.ecv.dU(eB);
        try {
            this.ecv.dU(eB);
            fail("Inserting twice should not work");
        } catch (SQLException unused) {
        }
    }

    public void aZH() {
        T aZY = aZY();
        long dU = this.ecv.dU(aZY);
        long dW = this.ecv.dW(aZY);
        if (this.ecv.aXq().dEX == Long.class) {
            assertEquals(dU, dW);
        }
    }

    public void aZI() {
        this.ecv.aXw();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (int i = 0; i < 20; i++) {
            T aZY = aZY();
            if (i % 2 == 0) {
                arrayList.add(aZY);
            }
            arrayList2.add(aZY);
        }
        this.ecv.aN(arrayList);
        this.ecv.aN(arrayList2);
        assertEquals(arrayList2.size(), this.ecv.count());
    }

    public void aZJ() {
        K aZX = aZX();
        this.ecv.dZ(aZX);
        this.ecv.dU(eB(aZX));
        assertNotNull(this.ecv.y(aZX));
        this.ecv.dZ(aZX);
        assertNull(this.ecv.y(aZX));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void aZK() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            arrayList.add(aZY());
        }
        this.ecv.aM(arrayList);
        this.ecv.aXw();
        assertEquals(0L, this.ecv.count());
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            Object aL = this.eex.aL(it.next());
            assertNotNull(aL);
            assertNull(this.ecv.y(aL));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void aZL() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            arrayList.add(aZY());
        }
        this.ecv.aM(arrayList);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(arrayList.get(0));
        arrayList2.add(arrayList.get(3));
        arrayList2.add(arrayList.get(4));
        arrayList2.add(arrayList.get(8));
        this.ecv.aP(arrayList2);
        assertEquals(arrayList.size() - arrayList2.size(), this.ecv.count());
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            Object aL = this.eex.aL(it.next());
            assertNotNull(aL);
            assertNull(this.ecv.y(aL));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void aZM() {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            arrayList.add(aZY());
        }
        this.ecv.aM(arrayList);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(this.eex.aL(arrayList.get(0)));
        arrayList2.add(this.eex.aL(arrayList.get(3)));
        arrayList2.add(this.eex.aL(arrayList.get(4)));
        arrayList2.add(this.eex.aL(arrayList.get(8)));
        this.ecv.aQ(arrayList2);
        assertEquals(arrayList.size() - arrayList2.size(), this.ecv.count());
        for (Object obj : arrayList2) {
            assertNotNull(obj);
            assertNull(this.ecv.y(obj));
        }
    }

    public void aZN() {
        assertTrue(this.ecv.dU(aZY()) != this.ecv.dU(aZY()));
    }

    public void aZO() {
        this.ecv.aXw();
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < 15; i++) {
            arrayList.add(eB(aZX()));
        }
        this.ecv.aM(arrayList);
        assertEquals(arrayList.size(), this.ecv.aXu().size());
    }

    public void aZP() {
        this.ecv.dU(aZY());
        K aZX = aZX();
        this.ecv.dU(eB(aZX));
        this.ecv.dU(aZY());
        List<T> e = this.ecv.e("WHERE " + this.ecv.aXs()[0] + "=?", aZX.toString());
        assertEquals(1, e.size());
        assertEquals(aZX, this.eex.aL(e.get(0)));
    }

    public void aZQ() {
        this.ecv.aXw();
        T aZY = aZY();
        this.ecv.dU(aZY);
        this.ecv.eb(aZY);
        assertEquals(1L, this.ecv.count());
    }

    public void aZR() {
        K aZX = aZX();
        this.ecv.dU(eB(aZX));
        Cursor a = a(5, "42", aZX);
        try {
            assertEquals(aZX, this.eex.aL(this.eex.d(a, 5)));
        } finally {
            a.close();
        }
    }

    public void aZS() {
        te(10);
    }

    public void aZT() {
        te(0);
    }

    public void aZU() {
        if (aZW()) {
            this.ecv.aXw();
            T eB = eB(null);
            if (eB != null) {
                this.ecv.dX(eB);
                this.ecv.dX(eB);
                assertEquals(1L, this.ecv.count());
            }
        }
    }

    public void aZV() {
        if (aZW()) {
            this.ecv.aXw();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            for (int i = 0; i < 20; i++) {
                T eB = eB(null);
                if (i % 2 == 0) {
                    arrayList.add(eB);
                }
                arrayList2.add(eB);
            }
            this.ecv.aO(arrayList);
            this.ecv.aO(arrayList2);
            assertEquals(arrayList2.size(), this.ecv.count());
        }
    }

    protected void te(int i) {
        K aZX = aZX();
        this.ecv.dU(eB(aZX));
        Cursor a = a(i, "42", aZX);
        try {
            assertEquals(aZX, this.eex.c(a, i));
        } finally {
            a.close();
        }
    }

    protected Cursor a(int i, String str, K k) {
        StringBuilder sb = new StringBuilder("SELECT ");
        for (int i2 = 0; i2 < i; i2++) {
            sb.append(str);
            sb.append(",");
        }
        cin.a(sb, "T", this.ecv.aXr()).append(" FROM ");
        sb.append(kotlin.text.aa.dRP);
        sb.append(this.ecv.aXo());
        sb.append(kotlin.text.aa.dRP);
        sb.append(" T");
        if (k != null) {
            sb.append(" WHERE ");
            assertEquals(1, this.ecv.aXs().length);
            sb.append(this.ecv.aXs()[0]);
            sb.append("=");
            DatabaseUtils.appendValueToSql(sb, k);
        }
        Cursor rawQuery = this.ech.rawQuery(sb.toString(), null);
        assertTrue(rawQuery.moveToFirst());
        for (int i3 = 0; i3 < i; i3++) {
            try {
                assertEquals(str, rawQuery.getString(i3));
            } catch (RuntimeException e) {
                rawQuery.close();
                throw e;
            }
        }
        if (k != null) {
            assertEquals(1, rawQuery.getCount());
        }
        return rawQuery;
    }

    protected boolean aZW() {
        if (eB(null) != null) {
            return true;
        }
        chu.d("Test is not available for entities with non-null keys");
        return false;
    }

    protected K aZX() {
        for (int i = 0; i < 100000; i++) {
            K aZC = aZC();
            if (this.eeA.add(aZC)) {
                return aZC;
            }
        }
        throw new IllegalStateException("Could not find a new PK");
    }

    protected T aZY() {
        return eB(aZX());
    }
}
