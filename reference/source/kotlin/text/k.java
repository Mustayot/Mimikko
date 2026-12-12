package kotlin.text;

import def.bzs;
import def.cbx;
import def.cka;
import def.ckb;
import java.util.List;

/* compiled from: MatchResult.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\b\bf\u0018\u00002\u00020\u0001:\u0001\u0017J\n\u0010\u0016\u001a\u0004\u0018\u00010\u0000H&R\u0014\u0010\u0002\u001a\u00020\u00038VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005R\u0018\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\b0\u0007X¦\u0004¢\u0006\u0006\u001a\u0004\b\t\u0010\nR\u0012\u0010\u000b\u001a\u00020\fX¦\u0004¢\u0006\u0006\u001a\u0004\b\r\u0010\u000eR\u0012\u0010\u000f\u001a\u00020\u0010X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u0012R\u0012\u0010\u0013\u001a\u00020\bX¦\u0004¢\u0006\u0006\u001a\u0004\b\u0014\u0010\u0015¨\u0006\u0018"}, aMD = {"Lkotlin/text/MatchResult;", "", "destructured", "Lkotlin/text/MatchResult$Destructured;", "getDestructured", "()Lkotlin/text/MatchResult$Destructured;", "groupValues", "", "", "getGroupValues", "()Ljava/util/List;", "groups", "Lkotlin/text/MatchGroupCollection;", "getGroups", "()Lkotlin/text/MatchGroupCollection;", "range", "Lkotlin/ranges/IntRange;", "getRange", "()Lkotlin/ranges/IntRange;", "value", "getValue", "()Ljava/lang/String;", "next", "Destructured", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
public interface k {
    @cka
    cbx aQL();

    @cka
    i aQO();

    @cka
    List<String> aQP();

    @cka
    b aQQ();

    @ckb
    k aQR();

    @cka
    String getValue();

    /* compiled from: MatchResult.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
    public static final class a {
        @cka
        public static b a(k kVar) {
            return new b(kVar);
        }
    }

    /* compiled from: MatchResult.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010 \n\u0000\u0018\u00002\u00020\u0001B\u000f\b\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\bH\u0087\nJ\t\u0010\t\u001a\u00020\bH\u0087\nJ\t\u0010\n\u001a\u00020\bH\u0087\nJ\t\u0010\u000b\u001a\u00020\bH\u0087\nJ\t\u0010\f\u001a\u00020\bH\u0087\nJ\t\u0010\r\u001a\u00020\bH\u0087\nJ\t\u0010\u000e\u001a\u00020\bH\u0087\nJ\t\u0010\u000f\u001a\u00020\bH\u0087\nJ\t\u0010\u0010\u001a\u00020\bH\u0087\nJ\t\u0010\u0011\u001a\u00020\bH\u0087\nJ\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\b0\u0013R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0014"}, aMD = {"Lkotlin/text/MatchResult$Destructured;", "", "match", "Lkotlin/text/MatchResult;", "(Lkotlin/text/MatchResult;)V", "getMatch", "()Lkotlin/text/MatchResult;", "component1", "", "component10", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "toList", "", "kotlin-stdlib"}, k = 1)
    public static final class b {

        @cka
        private final k dRE;

        public b(@cka k kVar) {
            bzs.j(kVar, "match");
            this.dRE = kVar;
        }

        @cka
        public final k aRb() {
            return this.dRE;
        }

        @kotlin.internal.f
        private final String aQM() {
            return aRb().aQP().get(1);
        }

        @kotlin.internal.f
        private final String aQS() {
            return aRb().aQP().get(2);
        }

        @kotlin.internal.f
        private final String aQT() {
            return aRb().aQP().get(3);
        }

        @kotlin.internal.f
        private final String aQU() {
            return aRb().aQP().get(4);
        }

        @kotlin.internal.f
        private final String aQV() {
            return aRb().aQP().get(5);
        }

        @kotlin.internal.f
        private final String aQW() {
            return aRb().aQP().get(6);
        }

        @kotlin.internal.f
        private final String aQX() {
            return aRb().aQP().get(7);
        }

        @kotlin.internal.f
        private final String aQY() {
            return aRb().aQP().get(8);
        }

        @kotlin.internal.f
        private final String aQZ() {
            return aRb().aQP().get(9);
        }

        @kotlin.internal.f
        private final String aRa() {
            return aRb().aQP().get(10);
        }

        @cka
        public final List<String> ve() {
            return this.dRE.aQP().subList(1, this.dRE.aQP().size());
        }
    }
}
