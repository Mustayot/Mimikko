package kotlin.reflect;

import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import kotlin.ad;
import kotlin.s;

/* compiled from: KType.kt */
@ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0087\b\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u0019\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J!\u0010\r\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0016"}, aMD = {"Lkotlin/reflect/KTypeProjection;", "", "variance", "Lkotlin/reflect/KVariance;", "type", "Lkotlin/reflect/KType;", "(Lkotlin/reflect/KVariance;Lkotlin/reflect/KType;)V", "getType", "()Lkotlin/reflect/KType;", "getVariance", "()Lkotlin/reflect/KVariance;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "Companion", "kotlin-runtime"}, k = 1)
/* loaded from: classes2.dex */
public final class q {

    @ckb
    private final KVariance dQr;

    @ckb
    private final o dQs;
    public static final a dQu = new a(null);

    @cka
    private static final q dQt = new q(null, null);

    @cka
    public static /* synthetic */ q a(q qVar, KVariance kVariance, o oVar, int i, Object obj) {
        if ((i & 1) != 0) {
            kVariance = qVar.dQr;
        }
        if ((i & 2) != 0) {
            oVar = qVar.dQs;
        }
        return qVar.a(kVariance, oVar);
    }

    @cka
    public final q a(@ckb KVariance kVariance, @ckb o oVar) {
        return new q(kVariance, oVar);
    }

    @ckb
    public final KVariance aQo() {
        return this.dQr;
    }

    @ckb
    public final o aQp() {
        return this.dQs;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof q)) {
            return false;
        }
        q qVar = (q) obj;
        return bzs.n(this.dQr, qVar.dQr) && bzs.n(this.dQs, qVar.dQs);
    }

    public int hashCode() {
        KVariance kVariance = this.dQr;
        int hashCode = (kVariance != null ? kVariance.hashCode() : 0) * 31;
        o oVar = this.dQs;
        return hashCode + (oVar != null ? oVar.hashCode() : 0);
    }

    public String toString() {
        return "KTypeProjection(variance=" + this.dQr + ", type=" + this.dQs + ")";
    }

    public q(@ckb KVariance kVariance, @ckb o oVar) {
        this.dQr = kVariance;
        this.dQs = oVar;
    }

    @ckb
    public final KVariance aQl() {
        return this.dQr;
    }

    @ckb
    public final o aPX() {
        return this.dQs;
    }

    /* compiled from: KType.kt */
    @s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0007\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\tJ\u000e\u0010\n\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\tJ\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\tR\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\f"}, aMD = {"Lkotlin/reflect/KTypeProjection$Companion;", "", "()V", "STAR", "Lkotlin/reflect/KTypeProjection;", "getSTAR", "()Lkotlin/reflect/KTypeProjection;", "contravariant", "type", "Lkotlin/reflect/KType;", "covariant", "invariant", "kotlin-runtime"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final q aQq() {
            return q.dQt;
        }

        @cka
        public final q a(@cka o oVar) {
            bzs.j(oVar, "type");
            return new q(KVariance.INVARIANT, oVar);
        }

        @cka
        public final q b(@cka o oVar) {
            bzs.j(oVar, "type");
            return new q(KVariance.IN, oVar);
        }

        @cka
        public final q c(@cka o oVar) {
            bzs.j(oVar, "type");
            return new q(KVariance.OUT, oVar);
        }
    }
}
