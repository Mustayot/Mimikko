package kotlin.text;

import def.bzs;
import def.cbx;
import def.cka;

/* compiled from: Regex.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\r\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0014"}, aMD = {"Lkotlin/text/MatchGroup;", "", "value", "", "range", "Lkotlin/ranges/IntRange;", "(Ljava/lang/String;Lkotlin/ranges/IntRange;)V", "getRange", "()Lkotlin/ranges/IntRange;", "getValue", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
public final class h {

    @cka
    private final cbx dRD;

    @cka
    private final String value;

    @cka
    public static /* synthetic */ h a(h hVar, String str, cbx cbxVar, int i, Object obj) {
        if ((i & 1) != 0) {
            str = hVar.value;
        }
        if ((i & 2) != 0) {
            cbxVar = hVar.dRD;
        }
        return hVar.a(str, cbxVar);
    }

    @cka
    public final h a(@cka String str, @cka cbx cbxVar) {
        bzs.j(str, "value");
        bzs.j(cbxVar, "range");
        return new h(str, cbxVar);
    }

    @cka
    public final String aQM() {
        return this.value;
    }

    @cka
    public final cbx aQN() {
        return this.dRD;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof h)) {
            return false;
        }
        h hVar = (h) obj;
        return bzs.n(this.value, hVar.value) && bzs.n(this.dRD, hVar.dRD);
    }

    public int hashCode() {
        String str = this.value;
        int hashCode = (str != null ? str.hashCode() : 0) * 31;
        cbx cbxVar = this.dRD;
        return hashCode + (cbxVar != null ? cbxVar.hashCode() : 0);
    }

    public String toString() {
        return "MatchGroup(value=" + this.value + ", range=" + this.dRD + ")";
    }

    public h(@cka String str, @cka cbx cbxVar) {
        bzs.j(str, "value");
        bzs.j(cbxVar, "range");
        this.value = str;
        this.dRD = cbxVar;
    }

    @cka
    public final cbx aQL() {
        return this.dRD;
    }

    @cka
    public final String getValue() {
        return this.value;
    }
}
