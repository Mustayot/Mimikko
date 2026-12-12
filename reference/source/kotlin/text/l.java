package kotlin.text;

import def.bxp;
import def.bzs;
import def.bzt;
import def.cbx;
import def.ccr;
import def.cka;
import def.ckb;
import java.util.Iterator;
import java.util.List;
import java.util.regex.MatchResult;
import java.util.regex.Matcher;
import kotlin.text.k;

/* compiled from: Regex.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\r\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\n\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u0016R\u001a\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\n\u0010\u000bR\u0016\u0010\f\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u00020\u000eX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0014\u001a\u00020\u00158VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\t8VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u001a¨\u0006\u001c"}, aMD = {"Lkotlin/text/MatcherMatchResult;", "Lkotlin/text/MatchResult;", "matcher", "Ljava/util/regex/Matcher;", "input", "", "(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)V", "groupValues", "", "", "getGroupValues", "()Ljava/util/List;", "groupValues_", "groups", "Lkotlin/text/MatchGroupCollection;", "getGroups", "()Lkotlin/text/MatchGroupCollection;", "matchResult", "Ljava/util/regex/MatchResult;", "kotlin.jvm.PlatformType", "range", "Lkotlin/ranges/IntRange;", "getRange", "()Lkotlin/ranges/IntRange;", "value", "getValue", "()Ljava/lang/String;", "next", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
final class l implements k {
    private final MatchResult dRF;

    @cka
    private final i dRG;
    private List<String> dRH;
    private final Matcher dRI;
    private final CharSequence dRw;

    public l(@cka Matcher matcher, @cka CharSequence charSequence) {
        bzs.j(matcher, "matcher");
        bzs.j(charSequence, "input");
        this.dRI = matcher;
        this.dRw = charSequence;
        this.dRF = this.dRI.toMatchResult();
        this.dRG = new b();
    }

    @Override // kotlin.text.k
    @cka
    public k.b aQQ() {
        return k.a.a(this);
    }

    @Override // kotlin.text.k
    @cka
    public cbx aQL() {
        cbx a2;
        MatchResult matchResult = this.dRF;
        bzs.f(matchResult, "matchResult");
        a2 = n.a(matchResult);
        return a2;
    }

    /* compiled from: Regex.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010(\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u00012\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0002B\u0005¢\u0006\u0002\u0010\u0004J\u0013\u0010\t\u001a\u0004\u0018\u00010\u00032\u0006\u0010\n\u001a\u00020\u0006H\u0096\u0002J\u0013\u0010\t\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u000b\u001a\u00020\fH\u0096\u0002J\b\u0010\r\u001a\u00020\u000eH\u0016J\u0011\u0010\u000f\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0010H\u0096\u0002R\u0014\u0010\u0005\u001a\u00020\u00068VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0007\u0010\b¨\u0006\u0011"}, aMD = {"kotlin/text/MatcherMatchResult$groups$1", "Lkotlin/text/MatchNamedGroupCollection;", "Lkotlin/collections/AbstractCollection;", "Lkotlin/text/MatchGroup;", "(Lkotlin/text/MatcherMatchResult;)V", "size", "", "getSize", "()I", "get", "index", "name", "", "isEmpty", "", "iterator", "", "kotlin-stdlib"}, k = 1)
    public static final class b extends kotlin.collections.a<h> implements j {
        @Override // kotlin.collections.a, java.util.Collection
        public boolean isEmpty() {
            return false;
        }

        /* compiled from: Regex.kt */
        @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "Lkotlin/text/MatchGroup;", "it", "", "invoke"}, k = 3)
        static final class a extends bzt implements bxp<Integer, h> {
            a() {
                super(1);
            }

            @Override // def.bxp
            public /* synthetic */ h invoke(Integer num) {
                return invoke(num.intValue());
            }

            @ckb
            public final h invoke(int i) {
                return b.this.sb(i);
            }
        }

        b() {
        }

        public boolean a(h hVar) {
            return super.contains(hVar);
        }

        @Override // kotlin.collections.a, java.util.Collection
        public final boolean contains(Object obj) {
            if (obj != null ? obj instanceof h : true) {
                return a((h) obj);
            }
            return false;
        }

        @Override // kotlin.collections.a
        public int getSize() {
            return l.this.dRF.groupCount() + 1;
        }

        @Override // kotlin.collections.a, java.util.Collection, java.lang.Iterable
        @cka
        public Iterator<h> iterator() {
            return ccr.w(kotlin.collections.t.aw(kotlin.collections.t.p(this)), new a()).iterator();
        }

        @Override // kotlin.text.i
        @ckb
        public h sb(int i) {
            cbx a2;
            MatchResult matchResult = l.this.dRF;
            bzs.f(matchResult, "matchResult");
            a2 = n.a(matchResult, i);
            if (a2.aPw().intValue() < 0) {
                return null;
            }
            String group = l.this.dRF.group(i);
            bzs.f(group, "matchResult.group(index)");
            return new h(group, a2);
        }

        @Override // kotlin.text.j
        @ckb
        public h nn(@cka String str) {
            bzs.j(str, "name");
            kotlin.internal.k kVar = kotlin.internal.l.dOG;
            MatchResult matchResult = l.this.dRF;
            bzs.f(matchResult, "matchResult");
            return kVar.a(matchResult, str);
        }
    }

    @Override // kotlin.text.k
    @cka
    public String getValue() {
        String group = this.dRF.group();
        bzs.f(group, "matchResult.group()");
        return group;
    }

    @Override // kotlin.text.k
    @cka
    public i aQO() {
        return this.dRG;
    }

    /* compiled from: Regex.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0003J\u0011\u0010\b\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\u0005H\u0096\u0002R\u0014\u0010\u0004\u001a\u00020\u00058VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\u0006\u0010\u0007¨\u0006\n"}, aMD = {"kotlin/text/MatcherMatchResult$groupValues$1", "Lkotlin/collections/AbstractList;", "", "(Lkotlin/text/MatcherMatchResult;)V", "size", "", "getSize", "()I", "get", "index", "kotlin-stdlib"}, k = 1)
    public static final class a extends kotlin.collections.d<String> {
        a() {
        }

        @Override // kotlin.collections.a, java.util.Collection
        public final /* bridge */ boolean contains(Object obj) {
            if (obj instanceof String) {
                return contains((String) obj);
            }
            return false;
        }

        public /* bridge */ boolean contains(String str) {
            return super.contains((Object) str);
        }

        @Override // kotlin.collections.d, java.util.List
        public final /* bridge */ int indexOf(Object obj) {
            if (obj instanceof String) {
                return indexOf((String) obj);
            }
            return -1;
        }

        public /* bridge */ int indexOf(String str) {
            return super.indexOf((Object) str);
        }

        @Override // kotlin.collections.d, java.util.List
        public final /* bridge */ int lastIndexOf(Object obj) {
            if (obj instanceof String) {
                return lastIndexOf((String) obj);
            }
            return -1;
        }

        public /* bridge */ int lastIndexOf(String str) {
            return super.lastIndexOf((Object) str);
        }

        @Override // kotlin.collections.d, kotlin.collections.a
        public int getSize() {
            return l.this.dRF.groupCount() + 1;
        }

        @Override // kotlin.collections.d, java.util.List
        @cka
        /* renamed from: jl, reason: merged with bridge method [inline-methods] */
        public String get(int i) {
            String group = l.this.dRF.group(i);
            return group != null ? group : "";
        }
    }

    @Override // kotlin.text.k
    @cka
    public List<String> aQP() {
        if (this.dRH == null) {
            this.dRH = new a();
        }
        List<String> list = this.dRH;
        if (list == null) {
            bzs.aPe();
        }
        return list;
    }

    @Override // kotlin.text.k
    @ckb
    public k aQR() {
        k a2;
        int end = this.dRF.end() + (this.dRF.end() == this.dRF.start() ? 1 : 0);
        if (end > this.dRw.length()) {
            return null;
        }
        a2 = n.a(this.dRI, end, this.dRw);
        return a2;
    }
}
