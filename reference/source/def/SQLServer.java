/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsq
 * 原始类名 : SQLServer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Function;
import DoubleSupplier.requery.sql.Keyword;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Map;
import java.util.Set;

/* compiled from: SQLServer.java */
/* loaded from: classes3.dex */
public class SQLServer extends Generic {
    private final io.requery.sql.aa dKP = new ArchTaskExecutor();

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKz() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
        super.b(akVar);
        akVar.a(16, new R());
        akVar.a(new Function.b("getutcdate"), bqs.class);
    }

    @Override // def.bsi, io.requery.sql.aq
    public io.requery.sql.aa aKE() {
        return this.dKP;
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<io.requery.query.element.h> aKF() {
        return new TaskExecutor();
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<Map<io.requery.query.l<?>, Object>> aKG() {
        return new DefaultTaskExecutor();
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<io.requery.query.element.j> aKH() {
        return new FastSafeIterableMap();
    }

    /* compiled from: SQLServer.java */
    private static class DefaultTaskExecutor extends UpsertMergeGenerator {
        private c() {
        }

        @Override // def.bsf, def.bru
        public void a(bsa bsaVar, Map<io.requery.query.l<?>, Object> map) {
            super.a(bsaVar, map);
            bsaVar.aKX().cM(";");
        }
    }

    /* compiled from: SQLServer.java */
    private class FastSafeIterableMap extends OrderByGenerator {
        private e() {
        }

        private void e(io.requery.query.element.k<?> kVar) {
            Set<io.requery.meta.r<?>> aIW;
            if (kVar.aII() != null) {
                if ((kVar.aIK() != null && !kVar.aIK().isEmpty()) || (aIW = kVar.aIW()) == null || aIW.isEmpty()) {
                    return;
                }
                for (io.requery.meta.a<?, ?> aVar : aIW.iterator().next().getAttributes()) {
                    if (aVar.aGS()) {
                        kVar.B((io.requery.query.l) aVar);
                        return;
                    }
                }
            }
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.brz, def.bru
        public void a(bsa bsaVar, io.requery.query.element.j jVar) {
            if (jVar instanceof DoubleSupplier.requery.query.element.k) {
                e((io.requery.query.element.k) jVar);
            }
            super.a(bsaVar, jVar);
        }
    }

    /* compiled from: SQLServer.java */
    private static class ArchTaskExecutor implements DoubleSupplier.requery.sql.aa {
        @Override // io.requery.sql.aa
        public boolean aJx() {
            return false;
        }

        @Override // io.requery.sql.aa
        public boolean aJy() {
            return false;
        }

        private b() {
        }

        @Override // io.requery.sql.aa
        public void a(io.requery.sql.av avVar, io.requery.meta.a aVar) {
            avVar.a(Keyword.IDENTITY);
            avVar.aKK().cN(1).aKN().cN(1).aKL();
        }
    }

    /* compiled from: SQLServer.java */
    private static class TaskExecutor extends OffsetFetchGenerator {
        private d() {
        }

        @Override // def.bry
        public void a(io.requery.sql.av avVar, Integer num, Integer num2) {
            super.a(avVar, num, Integer.valueOf(num2 == null ? 0 : num2.intValue()));
        }
    }

    /* compiled from: SQLServer.java */
    private static class R extends DoubleSupplier.requery.sql.c<Boolean> implements PrimitiveBooleanType {
        @Override // io.requery.sql.c, io.requery.sql.z
        public Object aJC() {
            return "bit";
        }

        a() {
            super(Boolean.class, -7);
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: k, reason: merged with bridge method [inline-methods] */
        public Boolean a(ResultSet resultSet, int i) throws SQLException {
            Boolean valueOf = Boolean.valueOf(resultSet.getBoolean(i));
            if (resultSet.wasNull()) {
                return null;
            }
            return valueOf;
        }

        @Override // def.btd
        public boolean c(ResultSet resultSet, int i) throws SQLException {
            return resultSet.getBoolean(i);
        }

        @Override // def.btd
        public void a(PreparedStatement preparedStatement, int i, boolean z) throws SQLException {
            preparedStatement.setBoolean(i, z);
        }
    }
}
