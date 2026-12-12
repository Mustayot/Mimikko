package kotlin.text;

import com.mimikko.wallpaper.activity.WallpaperListActivity;
import def.cbx;
import def.cka;

/* compiled from: CharJVM.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000&\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\f\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0011\u001a\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\nH\u0001\u001a\u0018\u0010\f\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\nH\u0000\u001a\r\u0010\u000e\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0010\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0011\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0012\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0013\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0014\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0015\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0016\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0017\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0018\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u0019\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u001a\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\r\u0010\u001b\u001a\u00020\u000f*\u00020\u0002H\u0087\b\u001a\n\u0010\u001c\u001a\u00020\u000f*\u00020\u0002\u001a\r\u0010\u001d\u001a\u00020\u0002*\u00020\u0002H\u0087\b\u001a\r\u0010\u001e\u001a\u00020\u0002*\u00020\u0002H\u0087\b\u001a\r\u0010\u001f\u001a\u00020\u0002*\u00020\u0002H\u0087\b\"\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0003\u0010\u0004\"\u0015\u0010\u0005\u001a\u00020\u0006*\u00020\u00028F¢\u0006\u0006\u001a\u0004\b\u0007\u0010\b¨\u0006 "}, aMD = {WallpaperListActivity.dwt, "Lkotlin/text/CharCategory;", "", "getCategory", "(C)Lkotlin/text/CharCategory;", "directionality", "Lkotlin/text/CharDirectionality;", "getDirectionality", "(C)Lkotlin/text/CharDirectionality;", "checkRadix", "", "radix", "digitOf", "char", "isDefined", "", "isDigit", "isHighSurrogate", "isISOControl", "isIdentifierIgnorable", "isJavaIdentifierPart", "isJavaIdentifierStart", "isLetter", "isLetterOrDigit", "isLowSurrogate", "isLowerCase", "isTitleCase", "isUpperCase", "isWhitespace", "toLowerCase", "toTitleCase", "toUpperCase", "kotlin-stdlib"}, aME = "kotlin/text/CharsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class b {
    @kotlin.internal.f
    private static final boolean isDefined(char c) {
        return Character.isDefined(c);
    }

    @kotlin.internal.f
    private static final boolean isLetter(char c) {
        return Character.isLetter(c);
    }

    @kotlin.internal.f
    private static final boolean isLetterOrDigit(char c) {
        return Character.isLetterOrDigit(c);
    }

    @kotlin.internal.f
    private static final boolean isDigit(char c) {
        return Character.isDigit(c);
    }

    @kotlin.internal.f
    private static final boolean isIdentifierIgnorable(char c) {
        return Character.isIdentifierIgnorable(c);
    }

    @kotlin.internal.f
    private static final boolean isISOControl(char c) {
        return Character.isISOControl(c);
    }

    @kotlin.internal.f
    private static final boolean isJavaIdentifierPart(char c) {
        return Character.isJavaIdentifierPart(c);
    }

    @kotlin.internal.f
    private static final boolean isJavaIdentifierStart(char c) {
        return Character.isJavaIdentifierStart(c);
    }

    public static final boolean isWhitespace(char c) {
        return Character.isWhitespace(c) || Character.isSpaceChar(c);
    }

    @kotlin.internal.f
    private static final boolean isUpperCase(char c) {
        return Character.isUpperCase(c);
    }

    @kotlin.internal.f
    private static final boolean isLowerCase(char c) {
        return Character.isLowerCase(c);
    }

    @kotlin.internal.f
    private static final char toUpperCase(char c) {
        return Character.toUpperCase(c);
    }

    @kotlin.internal.f
    private static final char toLowerCase(char c) {
        return Character.toLowerCase(c);
    }

    @kotlin.internal.f
    private static final boolean isTitleCase(char c) {
        return Character.isTitleCase(c);
    }

    @kotlin.internal.f
    private static final char toTitleCase(char c) {
        return Character.toTitleCase(c);
    }

    @cka
    public static final CharCategory m(char c) {
        return CharCategory.Companion.rV(Character.getType(c));
    }

    @cka
    public static final CharDirectionality n(char c) {
        return CharDirectionality.Companion.rW(Character.getDirectionality(c));
    }

    @kotlin.internal.f
    private static final boolean isHighSurrogate(char c) {
        return Character.isHighSurrogate(c);
    }

    @kotlin.internal.f
    private static final boolean isLowSurrogate(char c) {
        return Character.isLowSurrogate(c);
    }

    public static final int a(char c, int i) {
        return Character.digit((int) c, i);
    }

    @kotlin.aa
    public static final int rX(int i) {
        if (2 <= i && 36 >= i) {
            return i;
        }
        throw new IllegalArgumentException("radix " + i + " was not in valid range " + new cbx(2, 36));
    }
}
