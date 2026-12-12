package kotlin;

import def.ber;
import def.bzs;
import def.cka;
import java.math.BigDecimal;
import java.math.MathContext;
import java.math.RoundingMode;

/* compiled from: BigDecimals.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0010\b\n\u0002\u0010\t\n\u0002\b\u0002\u001a\r\u0010\u0000\u001a\u00020\u0001*\u00020\u0001H\u0087\n\u001a\u0015\u0010\u0002\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0087\n\u001a\r\u0010\u0004\u001a\u00020\u0001*\u00020\u0001H\u0087\n\u001a\u0015\u0010\u0005\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0087\n\u001a\u0015\u0010\u0006\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0087\n\u001a\u0015\u0010\u0007\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0087\n\u001a\u0015\u0010\b\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0087\n\u001a\u0015\u0010\t\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0087\n\u001a\r\u0010\n\u001a\u00020\u0001*\u00020\u000bH\u0087\b\u001a\u0015\u0010\n\u001a\u00020\u0001*\u00020\u000b2\u0006\u0010\f\u001a\u00020\rH\u0087\b\u001a\r\u0010\n\u001a\u00020\u0001*\u00020\u000eH\u0087\b\u001a\u0015\u0010\n\u001a\u00020\u0001*\u00020\u000e2\u0006\u0010\f\u001a\u00020\rH\u0087\b\u001a\r\u0010\n\u001a\u00020\u0001*\u00020\u000fH\u0087\b\u001a\u0015\u0010\n\u001a\u00020\u0001*\u00020\u000f2\u0006\u0010\f\u001a\u00020\rH\u0087\b\u001a\r\u0010\n\u001a\u00020\u0001*\u00020\u0010H\u0087\b\u001a\u0015\u0010\n\u001a\u00020\u0001*\u00020\u00102\u0006\u0010\f\u001a\u00020\rH\u0087\b\u001a\r\u0010\u0011\u001a\u00020\u0001*\u00020\u0001H\u0087\n¨\u0006\u0012"}, aMD = {"dec", "Ljava/math/BigDecimal;", "div", "other", "inc", "minus", "mod", "plus", "rem", "times", "toBigDecimal", "", "mathContext", "Ljava/math/MathContext;", "", "", "", "unaryMinus", "kotlin-stdlib"}, aME = "kotlin/MathKt", aMG = 1, k = 5)
/* loaded from: classes.dex */
class p {
    @kotlin.internal.f
    private static final BigDecimal a(@cka BigDecimal bigDecimal, BigDecimal bigDecimal2) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal add = bigDecimal.add(bigDecimal2);
        bzs.f(add, "this.add(other)");
        return add;
    }

    @kotlin.internal.f
    private static final BigDecimal b(@cka BigDecimal bigDecimal, BigDecimal bigDecimal2) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal subtract = bigDecimal.subtract(bigDecimal2);
        bzs.f(subtract, "this.subtract(other)");
        return subtract;
    }

    @kotlin.internal.f
    private static final BigDecimal c(@cka BigDecimal bigDecimal, BigDecimal bigDecimal2) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal multiply = bigDecimal.multiply(bigDecimal2);
        bzs.f(multiply, "this.multiply(other)");
        return multiply;
    }

    @kotlin.internal.f
    private static final BigDecimal d(@cka BigDecimal bigDecimal, BigDecimal bigDecimal2) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal divide = bigDecimal.divide(bigDecimal2, RoundingMode.HALF_EVEN);
        bzs.f(divide, "this.divide(other, RoundingMode.HALF_EVEN)");
        return divide;
    }

    @b(aMv = @ab(aMH = "rem(other)", aMI = {}), aMw = DeprecationLevel.WARNING, message = "Use rem(other) instead")
    @kotlin.internal.f
    private static final BigDecimal e(@cka BigDecimal bigDecimal, BigDecimal bigDecimal2) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal remainder = bigDecimal.remainder(bigDecimal2);
        bzs.f(remainder, "this.remainder(other)");
        return remainder;
    }

    @kotlin.internal.f
    private static final BigDecimal f(@cka BigDecimal bigDecimal, BigDecimal bigDecimal2) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal remainder = bigDecimal.remainder(bigDecimal2);
        bzs.f(remainder, "this.remainder(other)");
        return remainder;
    }

    @kotlin.internal.f
    private static final BigDecimal a(@cka BigDecimal bigDecimal) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal negate = bigDecimal.negate();
        bzs.f(negate, "this.negate()");
        return negate;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal b(@cka BigDecimal bigDecimal) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal add = bigDecimal.add(BigDecimal.ONE);
        bzs.f(add, "this.add(BigDecimal.ONE)");
        return add;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal c(@cka BigDecimal bigDecimal) {
        bzs.j(bigDecimal, "$receiver");
        BigDecimal subtract = bigDecimal.subtract(BigDecimal.ONE);
        bzs.f(subtract, "this.subtract(BigDecimal.ONE)");
        return subtract;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal rm(int i) {
        BigDecimal valueOf = BigDecimal.valueOf(i);
        bzs.f(valueOf, "BigDecimal.valueOf(this.toLong())");
        return valueOf;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal a(int i, MathContext mathContext) {
        return new BigDecimal(i, mathContext);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal dj(long j) {
        BigDecimal valueOf = BigDecimal.valueOf(j);
        bzs.f(valueOf, "BigDecimal.valueOf(this)");
        return valueOf;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal a(long j, MathContext mathContext) {
        return new BigDecimal(j, mathContext);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal bE(float f) {
        return new BigDecimal(String.valueOf(f));
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal a(float f, MathContext mathContext) {
        return new BigDecimal(String.valueOf(f), mathContext);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal A(double d) {
        return new BigDecimal(String.valueOf(d));
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal a(double d, MathContext mathContext) {
        return new BigDecimal(String.valueOf(d), mathContext);
    }
}
