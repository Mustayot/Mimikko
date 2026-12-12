package kotlin.text;

import def.bzs;
import def.caw;
import def.ccr;
import def.cka;
import def.ckb;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;
import kotlin.an;
import kotlin.collections.al;

/* JADX INFO: Access modifiers changed from: package-private */
/* compiled from: StringsJVM.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000x\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0019\n\u0000\n\u0002\u0010\u0015\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\r\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u0000\n\u0002\b\b\n\u0002\u0010\f\n\u0002\b\u0011\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\u001a\u0011\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u0007\u001a\u00020\bH\u0087\b\u001a\u0011\u0010\u0006\u001a\u00020\u00022\u0006\u0010\t\u001a\u00020\nH\u0087\b\u001a\u0011\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\fH\u0087\b\u001a\u0019\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0087\b\u001a!\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0010H\u0087\b\u001a)\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\u000eH\u0087\b\u001a\u0011\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u0013H\u0087\b\u001a!\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0010H\u0087\b\u001a!\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0010H\u0087\b\u001a\n\u0010\u0016\u001a\u00020\u0002*\u00020\u0002\u001a\u0015\u0010\u0017\u001a\u00020\u0010*\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0010H\u0087\b\u001a\u0015\u0010\u0019\u001a\u00020\u0010*\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0010H\u0087\b\u001a\u001d\u0010\u001a\u001a\u00020\u0010*\u00020\u00022\u0006\u0010\u001b\u001a\u00020\u00102\u0006\u0010\u001c\u001a\u00020\u0010H\u0087\b\u001a\u001c\u0010\u001d\u001a\u00020\u0010*\u00020\u00022\u0006\u0010\u001e\u001a\u00020\u00022\b\b\u0002\u0010\u001f\u001a\u00020 \u001a\u0015\u0010!\u001a\u00020 *\u00020\u00022\u0006\u0010\t\u001a\u00020\bH\u0087\b\u001a\u0015\u0010!\u001a\u00020 *\u00020\u00022\u0006\u0010\"\u001a\u00020#H\u0087\b\u001a\n\u0010$\u001a\u00020\u0002*\u00020\u0002\u001a\u001c\u0010%\u001a\u00020 *\u00020\u00022\u0006\u0010&\u001a\u00020\u00022\b\b\u0002\u0010\u001f\u001a\u00020 \u001a \u0010'\u001a\u00020 *\u0004\u0018\u00010\u00022\b\u0010\u001e\u001a\u0004\u0018\u00010\u00022\b\b\u0002\u0010\u001f\u001a\u00020 \u001a2\u0010(\u001a\u00020\u0002*\u00020\u00022\u0006\u0010)\u001a\u00020*2\u0016\u0010+\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010-0,\"\u0004\u0018\u00010-H\u0087\b¢\u0006\u0002\u0010.\u001a*\u0010(\u001a\u00020\u0002*\u00020\u00022\u0016\u0010+\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010-0,\"\u0004\u0018\u00010-H\u0087\b¢\u0006\u0002\u0010/\u001a:\u0010(\u001a\u00020\u0002*\u00020\u00032\u0006\u0010)\u001a\u00020*2\u0006\u0010(\u001a\u00020\u00022\u0016\u0010+\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010-0,\"\u0004\u0018\u00010-H\u0087\b¢\u0006\u0002\u00100\u001a2\u0010(\u001a\u00020\u0002*\u00020\u00032\u0006\u0010(\u001a\u00020\u00022\u0016\u0010+\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010-0,\"\u0004\u0018\u00010-H\u0087\b¢\u0006\u0002\u00101\u001a\r\u00102\u001a\u00020\u0002*\u00020\u0002H\u0087\b\u001a\n\u00103\u001a\u00020 *\u00020#\u001a\u001d\u00104\u001a\u00020\u0010*\u00020\u00022\u0006\u00105\u001a\u0002062\u0006\u00107\u001a\u00020\u0010H\u0081\b\u001a\u001d\u00104\u001a\u00020\u0010*\u00020\u00022\u0006\u00108\u001a\u00020\u00022\u0006\u00107\u001a\u00020\u0010H\u0081\b\u001a\u001d\u00109\u001a\u00020\u0010*\u00020\u00022\u0006\u00105\u001a\u0002062\u0006\u00107\u001a\u00020\u0010H\u0081\b\u001a\u001d\u00109\u001a\u00020\u0010*\u00020\u00022\u0006\u00108\u001a\u00020\u00022\u0006\u00107\u001a\u00020\u0010H\u0081\b\u001a\u001d\u0010:\u001a\u00020\u0010*\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u00102\u0006\u0010;\u001a\u00020\u0010H\u0087\b\u001a4\u0010<\u001a\u00020 *\u00020#2\u0006\u0010=\u001a\u00020\u00102\u0006\u0010\u001e\u001a\u00020#2\u0006\u0010>\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\b\b\u0002\u0010\u001f\u001a\u00020 \u001a4\u0010<\u001a\u00020 *\u00020\u00022\u0006\u0010=\u001a\u00020\u00102\u0006\u0010\u001e\u001a\u00020\u00022\u0006\u0010>\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\b\b\u0002\u0010\u001f\u001a\u00020 \u001a\u0012\u0010?\u001a\u00020\u0002*\u00020#2\u0006\u0010@\u001a\u00020\u0010\u001a$\u0010A\u001a\u00020\u0002*\u00020\u00022\u0006\u0010B\u001a\u0002062\u0006\u0010C\u001a\u0002062\b\b\u0002\u0010\u001f\u001a\u00020 \u001a$\u0010A\u001a\u00020\u0002*\u00020\u00022\u0006\u0010D\u001a\u00020\u00022\u0006\u0010E\u001a\u00020\u00022\b\b\u0002\u0010\u001f\u001a\u00020 \u001a$\u0010F\u001a\u00020\u0002*\u00020\u00022\u0006\u0010B\u001a\u0002062\u0006\u0010C\u001a\u0002062\b\b\u0002\u0010\u001f\u001a\u00020 \u001a$\u0010F\u001a\u00020\u0002*\u00020\u00022\u0006\u0010D\u001a\u00020\u00022\u0006\u0010E\u001a\u00020\u00022\b\b\u0002\u0010\u001f\u001a\u00020 \u001a\"\u0010G\u001a\b\u0012\u0004\u0012\u00020\u00020H*\u00020#2\u0006\u0010I\u001a\u00020J2\b\b\u0002\u0010K\u001a\u00020\u0010\u001a\u001c\u0010L\u001a\u00020 *\u00020\u00022\u0006\u0010M\u001a\u00020\u00022\b\b\u0002\u0010\u001f\u001a\u00020 \u001a$\u0010L\u001a\u00020 *\u00020\u00022\u0006\u0010M\u001a\u00020\u00022\u0006\u0010N\u001a\u00020\u00102\b\b\u0002\u0010\u001f\u001a\u00020 \u001a\u0015\u0010O\u001a\u00020\u0002*\u00020\u00022\u0006\u0010N\u001a\u00020\u0010H\u0087\b\u001a\u001d\u0010O\u001a\u00020\u0002*\u00020\u00022\u0006\u0010N\u001a\u00020\u00102\u0006\u0010\u001c\u001a\u00020\u0010H\u0087\b\u001a\u0017\u0010P\u001a\u00020\f*\u00020\u00022\b\b\u0002\u0010\r\u001a\u00020\u000eH\u0087\b\u001a\r\u0010Q\u001a\u00020\u0013*\u00020\u0002H\u0087\b\u001a3\u0010Q\u001a\u00020\u0013*\u00020\u00022\u0006\u0010R\u001a\u00020\u00132\b\b\u0002\u0010S\u001a\u00020\u00102\b\b\u0002\u0010N\u001a\u00020\u00102\b\b\u0002\u0010\u001c\u001a\u00020\u0010H\u0087\b\u001a\r\u0010T\u001a\u00020\u0002*\u00020\u0002H\u0087\b\u001a\u0015\u0010T\u001a\u00020\u0002*\u00020\u00022\u0006\u0010)\u001a\u00020*H\u0087\b\u001a\u0017\u0010U\u001a\u00020J*\u00020\u00022\b\b\u0002\u0010V\u001a\u00020\u0010H\u0087\b\u001a\r\u0010W\u001a\u00020\u0002*\u00020\u0002H\u0087\b\u001a\u0015\u0010W\u001a\u00020\u0002*\u00020\u00022\u0006\u0010)\u001a\u00020*H\u0087\b\"\u001b\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005¨\u0006X"}, aMD = {"CASE_INSENSITIVE_ORDER", "Ljava/util/Comparator;", "", "Lkotlin/String$Companion;", "getCASE_INSENSITIVE_ORDER", "(Lkotlin/jvm/internal/StringCompanionObject;)Ljava/util/Comparator;", "String", "stringBuffer", "Ljava/lang/StringBuffer;", "stringBuilder", "Ljava/lang/StringBuilder;", "bytes", "", "charset", "Ljava/nio/charset/Charset;", "offset", "", "length", "chars", "", "codePoints", "", "capitalize", "codePointAt", "index", "codePointBefore", "codePointCount", "beginIndex", "endIndex", "compareTo", "other", "ignoreCase", "", "contentEquals", "charSequence", "", "decapitalize", "endsWith", "suffix", "equals", "format", "locale", "Ljava/util/Locale;", "args", "", "", "(Ljava/lang/String;Ljava/util/Locale;[Ljava/lang/Object;)Ljava/lang/String;", "(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;", "(Lkotlin/jvm/internal/StringCompanionObject;Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;", "(Lkotlin/jvm/internal/StringCompanionObject;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;", "intern", "isBlank", "nativeIndexOf", "ch", "", "fromIndex", "str", "nativeLastIndexOf", "offsetByCodePoints", "codePointOffset", "regionMatches", "thisOffset", "otherOffset", "repeat", "n", "replace", "oldChar", "newChar", "oldValue", "newValue", "replaceFirst", "split", "", "regex", "Ljava/util/regex/Pattern;", "limit", "startsWith", "prefix", "startIndex", "substring", "toByteArray", "toCharArray", "destination", "destinationOffset", "toLowerCase", "toPattern", "flags", "toUpperCase", "kotlin-stdlib"}, aME = "kotlin/text/StringsKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
public class v extends u {
    @kotlin.internal.f
    private static final int a(@cka String str, char c, int i) {
        if (str != null) {
            return str.indexOf(c, i);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @kotlin.internal.f
    private static final int d(@cka String str, String str2, int i) {
        if (str != null) {
            return str.indexOf(str2, i);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @kotlin.internal.f
    private static final int b(@cka String str, char c, int i) {
        if (str != null) {
            return str.lastIndexOf(c, i);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @kotlin.internal.f
    private static final int e(@cka String str, String str2, int i) {
        if (str != null) {
            return str.lastIndexOf(str2, i);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    public static /* synthetic */ boolean a(String str, String str2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.g(str, str2, z);
    }

    public static final boolean g(@ckb String str, @ckb String str2, boolean z) {
        if (str == null) {
            return str2 == null;
        }
        if (!z) {
            return str.equals(str2);
        }
        return str.equalsIgnoreCase(str2);
    }

    @cka
    public static /* synthetic */ String a(String str, char c, char c2, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        return p.a(str, c, c2, z);
    }

    @cka
    public static final String a(@cka String str, char c, char c2, boolean z) {
        bzs.j(str, "$receiver");
        if (!z) {
            String replace = str.replace(c, c2);
            bzs.f(replace, "(this as java.lang.Strin…replace(oldChar, newChar)");
            return replace;
        }
        return ccr.a(p.a(str, new char[]{c}, z, 0, 4, (Object) null), String.valueOf(c2), null, null, 0, null, null, 62, null);
    }

    @cka
    public static /* synthetic */ String a(String str, String str2, String str3, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        return p.b(str, str2, str3, z);
    }

    @cka
    public static final String b(@cka String str, @cka String str2, @cka String str3, boolean z) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "oldValue");
        bzs.j(str3, "newValue");
        return ccr.a(p.a(str, new String[]{str2}, z, 0, 4, (Object) null), str3, null, null, 0, null, null, 62, null);
    }

    @cka
    public static /* synthetic */ String b(String str, char c, char c2, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        return p.b(str, c, c2, z);
    }

    @cka
    public static final String b(@cka String str, char c, char c2, boolean z) {
        bzs.j(str, "$receiver");
        String str2 = str;
        int a = p.a((CharSequence) str2, c, 0, z, 2, (Object) null);
        return a < 0 ? str : p.a((CharSequence) str2, a, a + 1, (CharSequence) String.valueOf(c2)).toString();
    }

    @cka
    public static /* synthetic */ String b(String str, String str2, String str3, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        return p.c(str, str2, str3, z);
    }

    @cka
    public static final String c(@cka String str, @cka String str2, @cka String str3, boolean z) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "oldValue");
        bzs.j(str3, "newValue");
        String str4 = str;
        int a = p.a((CharSequence) str4, str2, 0, z, 2, (Object) null);
        return a < 0 ? str : p.a((CharSequence) str4, a, str2.length() + a, (CharSequence) str3).toString();
    }

    @kotlin.internal.f
    private static final String toUpperCase(@cka String str) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String upperCase = str.toUpperCase();
        bzs.f(upperCase, "(this as java.lang.String).toUpperCase()");
        return upperCase;
    }

    @kotlin.internal.f
    private static final String toLowerCase(@cka String str) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String lowerCase = str.toLowerCase();
        bzs.f(lowerCase, "(this as java.lang.String).toLowerCase()");
        return lowerCase;
    }

    @kotlin.internal.f
    private static final char[] nM(@cka String str) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        char[] charArray = str.toCharArray();
        bzs.f(charArray, "(this as java.lang.String).toCharArray()");
        return charArray;
    }

    @kotlin.internal.f
    static /* synthetic */ char[] a(String str, char[] cArr, int i, int i2, int i3, int i4, Object obj) {
        if ((i4 & 2) != 0) {
            i = 0;
        }
        if ((i4 & 4) != 0) {
            i2 = 0;
        }
        if ((i4 & 8) != 0) {
            i3 = str.length();
        }
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        str.getChars(i2, i3, cArr, i);
        return cArr;
    }

    @kotlin.internal.f
    private static final char[] a(@cka String str, char[] cArr, int i, int i2, int i3) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        str.getChars(i2, i3, cArr, i);
        return cArr;
    }

    @kotlin.internal.f
    private static final String format(@cka String str, Object... objArr) {
        String format = String.format(str, Arrays.copyOf(objArr, objArr.length));
        bzs.f(format, "java.lang.String.format(this, *args)");
        return format;
    }

    @kotlin.internal.f
    private static final String a(@cka caw cawVar, String str, Object... objArr) {
        String format = String.format(str, Arrays.copyOf(objArr, objArr.length));
        bzs.f(format, "java.lang.String.format(format, *args)");
        return format;
    }

    @kotlin.internal.f
    private static final String a(@cka String str, Locale locale, Object... objArr) {
        String format = String.format(locale, str, Arrays.copyOf(objArr, objArr.length));
        bzs.f(format, "java.lang.String.format(locale, this, *args)");
        return format;
    }

    @kotlin.internal.f
    private static final String a(@cka caw cawVar, Locale locale, String str, Object... objArr) {
        String format = String.format(locale, str, Arrays.copyOf(objArr, objArr.length));
        bzs.f(format, "java.lang.String.format(locale, format, *args)");
        return format;
    }

    @cka
    public static /* synthetic */ List a(CharSequence charSequence, Pattern pattern, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 0;
        }
        return p.a(charSequence, pattern, i);
    }

    @cka
    public static final List<String> a(@cka CharSequence charSequence, @cka Pattern pattern, int i) {
        bzs.j(charSequence, "$receiver");
        bzs.j(pattern, "regex");
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Limit must be non-negative, but was " + i + '.').toString());
        }
        if (i == 0) {
            i = -1;
        }
        String[] split = pattern.split(charSequence, i);
        bzs.f(split, "regex.split(this, if (limit == 0) -1 else limit)");
        return kotlin.collections.l.asList(split);
    }

    @kotlin.internal.f
    private static final String V(@cka String str, int i) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String substring = str.substring(i);
        bzs.f(substring, "(this as java.lang.String).substring(startIndex)");
        return substring;
    }

    @kotlin.internal.f
    private static final String l(@cka String str, int i, int i2) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String substring = str.substring(i, i2);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return substring;
    }

    public static /* synthetic */ boolean b(String str, String str2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.h(str, str2, z);
    }

    public static final boolean h(@cka String str, @cka String str2, boolean z) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "prefix");
        if (!z) {
            return str.startsWith(str2);
        }
        return p.a(str, 0, str2, 0, str2.length(), z);
    }

    public static /* synthetic */ boolean a(String str, String str2, int i, boolean z, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            z = false;
        }
        return p.a(str, str2, i, z);
    }

    public static final boolean a(@cka String str, @cka String str2, int i, boolean z) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "prefix");
        if (!z) {
            return str.startsWith(str2, i);
        }
        return p.a(str, i, str2, 0, str2.length(), z);
    }

    public static /* synthetic */ boolean c(String str, String str2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.i(str, str2, z);
    }

    public static final boolean i(@cka String str, @cka String str2, boolean z) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "suffix");
        if (!z) {
            return str.endsWith(str2);
        }
        return p.a(str, str.length() - str2.length(), str2, 0, str2.length(), true);
    }

    @kotlin.internal.f
    private static final String a(byte[] bArr, int i, int i2, Charset charset) {
        return new String(bArr, i, i2, charset);
    }

    @kotlin.internal.f
    private static final String b(byte[] bArr, Charset charset) {
        return new String(bArr, charset);
    }

    @kotlin.internal.f
    private static final String k(byte[] bArr, int i, int i2) {
        return new String(bArr, i, i2, d.UTF_8);
    }

    @kotlin.internal.f
    private static final String bg(byte[] bArr) {
        return new String(bArr, d.UTF_8);
    }

    @kotlin.internal.f
    private static final String U(char[] cArr) {
        return new String(cArr);
    }

    @kotlin.internal.f
    private static final String a(char[] cArr, int i, int i2) {
        return new String(cArr, i, i2);
    }

    @kotlin.internal.f
    private static final String c(int[] iArr, int i, int i2) {
        return new String(iArr, i, i2);
    }

    @kotlin.internal.f
    private static final String a(StringBuffer stringBuffer) {
        return new String(stringBuffer);
    }

    @kotlin.internal.f
    private static final String c(StringBuilder sb) {
        return new String(sb);
    }

    @kotlin.internal.f
    private static final int W(@cka String str, int i) {
        if (str != null) {
            return str.codePointAt(i);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @kotlin.internal.f
    private static final int X(@cka String str, int i) {
        if (str != null) {
            return str.codePointBefore(i);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @kotlin.internal.f
    private static final int m(@cka String str, int i, int i2) {
        if (str != null) {
            return str.codePointCount(i, i2);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    public static /* synthetic */ int d(String str, String str2, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return p.j(str, str2, z);
    }

    public static final int j(@cka String str, @cka String str2, boolean z) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "other");
        if (z) {
            return str.compareToIgnoreCase(str2);
        }
        return str.compareTo(str2);
    }

    @kotlin.internal.f
    private static final boolean e(@cka String str, CharSequence charSequence) {
        if (str != null) {
            return str.contentEquals(charSequence);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @kotlin.internal.f
    private static final boolean a(@cka String str, StringBuffer stringBuffer) {
        if (str != null) {
            return str.contentEquals(stringBuffer);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    @kotlin.internal.f
    private static final String nN(@cka String str) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String intern = str.intern();
        bzs.f(intern, "(this as java.lang.String).intern()");
        return intern;
    }

    public static final boolean v(@cka CharSequence charSequence) {
        boolean z;
        bzs.j(charSequence, "$receiver");
        if (charSequence.length() != 0) {
            Iterable D = p.D(charSequence);
            if (!(D instanceof Collection) || !((Collection) D).isEmpty()) {
                Iterator it = D.iterator();
                while (it.hasNext()) {
                    if (!a.isWhitespace(charSequence.charAt(((al) it).nextInt()))) {
                        z = false;
                        break;
                    }
                }
            }
            z = true;
            if (!z) {
                return false;
            }
        }
        return true;
    }

    @kotlin.internal.f
    private static final int n(@cka String str, int i, int i2) {
        if (str != null) {
            return str.offsetByCodePoints(i, i2);
        }
        throw new an("null cannot be cast to non-null type java.lang.String");
    }

    public static final boolean a(@cka CharSequence charSequence, int i, @cka CharSequence charSequence2, int i2, int i3, boolean z) {
        bzs.j(charSequence, "$receiver");
        bzs.j(charSequence2, "other");
        if ((charSequence instanceof String) && (charSequence2 instanceof String)) {
            return p.a((String) charSequence, i, (String) charSequence2, i2, i3, z);
        }
        return p.b(charSequence, i, charSequence2, i2, i3, z);
    }

    public static final boolean a(@cka String str, int i, @cka String str2, int i2, int i3, boolean z) {
        bzs.j(str, "$receiver");
        bzs.j(str2, "other");
        if (!z) {
            return str.regionMatches(i, str2, i2, i3);
        }
        return str.regionMatches(z, i, str2, i2, i3);
    }

    @kotlin.internal.f
    private static final String a(@cka String str, Locale locale) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String lowerCase = str.toLowerCase(locale);
        bzs.f(lowerCase, "(this as java.lang.String).toLowerCase(locale)");
        return lowerCase;
    }

    @kotlin.internal.f
    private static final String b(@cka String str, Locale locale) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String upperCase = str.toUpperCase(locale);
        bzs.f(upperCase, "(this as java.lang.String).toUpperCase(locale)");
        return upperCase;
    }

    @kotlin.internal.f
    private static final byte[] b(@cka String str, Charset charset) {
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        byte[] bytes = str.getBytes(charset);
        bzs.f(bytes, "(this as java.lang.String).getBytes(charset)");
        return bytes;
    }

    @kotlin.internal.f
    static /* synthetic */ byte[] b(String str, Charset charset, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = d.UTF_8;
        }
        if (str == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        byte[] bytes = str.getBytes(charset);
        bzs.f(bytes, "(this as java.lang.String).getBytes(charset)");
        return bytes;
    }

    @kotlin.internal.f
    private static final Pattern Y(@cka String str, int i) {
        Pattern compile = Pattern.compile(str, i);
        bzs.f(compile, "java.util.regex.Pattern.compile(this, flags)");
        return compile;
    }

    @cka
    public static final String nO(@cka String str) {
        bzs.j(str, "$receiver");
        if (!(str.length() > 0) || !Character.isLowerCase(str.charAt(0))) {
            return str;
        }
        StringBuilder sb = new StringBuilder();
        String substring = str.substring(0, 1);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        if (substring == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String upperCase = substring.toUpperCase();
        bzs.f(upperCase, "(this as java.lang.String).toUpperCase()");
        sb.append(upperCase);
        String substring2 = str.substring(1);
        bzs.f(substring2, "(this as java.lang.String).substring(startIndex)");
        sb.append(substring2);
        return sb.toString();
    }

    @cka
    public static final String nP(@cka String str) {
        bzs.j(str, "$receiver");
        if (!(str.length() > 0) || !Character.isUpperCase(str.charAt(0))) {
            return str;
        }
        StringBuilder sb = new StringBuilder();
        String substring = str.substring(0, 1);
        bzs.f(substring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        if (substring == null) {
            throw new an("null cannot be cast to non-null type java.lang.String");
        }
        String lowerCase = substring.toLowerCase();
        bzs.f(lowerCase, "(this as java.lang.String).toLowerCase()");
        sb.append(lowerCase);
        String substring2 = str.substring(1);
        bzs.f(substring2, "(this as java.lang.String).substring(startIndex)");
        sb.append(substring2);
        return sb.toString();
    }

    @cka
    public static final String b(@cka CharSequence charSequence, int i) {
        bzs.j(charSequence, "$receiver");
        int i2 = 1;
        if (!(i >= 0)) {
            throw new IllegalArgumentException(("Count 'n' must be non-negative, but was " + i + '.').toString());
        }
        switch (i) {
            case 0:
                return "";
            case 1:
                return charSequence.toString();
            default:
                switch (charSequence.length()) {
                    case 0:
                        return "";
                    case 1:
                        char charAt = charSequence.charAt(0);
                        char[] cArr = new char[i];
                        int length = cArr.length;
                        for (int i3 = 0; i3 < length; i3++) {
                            cArr[i3] = charAt;
                        }
                        return new String(cArr);
                    default:
                        StringBuilder sb = new StringBuilder(charSequence.length() * i);
                        if (1 <= i) {
                            while (true) {
                                sb.append(charSequence);
                                if (i2 != i) {
                                    i2++;
                                }
                            }
                        }
                        String sb2 = sb.toString();
                        bzs.f(sb2, "sb.toString()");
                        return sb2;
                }
        }
    }

    @cka
    public static final Comparator<String> a(@cka caw cawVar) {
        bzs.j(cawVar, "$receiver");
        Comparator<String> comparator = String.CASE_INSENSITIVE_ORDER;
        bzs.f(comparator, "java.lang.String.CASE_INSENSITIVE_ORDER");
        return comparator;
    }

    @kotlin.internal.f
    static /* synthetic */ Pattern a(String str, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 0;
        }
        Pattern compile = Pattern.compile(str, i);
        bzs.f(compile, "java.util.regex.Pattern.compile(this, flags)");
        return compile;
    }
}
