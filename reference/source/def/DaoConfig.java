/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cik
 * 原始类名 : DaoConfig
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cik.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Iterator;
import org.greenrobot.greendao.identityscope.IdentityScopeType;

/* compiled from: DaoConfig.java */
/* loaded from: classes3.dex */
public final class DaoConfig implements Cloneable {
    public final cid ech;
    private org.greenrobot.greendao.identityscope.a<?, ?> ecj;
    public final cio ecl;
    public final String edj;
    public final chy[] edk;
    public final String[] edl;
    public final String[] edm;
    public final String[] edn;
    public final chy edo;
    public final boolean edp;

    public cik(cid cidVar, Class<? extends AbstractDao<?, ?>> cls) {
        this.ech = cidVar;
        try {
            this.edj = (String) cls.getField("TABLENAME").get(null);
            chy[] be = be(cls);
            this.edk = be;
            this.edl = new String[be.length];
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            chy chyVar = null;
            for (int i = 0; i < be.length; i++) {
                chy chyVar2 = be[i];
                String str = chyVar2.ecy;
                this.edl[i] = str;
                if (chyVar2.ecx) {
                    arrayList.add(str);
                    chyVar = chyVar2;
                } else {
                    arrayList2.add(str);
                }
            }
            this.edn = (String[]) arrayList2.toArray(new String[arrayList2.size()]);
            this.edm = (String[]) arrayList.toArray(new String[arrayList.size()]);
            boolean z = true;
            this.edo = this.edm.length == 1 ? chyVar : null;
            this.ecl = new TableStatements(cidVar, this.edj, this.edl, this.edm);
            if (this.edo != null) {
                Class<?> cls2 = this.edo.dEX;
                if (!cls2.equals(Long.TYPE) && !cls2.equals(Long.class) && !cls2.equals(Integer.TYPE) && !cls2.equals(Integer.class) && !cls2.equals(Short.TYPE) && !cls2.equals(Short.class) && !cls2.equals(Byte.TYPE) && !cls2.equals(Byte.class)) {
                    z = false;
                }
                this.edp = z;
                return;
            }
            this.edp = false;
        } catch (Exception e) {
            throw new DaoException("Could not init DAOConfig", e);
        }
    }

    private static chy[] be(Class<? extends AbstractDao<?, ?>> cls) throws ClassNotFoundException, IllegalArgumentException, IllegalAccessException {
        Field[] declaredFields = Class.forName(cls.getName() + "$Properties").getDeclaredFields();
        ArrayList arrayList = new ArrayList();
        for (Field field : declaredFields) {
            if ((field.getModifiers() & 9) == 9) {
                Object obj = field.get(null);
                if (obj instanceof Property) {
                    arrayList.add((chy) obj);
                }
            }
        }
        chy[] chyVarArr = new Property[arrayList.size()];
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            chy chyVar = (chy) it.next();
            if (chyVarArr[chyVar.ecw] != null) {
                throw new DaoException("Duplicate property ordinals");
            }
            chyVarArr[chyVar.ecw] = chyVar;
        }
        return chyVarArr;
    }

    public cik(cik cikVar) {
        this.ech = cikVar.ech;
        this.edj = cikVar.edj;
        this.edk = cikVar.edk;
        this.edl = cikVar.edl;
        this.edm = cikVar.edm;
        this.edn = cikVar.edn;
        this.edo = cikVar.edo;
        this.ecl = cikVar.ecl;
        this.edp = cikVar.edp;
    }

    /* renamed from: aYp, reason: merged with bridge method [inline-methods] */
    public cik clone() {
        return new DaoConfig(this);
    }

    public org.greenrobot.greendao.identityscope.a<?, ?> aYq() {
        return this.ecj;
    }

    public void aYr() {
        org.greenrobot.greendao.identityscope.a<?, ?> aVar = this.ecj;
        if (aVar != null) {
            aVar.clear();
        }
    }

    public void a(org.greenrobot.greendao.identityscope.a<?, ?> aVar) {
        this.ecj = aVar;
    }

    public void c(IdentityScopeType identityScopeType) {
        if (identityScopeType == IdentityScopeType.None) {
            this.ecj = null;
            return;
        }
        if (identityScopeType == IdentityScopeType.Session) {
            if (this.edp) {
                this.ecj = new org.greenrobot.greendao.identityscope.b();
                return;
            } else {
                this.ecj = new org.greenrobot.greendao.identityscope.c();
                return;
            }
        }
        throw new IllegalArgumentException("Unsupported type: " + identityScopeType);
    }
}
