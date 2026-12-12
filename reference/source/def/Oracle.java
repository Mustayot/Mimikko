/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsm
 * 原始类名 : Oracle
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Function;
import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Map;

/* compiled from: Oracle.java */
/* loaded from: classes3.dex */
public class Oracle extends Generic {
    private final b dKX;
    private final bsf dKY;

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKC() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKz() {
        return false;
    }

    public bsm() {
        this.dKX = new ArchTaskExecutor();
        this.dKY = new TaskExecutor();
    }

    @Override // def.bsi, io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
        super.b(akVar);
        akVar.a(-2, new DefaultTaskExecutor(-2));
        akVar.a(-3, new DefaultTaskExecutor(-3));
        akVar.a(16, new R());
        akVar.a(new Function.b("dbms_random.value", true), bqt.class);
        akVar.a(new Function.b("current_date", true), bqs.class);
    }

    @Override // def.bsi, io.requery.sql.aq
    public io.requery.sql.aa aKE() {
        return this.dKX;
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<Map<io.requery.query.l<?>, Object>> aKG() {
        return this.dKY;
    }

    /* compiled from: Oracle.java */
    private static class TaskExecutor extends UpsertMergeGenerator {
        private d() {
        }

        @Override // def.bsf
        protected void b(final bsa bsaVar, final Map<io.requery.query.l<?>, Object> map) {
            bsaVar.aKX().aKK().a(Keyword.SELECT).a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsm.d.1
                @Override // io.requery.sql.av.a
                public /* bridge */ /* synthetic */ void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    a2(avVar, (io.requery.query.l) lVar);
                }

                /* renamed from: a, reason: avoid collision after fix types in other method */
                public void a2(io.requery.sql.av avVar, io.requery.query.l lVar) {
                    avVar.cM("? ");
                    bsaVar.aKY().c(lVar, map.get(lVar));
                    avVar.cM(lVar.getName());
                }
            }).aKM().a(Keyword.FROM).cM("DUAL ").aKL().cM(" val ");
        }
    }

    /* compiled from: Oracle.java */
    private static class DefaultTaskExecutor extends DoubleSupplier.requery.sql.c<byte[]> {
        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: getIdentifier, reason: merged with bridge method [inline-methods] */
        public String aJC() {
            return "raw";
        }

        c(int i) {
            super(byte[].class, i);
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        public boolean aJA() {
            return aJz() == -3;
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: j, reason: merged with bridge method [inline-methods] */
        public byte[] a(ResultSet resultSet, int i) throws SQLException {
            byte[] bytes = resultSet.getBytes(i);
            if (resultSet.wasNull()) {
                return null;
            }
            return bytes;
        }
    }

    /* compiled from: Oracle.java */
    private static class R extends DoubleSupplier.requery.sql.c<Boolean> implements PrimitiveBooleanType {
        @Override // io.requery.sql.c, io.requery.sql.z
        public boolean aJA() {
            return true;
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: getIdentifier, reason: merged with bridge method [inline-methods] */
        public String aJC() {
            return "number";
        }

        a() {
            super(Boolean.class, 2);
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        public Integer aJB() {
            return 1;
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

    /* compiled from: Oracle.java */
    private static class ArchTaskExecutor extends DoubleSupplier.requery.sql.af {
        private b() {
        }

        @Override // io.requery.sql.af, io.requery.sql.aa
        public void a(io.requery.sql.av avVar, io.requery.meta.a aVar) {
            avVar.a(Keyword.GENERATED, Keyword.ALWAYS, Keyword.AS, Keyword.IDENTITY);
            avVar.aKK().a(Keyword.START, Keyword.WITH).cN(1).a(Keyword.INCREMENT, Keyword.BY).cN(1).aKL().aKM();
        }
    }
}
