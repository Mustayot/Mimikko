/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brt
 * 原始类名 : DefaultOutput
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.Case;
import def.Function;
import DoubleSupplier.requery.query.ExpressionType;
import DoubleSupplier.requery.query.Operator;
import DoubleSupplier.requery.query.element.LogicalOperator;
import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* compiled from: DefaultOutput.java */
/* loaded from: classes3.dex */
public class DefaultOutput implements Output {
    private final io.requery.query.element.k<?> dGt;
    private final bsd dIv;
    private final io.requery.sql.bb dJE;
    private final a dKj;
    private final boolean dKk;
    private final io.requery.sql.f dKl;
    private final io.requery.sql.av dKm;
    private a dKn;
    private boolean dKo;

    public brt(io.requery.sql.bb bbVar, io.requery.query.element.k<?> kVar) {
        this(bbVar, kVar, new DoubleSupplier.requery.sql.av(bbVar.aKg()), null, true);
    }

    public brt(io.requery.sql.bb bbVar, io.requery.query.element.k<?> kVar, io.requery.sql.av avVar, a aVar, boolean z) {
        this.dJE = bbVar;
        this.dGt = kVar;
        this.dKm = avVar;
        this.dKj = aVar;
        this.dKk = z;
        this.dIv = bbVar.aKh();
        this.dKl = z ? new DoubleSupplier.requery.sql.f() : null;
    }

    @Override // def.bsa
    public io.requery.sql.av aKX() {
        return this.dKm;
    }

    @Override // def.bsa
    public io.requery.sql.f aKY() {
        return this.dKl;
    }

    public String aKZ() {
        this.dKn = this.dKj == null ? new R() : this.dKj;
        Set<io.requery.query.l<?>> aIX = this.dGt.aIX();
        Set<io.requery.query.element.g<?>> aIT = this.dGt.aIT();
        boolean z = true;
        if (aIX.size() <= 1 && (aIT == null || aIT.size() <= 0)) {
            z = false;
        }
        this.dKo = z;
        this.dIv.a((bsa) this, this.dGt);
        return this.dKm.toString();
    }

    @Override // def.bsa
    public void aLa() {
        this.dKm.a(this.dGt.aIX(), new av.a<io.requery.query.l<?>>() { // from class: def.brt.1
            @Override // io.requery.sql.av.a
            public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                if (lVar instanceof DoubleSupplier.requery.query.element.m) {
                    brt.this.M(lVar);
                } else if (brt.this.dKo) {
                    brt.this.dKn.a(avVar, lVar.getName());
                } else {
                    avVar.cL(lVar.getName());
                }
            }
        });
        aLb();
    }

    private void aLb() {
        if (this.dGt.aIT() == null || this.dGt.aIT().isEmpty()) {
            return;
        }
        Iterator<io.requery.query.element.g<?>> it = this.dGt.aIT().iterator();
        while (it.hasNext()) {
            b(it.next());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void M(io.requery.query.l lVar) {
        if (lVar.aGY() == ExpressionType.QUERY) {
            io.requery.query.element.m<?> mVar = (io.requery.query.element.m) lVar;
            String aHH = mVar.aIz().aHH();
            if (aHH == null) {
                throw new IllegalStateException("query in 'from' expression must have an alias");
            }
            this.dKm.aKK();
            a(mVar);
            this.dKm.aKL().aKM();
            this.dKm.cM(aHH).aKM();
            return;
        }
        this.dKm.cM(lVar.getName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static io.requery.query.l<?> N(io.requery.query.l<?> lVar) {
        return lVar.aHa() != null ? lVar.aHa() : lVar;
    }

    private String O(io.requery.query.l<?> lVar) {
        if (lVar instanceof DoubleSupplier.requery.query.a) {
            return ((io.requery.query.a) lVar).aHH();
        }
        return null;
    }

    @Override // def.bsa
    public void P(io.requery.query.l<?> lVar) {
        String O = O(lVar);
        if (lVar instanceof Function) {
            b((bqo) lVar);
            return;
        }
        if (this.dKo && O == null && lVar.aGY() == ExpressionType.ATTRIBUTE) {
            this.dKn.b(this.dKm, lVar);
        } else if (O == null || O.length() == 0) {
            R(lVar);
        } else {
            this.dKm.cM(O).aKM();
        }
    }

    @Override // def.bsa
    public void Q(io.requery.query.l<?> lVar) {
        String O = O(lVar);
        if (lVar instanceof Function) {
            b((bqo) lVar);
        } else if (this.dKo) {
            if (lVar instanceof DoubleSupplier.requery.meta.a) {
                this.dKn.d(this.dKm, (io.requery.meta.a) lVar);
            } else {
                this.dKn.b(this.dKm, lVar);
            }
        } else {
            R(lVar);
        }
        if (O == null || O.length() <= 0) {
            return;
        }
        this.dKm.a(Keyword.AS);
        this.dKm.cM(O).aKM();
    }

    private void R(io.requery.query.l lVar) {
        if (AnonymousClass4.dJM[lVar.aGY().ordinal()] == 1) {
            this.dKm.r((io.requery.meta.a) lVar);
        } else {
            if (lVar instanceof DoubleSupplier.requery.query.am) {
                this.dKm.aKK();
                this.dKm.a(((io.requery.query.am) lVar).aIn(), new av.a<io.requery.query.l<?>>() { // from class: def.brt.2
                    @Override // io.requery.sql.av.a
                    public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar2) {
                        brt.this.Q(lVar2);
                    }
                });
                this.dKm.aKL().aKM();
                return;
            }
            this.dKm.cM(lVar.getName()).aKM();
        }
    }

    private void b(bqo bqoVar) {
        if (bqoVar instanceof Case) {
            a((bqk<?>) bqoVar);
            return;
        }
        bqo.b a2 = this.dJE.aJJ().a(bqoVar);
        this.dKm.cM(a2.getName());
        if (bqoVar.aIf().length == 0 && a2.aJg()) {
            return;
        }
        this.dKm.aKK();
        int i = 0;
        for (Object obj : bqoVar.aIf()) {
            if (i > 0) {
                this.dKm.aKN();
            }
            if (obj instanceof DoubleSupplier.requery.query.l) {
                io.requery.query.l<?> lVar = (io.requery.query.l) obj;
                switch (lVar.aGY()) {
                    case ATTRIBUTE:
                        Q(lVar);
                        break;
                    case FUNCTION:
                        b((bqo) obj);
                        break;
                    default:
                        this.dKm.cM(lVar.getName());
                        break;
                }
            } else if (obj instanceof Class) {
                this.dKm.cM(ckn.ANY_MARKER);
            } else {
                d(bqoVar.qI(i), obj);
            }
            i++;
        }
        this.dKm.aKL().aKM();
    }

    private void a(bqk<?> bqkVar) {
        this.dKm.a(Keyword.CASE);
        Iterator<bqk.a<?, ?>> it = bqkVar.aJa().iterator();
        while (it.hasNext()) {
            bqk.a<?, ?> next = it.next();
            this.dKm.a(Keyword.WHEN);
            a(next.aJb(), 0);
            this.dKm.a(Keyword.THEN);
            if ((next.aJc() instanceof CharSequence) || (next.aJc() instanceof Number)) {
                a(bqkVar, next.aJc(), false);
            } else {
                d(bqkVar, next.aJc());
            }
        }
        if (bqkVar.aIZ() != null) {
            this.dKm.a(Keyword.ELSE);
            d(bqkVar, bqkVar.aIZ());
        }
        this.dKm.a(Keyword.END);
    }

    private void b(io.requery.query.element.g<?> gVar) {
        switch (gVar.aIG()) {
            case INNER:
                this.dKm.a(Keyword.INNER, Keyword.JOIN);
                break;
            case LEFT:
                this.dKm.a(Keyword.LEFT, Keyword.JOIN);
                break;
            case RIGHT:
                this.dKm.a(Keyword.RIGHT, Keyword.JOIN);
                break;
        }
        if (gVar.aIE() != null) {
            if (this.dKo) {
                this.dKn.remove(gVar.aIE());
                this.dKn.a(this.dKm, gVar.aIE());
            } else {
                this.dKm.cL(gVar.aIE());
            }
        } else if (gVar.aIF() != null) {
            this.dKm.aKK();
            a((io.requery.query.element.m<?>) gVar.aIF());
            this.dKm.aKL().aKM();
            if (gVar.aIF().aHH() != null) {
                this.dKm.cM(gVar.aIF().aHH()).aKM();
            }
        }
        this.dKm.a(Keyword.ON);
        Iterator<io.requery.query.element.f<?>> it = gVar.aIH().iterator();
        while (it.hasNext()) {
            a((io.requery.query.element.i) it.next());
        }
    }

    private void a(io.requery.query.f fVar, int i) {
        Object aHM = fVar.aHM();
        if (aHM instanceof DoubleSupplier.requery.query.l) {
            final io.requery.query.l<?> lVar = (io.requery.query.l) fVar.aHM();
            P(lVar);
            Object aHO = fVar.aHO();
            a(fVar.aHN());
            if ((aHO instanceof Collection) && (fVar.aHN() == Operator.IN || fVar.aHN() == Operator.NOT_IN)) {
                this.dKm.aKK();
                this.dKm.a((Collection) aHO, new av.a() { // from class: def.brt.3
                    @Override // io.requery.sql.av.a
                    public void a(io.requery.sql.av avVar, Object obj) {
                        brt.this.d(lVar, obj);
                    }
                });
                this.dKm.aKL();
                return;
            }
            if (aHO instanceof Object[]) {
                Object[] objArr = (Object[]) aHO;
                if (fVar.aHN() == Operator.BETWEEN) {
                    Object obj = objArr[0];
                    Object obj2 = objArr[1];
                    d(lVar, obj);
                    this.dKm.a(Keyword.AND);
                    d(lVar, obj2);
                    return;
                }
                for (Object obj3 : objArr) {
                    d(lVar, obj3);
                }
                return;
            }
            if (aHO instanceof DoubleSupplier.requery.query.element.m) {
                this.dKm.aKK();
                a((io.requery.query.element.m<?>) aHO);
                this.dKm.aKL().aKM();
                return;
            } else if (aHO instanceof DoubleSupplier.requery.query.f) {
                a((io.requery.query.f) aHO, i + 1);
                return;
            } else {
                if (aHO != null) {
                    d(lVar, aHO);
                    return;
                }
                return;
            }
        }
        if (aHM instanceof DoubleSupplier.requery.query.f) {
            if (fVar.aHO() instanceof DoubleSupplier.requery.query.af) {
                a(fVar.aHN());
                if (i > 0) {
                    this.dKm.aKK();
                }
                a((io.requery.query.f) aHM, i + 1);
                if (i > 0) {
                    this.dKm.aKL().aKM();
                    return;
                }
                return;
            }
            if (i > 0) {
                this.dKm.aKK();
            }
            int i2 = i + 1;
            a((io.requery.query.f) aHM, i2);
            a(fVar.aHN());
            Object aHO2 = fVar.aHO();
            if (aHO2 instanceof DoubleSupplier.requery.query.f) {
                a((io.requery.query.f) aHO2, i2);
                if (i > 0) {
                    this.dKm.aKL().aKM();
                    return;
                }
                return;
            }
            throw new IllegalStateException();
        }
        throw new IllegalStateException("unknown start expression type " + aHM);
    }

    @Override // def.bsa
    public void d(io.requery.query.l lVar, Object obj) {
        a(lVar, obj, true);
    }

    private void a(io.requery.query.l lVar, Object obj, boolean z) {
        if (obj instanceof DoubleSupplier.requery.meta.n) {
            P((io.requery.query.l) obj);
            return;
        }
        if (obj instanceof Supplier) {
            btu btuVar = (btu) obj;
            if (btuVar.get() instanceof DoubleSupplier.requery.meta.n) {
                P((io.requery.query.l) btuVar.get());
                return;
            }
        }
        if (obj instanceof DoubleSupplier.requery.query.ad) {
            this.dKm.cM(((io.requery.query.ad) obj).getName());
            return;
        }
        if (obj instanceof Function) {
            b((bqo) obj);
            return;
        }
        if ((obj instanceof Collection) && lVar.aGY() == ExpressionType.ROW) {
            this.dKm.aKK();
            this.dKm.L((Collection) obj);
            this.dKm.aKL();
        } else if (z) {
            if (this.dKl != null) {
                this.dKl.c(lVar, obj);
            }
            this.dKm.cM("?").aKM();
        } else if (obj instanceof CharSequence) {
            this.dKm.mD(obj.toString()).aKM();
        } else {
            this.dKm.cM(obj).aKM();
        }
    }

    @Override // def.bsa
    public void a(io.requery.query.element.i iVar) {
        LogicalOperator aIu = iVar.aIu();
        if (aIu != null) {
            switch (aIu) {
                case AND:
                    this.dKm.a(Keyword.AND);
                    break;
                case OR:
                    this.dKm.a(Keyword.OR);
                    break;
            }
        }
        io.requery.query.f<?, ?> aIt = iVar.aIt();
        boolean z = aIt.aHO() instanceof DoubleSupplier.requery.query.f;
        if (z) {
            this.dKm.aKK();
        }
        a(aIt, 0);
        if (z) {
            this.dKm.aKL().aKM();
        }
    }

    @Override // def.bsa
    public void a(Operator operator) {
        switch (operator) {
            case EQUAL:
                this.dKm.cN("=");
                break;
            case NOT_EQUAL:
                this.dKm.cN("!=");
                break;
            case LESS_THAN:
                this.dKm.cN("<");
                break;
            case LESS_THAN_OR_EQUAL:
                this.dKm.cN("<=");
                break;
            case GREATER_THAN:
                this.dKm.cN(">");
                break;
            case GREATER_THAN_OR_EQUAL:
                this.dKm.cN(">=");
                break;
            case IN:
                this.dKm.a(Keyword.IN);
                break;
            case NOT_IN:
                this.dKm.a(Keyword.NOT, Keyword.IN);
                break;
            case LIKE:
                this.dKm.a(Keyword.LIKE);
                break;
            case NOT_LIKE:
                this.dKm.a(Keyword.NOT, Keyword.LIKE);
                break;
            case BETWEEN:
                this.dKm.a(Keyword.BETWEEN);
                break;
            case IS_NULL:
                this.dKm.a(Keyword.IS, Keyword.NULL);
                break;
            case NOT_NULL:
                this.dKm.a(Keyword.IS, Keyword.NOT, Keyword.NULL);
                break;
            case AND:
                this.dKm.a(Keyword.AND);
                break;
            case OR:
                this.dKm.a(Keyword.OR);
                break;
            case NOT:
                this.dKm.a(Keyword.NOT);
                break;
        }
    }

    @Override // def.bsa
    public void a(io.requery.query.element.m<?> mVar) {
        brt brtVar = new DefaultOutput(this.dJE, mVar.aIz(), this.dKm, this.dKn, this.dKk);
        brtVar.aKZ();
        if (this.dKl != null) {
            this.dKl.a(brtVar.aKY());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* compiled from: DefaultOutput.java */
    public static class R {
        private final Map<String, String> dKu;
        private final Set<String> dKv;
        private char dKw;

        private a() {
            this.dKu = new HashMap();
            this.dKv = new HashSet();
            this.dKw = 'a';
        }

        private String mF(String str) {
            String str2 = this.dKu.get(str);
            if (str2 != null) {
                return str2;
            }
            if (this.dKw > 'z') {
                throw new IllegalStateException();
            }
            Map<String, String> map = this.dKu;
            String valueOf = String.valueOf(this.dKw);
            map.put(str, valueOf);
            this.dKw = (char) (this.dKw + 1);
            return valueOf;
        }

        void remove(String str) {
            String replaceAll = str.replaceAll("\"", "");
            if (this.dKv.contains(replaceAll)) {
                this.dKu.remove(replaceAll);
            }
        }

        void a(io.requery.sql.av avVar, String str) {
            String replaceAll = str.replaceAll("\"", "");
            avVar.cL(str).cN(mF(replaceAll));
            this.dKv.add(replaceAll);
        }

        void d(io.requery.sql.av avVar, io.requery.meta.a aVar) {
            avVar.a(mF(aVar.aGw().getName()), aVar);
        }

        void b(io.requery.sql.av avVar, io.requery.query.l lVar) {
            io.requery.query.l N = brt.N(lVar);
            if (N.aGY() == ExpressionType.ATTRIBUTE) {
                io.requery.meta.a aVar = (io.requery.meta.a) N;
                if (lVar.aGY() == ExpressionType.ALIAS) {
                    avVar.cM(mF(aVar.aGw().getName()) + "." + lVar.getName()).aKM();
                    return;
                }
                d(avVar, aVar);
                return;
            }
            avVar.cM(mF(N.getName()) + "." + lVar.getName()).aKM();
        }
    }
}
