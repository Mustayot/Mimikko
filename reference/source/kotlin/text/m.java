package kotlin.text;

import com.android.launcher3.al;
import def.bxo;
import def.bxp;
import def.bzf;
import def.bzn;
import def.bzs;
import def.bzt;
import def.car;
import def.ccq;
import def.ccr;
import def.cka;
import def.ckb;
import java.io.Serializable;
import java.util.Collections;
import java.util.EnumSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.text.n;

/* compiled from: Regex.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\"\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0004\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 ,2\u00060\u0001j\u0002`\u0002:\u0002,-B\u000f\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005B\u0017\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bB\u001d\b\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00070\n¢\u0006\u0002\u0010\u000bB\u000f\b\u0001\u0012\u0006\u0010\f\u001a\u00020\r¢\u0006\u0002\u0010\u000eJ\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017J\u001a\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u0016\u001a\u00020\u00172\b\b\u0002\u0010\u001a\u001a\u00020\u001bJ\u001e\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00190\u001d2\u0006\u0010\u0016\u001a\u00020\u00172\b\b\u0002\u0010\u001a\u001a\u00020\u001bJ\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u0016\u001a\u00020\u0017J\u0011\u0010\u001f\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0086\u0004J\"\u0010 \u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u00172\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\u0019\u0012\u0004\u0012\u00020\u00170\"J\u0016\u0010 \u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010#\u001a\u00020\u0004J\u0016\u0010$\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010#\u001a\u00020\u0004J\u001e\u0010%\u001a\b\u0012\u0004\u0012\u00020\u00040&2\u0006\u0010\u0016\u001a\u00020\u00172\b\b\u0002\u0010'\u001a\u00020\u001bJ\u0006\u0010(\u001a\u00020\rJ\b\u0010)\u001a\u00020\u0004H\u0016J\b\u0010*\u001a\u00020+H\u0002R\u0016\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00070\n8F¢\u0006\u0006\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0003\u001a\u00020\u00048F¢\u0006\u0006\u001a\u0004\b\u0012\u0010\u0013¨\u0006."}, aMD = {"Lkotlin/text/Regex;", "Ljava/io/Serializable;", "Lkotlin/io/Serializable;", "pattern", "", "(Ljava/lang/String;)V", "option", "Lkotlin/text/RegexOption;", "(Ljava/lang/String;Lkotlin/text/RegexOption;)V", al.d.EK, "", "(Ljava/lang/String;Ljava/util/Set;)V", "nativePattern", "Ljava/util/regex/Pattern;", "(Ljava/util/regex/Pattern;)V", "_options", "getOptions", "()Ljava/util/Set;", "getPattern", "()Ljava/lang/String;", "containsMatchIn", "", "input", "", "find", "Lkotlin/text/MatchResult;", "startIndex", "", "findAll", "Lkotlin/sequences/Sequence;", "matchEntire", "matches", "replace", "transform", "Lkotlin/Function1;", "replacement", "replaceFirst", "split", "", "limit", "toPattern", "toString", "writeReplace", "", "Companion", "Serialized", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
public final class m implements Serializable {
    public static final a Companion = new a(null);
    private Set<? extends RegexOption> _options;
    private final Pattern nativePattern;

    @kotlin.aa
    public m(@cka Pattern pattern) {
        bzs.j(pattern, "nativePattern");
        this.nativePattern = pattern;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public m(@cka String str) {
        this(r2);
        bzs.j(str, "pattern");
        Pattern compile = Pattern.compile(str);
        bzs.f(compile, "Pattern.compile(pattern)");
    }

    /* JADX WARN: Illegal instructions before constructor call */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public m(@cka String str, @cka RegexOption regexOption) {
        this(r2);
        bzs.j(str, "pattern");
        bzs.j(regexOption, "option");
        Pattern compile = Pattern.compile(str, Companion.sc(regexOption.getValue()));
        bzs.f(compile, "Pattern.compile(pattern,…nicodeCase(option.value))");
    }

    /* JADX WARN: Illegal instructions before constructor call */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public m(@cka String str, @cka Set<? extends RegexOption> set) {
        this(r2);
        int aK;
        bzs.j(str, "pattern");
        bzs.j(set, al.d.EK);
        a aVar = Companion;
        aK = n.aK(set);
        Pattern compile = Pattern.compile(str, aVar.sc(aK));
        bzs.f(compile, "Pattern.compile(pattern,…odeCase(options.toInt()))");
    }

    @cka
    public final String getPattern() {
        String pattern = this.nativePattern.pattern();
        bzs.f(pattern, "nativePattern.pattern()");
        return pattern;
    }

    @cka
    public final Set<RegexOption> getOptions() {
        Set set = this._options;
        if (set != null) {
            return set;
        }
        int flags = this.nativePattern.flags();
        EnumSet allOf = EnumSet.allOf(RegexOption.class);
        kotlin.collections.t.b((Iterable) allOf, (bxp) new n.a(flags));
        Set<RegexOption> unmodifiableSet = Collections.unmodifiableSet(allOf);
        bzs.f(unmodifiableSet, "Collections.unmodifiable… == it.value }\n        })");
        this._options = unmodifiableSet;
        return unmodifiableSet;
    }

    public final boolean matches(@cka CharSequence charSequence) {
        bzs.j(charSequence, "input");
        return this.nativePattern.matcher(charSequence).matches();
    }

    public final boolean containsMatchIn(@cka CharSequence charSequence) {
        bzs.j(charSequence, "input");
        return this.nativePattern.matcher(charSequence).find();
    }

    @ckb
    public static /* synthetic */ k find$default(m mVar, CharSequence charSequence, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        return mVar.find(charSequence, i);
    }

    @ckb
    public final k find(@cka CharSequence charSequence, int i) {
        k a2;
        bzs.j(charSequence, "input");
        Matcher matcher = this.nativePattern.matcher(charSequence);
        bzs.f(matcher, "nativePattern.matcher(input)");
        a2 = n.a(matcher, i, charSequence);
        return a2;
    }

    /* compiled from: Regex.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u0001H\n¢\u0006\u0002\b\u0002"}, aMD = {"<anonymous>", "Lkotlin/text/MatchResult;", "invoke"}, k = 3)
    static final class c extends bzt implements bxo<k> {
        final /* synthetic */ CharSequence $input;
        final /* synthetic */ int $startIndex;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        c(CharSequence charSequence, int i) {
            super(0);
            this.$input = charSequence;
            this.$startIndex = i;
        }

        @Override // def.bxo
        @ckb
        public final k invoke() {
            return m.this.find(this.$input, this.$startIndex);
        }
    }

    /* compiled from: Regex.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0001¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Lkotlin/text/MatchResult;", "p1", "invoke"}, k = 3)
    static final class d extends bzn implements bxp<k, k> {
        public static final d INSTANCE = new d();

        d() {
            super(1);
        }

        @Override // def.byz, kotlin.reflect.b
        public final String getName() {
            return "next";
        }

        @Override // def.byz
        public final kotlin.reflect.e getOwner() {
            return car.aG(k.class);
        }

        @Override // def.byz
        public final String getSignature() {
            return "next()Lkotlin/text/MatchResult;";
        }

        @Override // def.bxp
        @ckb
        public final k invoke(@cka k kVar) {
            bzs.j(kVar, "p1");
            return kVar.aQR();
        }
    }

    @cka
    public static /* synthetic */ ccq findAll$default(m mVar, CharSequence charSequence, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        return mVar.findAll(charSequence, i);
    }

    @cka
    public final ccq<k> findAll(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "input");
        return ccr.a(new c(charSequence, i), d.INSTANCE);
    }

    @ckb
    public final k matchEntire(@cka CharSequence charSequence) {
        k a2;
        bzs.j(charSequence, "input");
        Matcher matcher = this.nativePattern.matcher(charSequence);
        bzs.f(matcher, "nativePattern.matcher(input)");
        a2 = n.a(matcher, charSequence);
        return a2;
    }

    @cka
    public final String replace(@cka CharSequence charSequence, @cka String str) {
        bzs.j(charSequence, "input");
        bzs.j(str, "replacement");
        String replaceAll = this.nativePattern.matcher(charSequence).replaceAll(str);
        bzs.f(replaceAll, "nativePattern.matcher(in…).replaceAll(replacement)");
        return replaceAll;
    }

    @cka
    public final String replace(@cka CharSequence charSequence, @cka bxp<? super k, ? extends CharSequence> bxpVar) {
        bzs.j(charSequence, "input");
        bzs.j(bxpVar, "transform");
        int i = 0;
        k find$default = find$default(this, charSequence, 0, 2, null);
        if (find$default == null) {
            return charSequence.toString();
        }
        int length = charSequence.length();
        StringBuilder sb = new StringBuilder(length);
        do {
            if (find$default == null) {
                bzs.aPe();
            }
            sb.append(charSequence, i, find$default.aQL().aPw().intValue());
            sb.append(bxpVar.invoke(find$default));
            i = find$default.aQL().aPy().intValue() + 1;
            find$default = find$default.aQR();
            if (i >= length) {
                break;
            }
        } while (find$default != null);
        if (i < length) {
            sb.append(charSequence, i, length);
        }
        String sb2 = sb.toString();
        bzs.f(sb2, "sb.toString()");
        return sb2;
    }

    @cka
    public final String replaceFirst(@cka CharSequence charSequence, @cka String str) {
        bzs.j(charSequence, "input");
        bzs.j(str, "replacement");
        String replaceFirst = this.nativePattern.matcher(charSequence).replaceFirst(str);
        bzs.f(replaceFirst, "nativePattern.matcher(in…replaceFirst(replacement)");
        return replaceFirst;
    }

    @cka
    public static /* synthetic */ List split$default(m mVar, CharSequence charSequence, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        return mVar.split(charSequence, i);
    }

    @cka
    public final List<String> split(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "input");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Limit must be non-negative, but was " + i + '.').toString());
        }
        Pattern pattern = this.nativePattern;
        if (i == 0) {
            i = -1;
        }
        String[] split = pattern.split(charSequence, i);
        bzs.f(split, "nativePattern.split(inpu…imit == 0) -1 else limit)");
        return kotlin.collections.l.asList(split);
    }

    @cka
    public String toString() {
        String pattern = this.nativePattern.toString();
        bzs.f(pattern, "nativePattern.toString()");
        return pattern;
    }

    @cka
    public final Pattern toPattern() {
        return this.nativePattern;
    }

    private final Object writeReplace() {
        String pattern = this.nativePattern.pattern();
        bzs.f(pattern, "nativePattern.pattern()");
        return new b(pattern, this.nativePattern.flags());
    }

    /* compiled from: Regex.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0010\u0000\n\u0002\b\u0002\b\u0002\u0018\u0000 \u000e2\u00060\u0001j\u0002`\u0002:\u0001\u000eB\u0015\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\b\u0010\f\u001a\u00020\rH\u0002R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u000f"}, aMD = {"Lkotlin/text/Regex$Serialized;", "Ljava/io/Serializable;", "Lkotlin/io/Serializable;", "pattern", "", "flags", "", "(Ljava/lang/String;I)V", "getFlags", "()I", "getPattern", "()Ljava/lang/String;", "readResolve", "", "Companion", "kotlin-stdlib"}, k = 1)
    private static final class b implements Serializable {
        public static final a Companion = new a(null);
        private static final long serialVersionUID = 0;
        private final int flags;

        @cka
        private final String pattern;

        /* compiled from: Regex.kt */
        @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lkotlin/text/Regex$Serialized$Companion;", "", "()V", "serialVersionUID", "", "kotlin-stdlib"}, k = 1)
        public static final class a {
            private a() {
            }

            public /* synthetic */ a(bzf bzfVar) {
                this();
            }
        }

        public b(@cka String str, int i) {
            bzs.j(str, "pattern");
            this.pattern = str;
            this.flags = i;
        }

        public final int getFlags() {
            return this.flags;
        }

        @cka
        public final String getPattern() {
            return this.pattern;
        }

        private final Object readResolve() {
            Pattern compile = Pattern.compile(this.pattern, this.flags);
            bzs.f(compile, "Pattern.compile(pattern, flags)");
            return new m(compile);
        }
    }

    /* compiled from: Regex.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004H\u0002J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0007J\u000e\u0010\t\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0007J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\b\u001a\u00020\u0007¨\u0006\f"}, aMD = {"Lkotlin/text/Regex$Companion;", "", "()V", "ensureUnicodeCase", "", "flags", "escape", "", "literal", "escapeReplacement", "fromLiteral", "Lkotlin/text/Regex;", "kotlin-stdlib"}, k = 1)
    public static final class a {
        /* JADX INFO: Access modifiers changed from: private */
        public final int sc(int i) {
            return (i & 2) != 0 ? i | 64 : i;
        }

        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }

        @cka
        public final m no(@cka String str) {
            bzs.j(str, "literal");
            return new m(str, RegexOption.LITERAL);
        }

        @cka
        public final String np(@cka String str) {
            bzs.j(str, "literal");
            String quote = Pattern.quote(str);
            bzs.f(quote, "Pattern.quote(literal)");
            return quote;
        }

        @cka
        public final String nq(@cka String str) {
            bzs.j(str, "literal");
            String quoteReplacement = Matcher.quoteReplacement(str);
            bzs.f(quoteReplacement, "Matcher.quoteReplacement(literal)");
            return quoteReplacement;
        }
    }
}
