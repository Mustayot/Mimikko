/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjb
 * 原始类名 : WhereCondition
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cjb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Date;
import java.util.List;

/* compiled from: WhereCondition.java */
/* loaded from: classes3.dex */
public interface WhereCondition {
    void cm(List<Object> list);

    void f(StringBuilder sb, String str);

    /* compiled from: WhereCondition.java */
    public static abstract class R implements WhereCondition {
        protected final boolean eei;
        protected final Object value;
        protected final Object[] values;

        public a() {
            this.eei = false;
            this.value = null;
            this.values = null;
        }

        public a(Object obj) {
            this.value = obj;
            this.eei = true;
            this.values = null;
        }

        public a(Object[] objArr) {
            this.value = null;
            this.eei = false;
            this.values = objArr;
        }

        @Override // def.cjb
        public void cm(List<Object> list) {
            if (this.eei) {
                list.add(this.value);
                return;
            }
            if (this.values != null) {
                for (Object obj : this.values) {
                    list.add(obj);
                }
            }
        }
    }

    /* compiled from: WhereCondition.java */
    public static class ArchTaskExecutor extends R {
        public final chy eej;
        public final String eek;

        private static Object a(chy chyVar, Object obj) {
            if (obj != null && obj.getClass().isArray()) {
                throw new DaoException("Illegal value: found array, but simple object required");
            }
            if (chyVar.dEX == Date.class) {
                if (obj instanceof Date) {
                    return Long.valueOf(((Date) obj).getTime());
                }
                if (obj instanceof Long) {
                    return obj;
                }
                throw new DaoException("Illegal date value: expected java.util.Date or Long for value " + obj);
            }
            if (chyVar.dEX == Boolean.TYPE || chyVar.dEX == Boolean.class) {
                if (obj instanceof Boolean) {
                    return Integer.valueOf(((Boolean) obj).booleanValue() ? 1 : 0);
                }
                if (obj instanceof Number) {
                    int intValue = ((Number) obj).intValue();
                    if (intValue != 0 && intValue != 1) {
                        throw new DaoException("Illegal boolean value: numbers must be 0 or 1, but was " + obj);
                    }
                } else if (obj instanceof String) {
                    String str = (String) obj;
                    if ("TRUE".equalsIgnoreCase(str)) {
                        return 1;
                    }
                    if ("FALSE".equalsIgnoreCase(str)) {
                        return 0;
                    }
                    throw new DaoException("Illegal boolean value: Strings must be \"TRUE\" or \"FALSE\" (case insensitive), but was " + obj);
                }
            }
            return obj;
        }

        private static Object[] a(chy chyVar, Object[] objArr) {
            for (int i = 0; i < objArr.length; i++) {
                objArr[i] = a(chyVar, objArr[i]);
            }
            return objArr;
        }

        public b(chy chyVar, String str) {
            this.eej = chyVar;
            this.eek = str;
        }

        public b(chy chyVar, String str, Object obj) {
            super(a(chyVar, obj));
            this.eej = chyVar;
            this.eek = str;
        }

        public b(chy chyVar, String str, Object[] objArr) {
            super(a(chyVar, objArr));
            this.eej = chyVar;
            this.eek = str;
        }

        @Override // def.cjb
        public void f(StringBuilder sb, String str) {
            cin.a(sb, str, this.eej).append(this.eek);
        }
    }

    /* compiled from: WhereCondition.java */
    public static class DefaultTaskExecutor extends R {
        protected final String string;

        public c(String str) {
            this.string = str;
        }

        public c(String str, Object obj) {
            super(obj);
            this.string = str;
        }

        public c(String str, Object... objArr) {
            super(objArr);
            this.string = str;
        }

        @Override // def.cjb
        public void f(StringBuilder sb, String str) {
            sb.append(this.string);
        }
    }
}
