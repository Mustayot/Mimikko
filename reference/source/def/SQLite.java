/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsr
 * 原始类名 : SQLite
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Function;
import DoubleSupplier.requery.ReferentialAction;
import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Map;

/* compiled from: SQLite.java */
/* loaded from: classes3.dex */
public class SQLite extends Generic {
    private final io.requery.sql.b dKU = new DoubleSupplier.requery.sql.b("autoincrement");

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKB() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKD() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKy() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
        super.b(akVar);
        akVar.a(Long.TYPE, new ArchTaskExecutor(Long.TYPE));
        akVar.a(Long.class, new ArchTaskExecutor(Long.class));
        akVar.a(new Function.b("date('now')", true), bqs.class);
    }

    @Override // def.bsi, io.requery.sql.aq
    public io.requery.sql.aa aKE() {
        return this.dKU;
    }

    @Override // def.bsi, io.requery.sql.aq
    /* renamed from: aLc, reason: merged with bridge method [inline-methods] */
    public brx aKF() {
        return new LimitGenerator();
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<Map<io.requery.query.l<?>, Object>> aKG() {
        return new R();
    }

    /* compiled from: SQLite.java */
    private static class ArchTaskExecutor extends DoubleSupplier.requery.sql.d<Long> implements PrimitiveLongType {
        b(Class<Long> cls) {
            super(cls, 4);
        }

        @Override // io.requery.sql.d
        /* renamed from: m, reason: merged with bridge method [inline-methods] */
        public Long b(ResultSet resultSet, int i) throws SQLException {
            return Long.valueOf(resultSet.getLong(i));
        }

        @Override // io.requery.sql.d, io.requery.sql.c, io.requery.sql.z
        /* renamed from: aJE */
        public Keyword aJC() {
            return Keyword.INTEGER;
        }

        @Override // def.bti
        public long g(ResultSet resultSet, int i) throws SQLException {
            return resultSet.getLong(i);
        }

        @Override // def.bti
        public void a(PreparedStatement preparedStatement, int i, long j) throws SQLException {
            preparedStatement.setLong(i, j);
        }
    }

    /* compiled from: SQLite.java */
    protected static class R implements Generator<Map<io.requery.query.l<?>, Object>> {
        protected a() {
        }

        @Override // def.bru
        public void a(final bsa bsaVar, final Map<io.requery.query.l<?>, Object> map) {
            io.requery.sql.av aKX = bsaVar.aKX();
            io.requery.meta.r aGw = ((io.requery.meta.a) map.keySet().iterator().next()).aGw();
            aKX.a(Keyword.INSERT, Keyword.OR, Keyword.REPLACE, Keyword.INTO).I(map.keySet()).aKK().a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsr.a.1
                @Override // io.requery.sql.av.a
                public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    if (lVar instanceof DoubleSupplier.requery.meta.a) {
                        io.requery.meta.a aVar = (io.requery.meta.a) lVar;
                        if (aVar.aGP() && aVar.aGz() == ReferentialAction.CASCADE) {
                            throw new IllegalStateException("replace would cause cascade");
                        }
                        avVar.r(aVar);
                    }
                }
            }).aKL().aKM();
            aKX.a(Keyword.SELECT).a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsr.a.3
                @Override // io.requery.sql.av.a
                public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    avVar.a("next", (io.requery.meta.a) lVar);
                }
            }).a(Keyword.FROM).aKK().a(Keyword.SELECT).a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsr.a.2
                @Override // io.requery.sql.av.a
                public /* bridge */ /* synthetic */ void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    a2(avVar, (io.requery.query.l) lVar);
                }

                /* renamed from: a, reason: avoid collision after fix types in other method */
                public void a2(io.requery.sql.av avVar, io.requery.query.l lVar) {
                    avVar.cM("? ").a(Keyword.AS).cM(lVar.getName());
                    bsaVar.aKY().c(lVar, map.get(lVar));
                }
            }).aKL().aKM().a(Keyword.AS).cM("next").aKM().a(Keyword.LEFT, Keyword.JOIN).aKK().a(Keyword.SELECT).J(map.keySet()).a(Keyword.FROM).cL(aGw.getName()).aKL().aKM().a(Keyword.AS).cM("prev").aKM().a(Keyword.ON).a("prev", aGw.aHf()).cM(" = ").a("next", aGw.aHf());
        }
    }
}
