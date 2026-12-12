/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsp
 * 原始类名 : PostgresSQL
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.sql.Blob;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Map;
import java.util.UUID;
import javax.sql.rowset.serial.SerialBlob;

/* compiled from: PostgresSQL.java */
/* loaded from: classes3.dex */
public class PostgresSQL extends Generic {
    private final io.requery.sql.bt dKR;
    private final c dLb;

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKB() {
        return true;
    }

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKx() {
        return true;
    }

    public bsp() {
        this.dLb = new DefaultTaskExecutor();
        this.dKR = new TaskExecutor();
    }

    @Override // def.bsi, io.requery.sql.aq
    public io.requery.sql.aa aKE() {
        return this.dLb;
    }

    @Override // def.bsi, io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
        super.b(akVar);
        akVar.a(-2, new ArchTaskExecutor(-2));
        akVar.a(-3, new ArchTaskExecutor(-3));
        akVar.a(-9, new VarCharType());
        akVar.a(com.mimikko.mimikkoui.task.f.cPi, new R());
        akVar.a(UUID.class, new FastSafeIterableMap());
    }

    @Override // def.bsi, io.requery.sql.aq
    /* renamed from: aLc, reason: merged with bridge method [inline-methods] */
    public brx aKF() {
        return new LimitGenerator();
    }

    @Override // def.bsi, io.requery.sql.aq
    public io.requery.sql.bt aKI() {
        return this.dKR;
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<Map<io.requery.query.l<?>, Object>> aKG() {
        return new SafeIterableMap();
    }

    /* compiled from: PostgresSQL.java */
    private static class R extends DoubleSupplier.requery.sql.c<Blob> {
        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: getIdentifier, reason: merged with bridge method [inline-methods] */
        public String aJC() {
            return "bytea";
        }

        a() {
            super(Blob.class, -3);
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: l, reason: merged with bridge method [inline-methods] */
        public Blob a(ResultSet resultSet, int i) throws SQLException {
            byte[] bytes = resultSet.getBytes(i);
            if (resultSet.wasNull()) {
                return null;
            }
            return new SerialBlob(bytes);
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        public void a(PreparedStatement preparedStatement, int i, Blob blob) throws SQLException {
            if (blob == null) {
                preparedStatement.setNull(i, -3);
            } else {
                preparedStatement.setBinaryStream(i, blob.getBinaryStream(), blob.length());
            }
        }
    }

    /* compiled from: PostgresSQL.java */
    private static class ArchTaskExecutor extends DoubleSupplier.requery.sql.c<byte[]> {
        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: getIdentifier, reason: merged with bridge method [inline-methods] */
        public String aJC() {
            return "bytea";
        }

        b(int i) {
            super(byte[].class, i);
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

    /* compiled from: PostgresSQL.java */
    private static class FastSafeIterableMap extends DoubleSupplier.requery.sql.c<UUID> {
        @Override // io.requery.sql.c, io.requery.sql.z
        /* renamed from: getIdentifier, reason: merged with bridge method [inline-methods] */
        public String aJC() {
            return vc.TYPE;
        }

        e() {
            super(UUID.class, 2000);
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        public void a(PreparedStatement preparedStatement, int i, UUID uuid) throws SQLException {
            preparedStatement.setObject(i, uuid);
        }
    }

    /* compiled from: PostgresSQL.java */
    private static class DefaultTaskExecutor implements DoubleSupplier.requery.sql.aa {
        @Override // io.requery.sql.aa
        public boolean aJx() {
            return true;
        }

        @Override // io.requery.sql.aa
        public boolean aJy() {
            return false;
        }

        private c() {
        }

        @Override // io.requery.sql.aa
        public void a(io.requery.sql.av avVar, io.requery.meta.a aVar) {
            avVar.cM("serial");
        }
    }

    /* compiled from: PostgresSQL.java */
    private static class TaskExecutor implements DoubleSupplier.requery.sql.bt {
        @Override // io.requery.sql.bt
        public boolean aKV() {
            return false;
        }

        @Override // io.requery.sql.bt
        public String aKW() {
            return "xmin";
        }

        private d() {
        }
    }

    /* compiled from: PostgresSQL.java */
    private static class SafeIterableMap implements Generator<Map<io.requery.query.l<?>, Object>> {
        private f() {
        }

        @Override // def.bru
        public void a(final bsa bsaVar, final Map<io.requery.query.l<?>, Object> map) {
            bsaVar.aKX().a(Keyword.INSERT, Keyword.INTO).I(map.keySet()).aKK().J(map.keySet()).aKL().aKM().a(Keyword.VALUES).aKK().a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsp.f.2
                @Override // io.requery.sql.av.a
                public /* bridge */ /* synthetic */ void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    a2(avVar, (io.requery.query.l) lVar);
                }

                /* renamed from: a, reason: avoid collision after fix types in other method */
                public void a2(io.requery.sql.av avVar, io.requery.query.l lVar) {
                    avVar.cM("?");
                    bsaVar.aKY().c(lVar, map.get(lVar));
                }
            }).aKL().aKM().a(Keyword.ON, Keyword.CONFLICT).aKK().K(((io.requery.meta.a) map.keySet().iterator().next()).aGw().aHe()).aKL().aKM().a(Keyword.DO, Keyword.UPDATE, Keyword.SET).a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsp.f.1
                @Override // io.requery.sql.av.a
                public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    avVar.r((io.requery.meta.a) lVar);
                    avVar.cM("= EXCLUDED." + lVar.getName());
                }
            });
        }
    }
}
