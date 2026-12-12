/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ciz
 * 原始类名 : QueryBuilder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ciz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.sqlite.SQLiteDatabase;
import java.util.ArrayList;
import java.util.List;

/* compiled from: QueryBuilder.java */
/* loaded from: classes3.dex */
public class QueryBuilder<T> {
    public static boolean eeb;
    public static boolean eec;
    private Integer dGQ;
    private Integer dGR;
    private final chq<T, ?> ecv;
    private final String edS;
    private final cja<T> edT;
    private StringBuilder eed;
    private final List<ciw<T, ?>> eee;
    private boolean eef;
    private String eeg;
    private final List<Object> values;

    public static <T2> ciz<T2> b(chq<T2, ?> chqVar) {
        return new QueryBuilder<>(chqVar);
    }

    protected ciz(chq<T, ?> chqVar) {
        this(chqVar, "T");
    }

    protected ciz(chq<T, ?> chqVar, String str) {
        this.ecv = chqVar;
        this.edS = str;
        this.values = new ArrayList();
        this.eee = new ArrayList();
        this.edT = new WhereCollector<>(chqVar, str);
        this.eeg = " COLLATE NOCASE";
    }

    private void aZc() {
        if (this.eed == null) {
            this.eed = new StringBuilder();
        } else if (this.eed.length() > 0) {
            this.eed.append(",");
        }
    }

    public ciz<T> aZd() {
        this.eef = true;
        return this;
    }

    public ciz<T> aZe() {
        if (this.ecv.aXB().aYi() instanceof SQLiteDatabase) {
            this.eeg = " COLLATE LOCALIZED";
        }
        return this;
    }

    public ciz<T> pC(String str) {
        if (this.ecv.aXB().aYi() instanceof SQLiteDatabase) {
            if (str != null && !str.startsWith(" ")) {
                str = " " + str;
            }
            this.eeg = str;
        }
        return this;
    }

    public ciz<T> b(cjb cjbVar, cjb... cjbVarArr) {
        this.edT.c(cjbVar, cjbVarArr);
        return this;
    }

    public ciz<T> d(cjb cjbVar, cjb cjbVar2, cjb... cjbVarArr) {
        this.edT.c(b(cjbVar, cjbVar2, cjbVarArr), new WhereCondition[0]);
        return this;
    }

    public cjb b(cjb cjbVar, cjb cjbVar2, cjb... cjbVarArr) {
        return this.edT.a(" OR ", cjbVar, cjbVar2, cjbVarArr);
    }

    public cjb c(cjb cjbVar, cjb cjbVar2, cjb... cjbVarArr) {
        return this.edT.a(" AND ", cjbVar, cjbVar2, cjbVarArr);
    }

    public <J> ciw<T, J> a(Class<J> cls, chy chyVar) {
        return a(this.ecv.aXq(), cls, chyVar);
    }

    public <J> ciw<T, J> a(chy chyVar, Class<J> cls) {
        chq<?, ?> ba = this.ecv.aXm().ba(cls);
        return a(this.edS, chyVar, ba, ba.aXq());
    }

    public <J> ciw<T, J> a(chy chyVar, Class<J> cls, chy chyVar2) {
        return a(this.edS, chyVar, this.ecv.aXm().ba(cls), chyVar2);
    }

    public <J> ciw<T, J> a(ciw<?, T> ciwVar, chy chyVar, Class<J> cls, chy chyVar2) {
        return a(ciwVar.edS, chyVar, this.ecv.aXm().ba(cls), chyVar2);
    }

    private <J> ciw<T, J> a(String str, chy chyVar, chq<J, ?> chqVar, chy chyVar2) {
        ciw<T, J> ciwVar = new Join<>(str, chyVar, chqVar, chyVar2, "J" + (this.eee.size() + 1));
        this.eee.add(ciwVar);
        return ciwVar;
    }

    public ciz<T> a(chy... chyVarArr) {
        a(" ASC", chyVarArr);
        return this;
    }

    public ciz<T> b(chy... chyVarArr) {
        a(" DESC", chyVarArr);
        return this;
    }

    private void a(String str, chy... chyVarArr) {
        for (chy chyVar : chyVarArr) {
            aZc();
            a(this.eed, chyVar);
            if (String.class.equals(chyVar.dEX) && this.eeg != null) {
                this.eed.append(this.eeg);
            }
            this.eed.append(str);
        }
    }

    public ciz<T> a(chy chyVar, String str) {
        aZc();
        a(this.eed, chyVar).append(' ');
        this.eed.append(str);
        return this;
    }

    public ciz<T> pD(String str) {
        aZc();
        this.eed.append(str);
        return this;
    }

    protected StringBuilder a(StringBuilder sb, chy chyVar) {
        this.edT.a(chyVar);
        sb.append(this.edS);
        sb.append('.');
        sb.append('\'');
        sb.append(chyVar.ecy);
        sb.append('\'');
        return sb;
    }

    public ciz<T> tc(int i) {
        this.dGQ = Integer.valueOf(i);
        return this;
    }

    public ciz<T> td(int i) {
        this.dGR = Integer.valueOf(i);
        return this;
    }

    public ciy<T> aZf() {
        StringBuilder aZh = aZh();
        int d = d(aZh);
        int e = e(aZh);
        String sb = aZh.toString();
        pE(sb);
        return ciy.b(this.ecv, sb, this.values.toArray(), d, e);
    }

    public ciu aZg() {
        StringBuilder aZh = aZh();
        int d = d(aZh);
        int e = e(aZh);
        String sb = aZh.toString();
        pE(sb);
        return ciu.a(this.ecv, sb, this.values.toArray(), d, e);
    }

    private StringBuilder aZh() {
        StringBuilder sb = new StringBuilder(cin.a(this.ecv.aXo(), this.edS, this.ecv.aXr(), this.eef));
        e(sb, this.edS);
        if (this.eed != null && this.eed.length() > 0) {
            sb.append(" ORDER BY ");
            sb.append((CharSequence) this.eed);
        }
        return sb;
    }

    private int d(StringBuilder sb) {
        if (this.dGQ == null) {
            return -1;
        }
        sb.append(" LIMIT ?");
        this.values.add(this.dGQ);
        return this.values.size() - 1;
    }

    private int e(StringBuilder sb) {
        if (this.dGR == null) {
            return -1;
        }
        if (this.dGQ == null) {
            throw new IllegalStateException("Offset cannot be set without limit");
        }
        sb.append(" OFFSET ?");
        this.values.add(this.dGR);
        return this.values.size() - 1;
    }

    public civ<T> aZi() {
        if (!this.eee.isEmpty()) {
            throw new DaoException("JOINs are not supported for DELETE queries");
        }
        String aXo = this.ecv.aXo();
        StringBuilder sb = new StringBuilder(cin.f(aXo, null));
        e(sb, this.edS);
        String replace = sb.toString().replace(this.edS + ".\"", kotlin.text.aa.dRP + aXo + "\".\"");
        pE(replace);
        return civ.c(this.ecv, replace, this.values.toArray());
    }

    public cit<T> aZj() {
        StringBuilder sb = new StringBuilder(cin.aW(this.ecv.aXo(), this.edS));
        e(sb, this.edS);
        String sb2 = sb.toString();
        pE(sb2);
        return cit.a(this.ecv, sb2, this.values.toArray());
    }

    private void pE(String str) {
        if (eeb) {
            chu.d("Built SQL for query: " + str);
        }
        if (eec) {
            chu.d("Values for query: " + this.values);
        }
    }

    private void e(StringBuilder sb, String str) {
        this.values.clear();
        for (ciw<T, ?> ciwVar : this.eee) {
            sb.append(" JOIN ");
            sb.append(ciwVar.edP.aXo());
            sb.append(' ');
            sb.append(ciwVar.edS);
            sb.append(" ON ");
            cin.a(sb, ciwVar.edO, ciwVar.edQ).append('=');
            cin.a(sb, ciwVar.edS, ciwVar.edR);
        }
        boolean z = !this.edT.isEmpty();
        if (z) {
            sb.append(" WHERE ");
            this.edT.a(sb, str, this.values);
        }
        for (ciw<T, ?> ciwVar2 : this.eee) {
            if (!ciwVar2.edT.isEmpty()) {
                if (!z) {
                    sb.append(" WHERE ");
                    z = true;
                } else {
                    sb.append(" AND ");
                }
                ciwVar2.edT.a(sb, ciwVar2.edS, this.values);
            }
        }
    }

    public List<T> list() {
        return aZf().list();
    }

    @cia
    public cje<T> aZk() {
        return aZf().aZa();
    }

    @cia
    public cje<T> aZl() {
        return aZf().aYZ();
    }

    public cix<T> aYV() {
        return aZf().aYV();
    }

    public cix<T> aYW() {
        return aZf().aYW();
    }

    public cis<T> aYS() {
        return aZf().aYS();
    }

    public T aYX() {
        return aZf().aYX();
    }

    public T aYY() {
        return aZf().aYY();
    }

    public long count() {
        return aZj().count();
    }
}
