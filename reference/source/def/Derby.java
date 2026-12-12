/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsh
 * 原始类名 : Derby
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Function;
import DoubleSupplier.requery.sql.Keyword;
import java.sql.ResultSet;
import java.sql.SQLException;

/* compiled from: Derby.java */
/* loaded from: classes3.dex */
public class Derby extends Generic {
    @Override // def.bsi, io.requery.sql.aq
    public boolean aKA() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKC() {
        return false;
    }

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKD() {
        return true;
    }

    @Override // def.bsi, io.requery.sql.aq
    public boolean aKz() {
        return false;
    }

    /* compiled from: Derby.java */
    private static class R extends DoubleSupplier.requery.sql.c<byte[]> {
        @Override // io.requery.sql.c, io.requery.sql.z
        public boolean aJA() {
            return true;
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        public String aJD() {
            return "for bit data";
        }

        a(int i) {
            super(byte[].class, i);
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        public Integer aJB() {
            return 32;
        }

        @Override // io.requery.sql.c, io.requery.sql.z
        public Object aJC() {
            switch (aJz()) {
                case -3:
                    return Keyword.VARCHAR;
                case -2:
                    return "char";
                default:
                    throw new IllegalArgumentException();
            }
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

    @Override // def.bsi, io.requery.sql.aq
    public void b(io.requery.sql.ak akVar) {
        super.b(akVar);
        akVar.a(-3, new R(-3));
        akVar.a(-2, new R(-2));
        akVar.a(-9, new VarCharType());
        akVar.a(new Function.b("current_date", true), bqs.class);
    }
}
