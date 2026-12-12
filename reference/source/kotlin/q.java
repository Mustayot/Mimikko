package kotlin;

import def.ber;
import def.bfi;
import def.bzs;
import def.cka;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.math.MathContext;

/* compiled from: BigIntegers.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000(\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\u001a\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\f\u001a\r\u0010\u0003\u001a\u00020\u0001*\u00020\u0001H\u0087\n\u001a\u0015\u0010\u0004\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\n\u001a\r\u0010\u0005\u001a\u00020\u0001*\u00020\u0001H\u0087\n\u001a\r\u0010\u0006\u001a\u00020\u0001*\u00020\u0001H\u0087\b\u001a\u0015\u0010\u0007\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\n\u001a\u0015\u0010\b\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\f\u001a\u0015\u0010\t\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\n\u001a\u0015\u0010\n\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\n\u001a\u0015\u0010\u000b\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\f\u001a\u00020\rH\u0087\f\u001a\u0015\u0010\u000e\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\f\u001a\u00020\rH\u0087\f\u001a\u0015\u0010\u000f\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\n\u001a\r\u0010\u0010\u001a\u00020\u0011*\u00020\u0001H\u0087\b\u001a!\u0010\u0010\u001a\u00020\u0011*\u00020\u00012\b\b\u0002\u0010\u0012\u001a\u00020\r2\b\b\u0002\u0010\u0013\u001a\u00020\u0014H\u0087\b\u001a\r\u0010\u0015\u001a\u00020\u0001*\u00020\rH\u0087\b\u001a\r\u0010\u0015\u001a\u00020\u0001*\u00020\u0016H\u0087\b\u001a\r\u0010\u0017\u001a\u00020\u0001*\u00020\u0001H\u0087\n\u001a\u0015\u0010\u0018\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\f¨\u0006\u0019"}, aMD = {"and", "Ljava/math/BigInteger;", "other", "dec", "div", "inc", "inv", "minus", "or", "plus", "rem", "shl", "n", "", "shr", "times", "toBigDecimal", "Ljava/math/BigDecimal;", bfi.cRh, "mathContext", "Ljava/math/MathContext;", "toBigInteger", "", "unaryMinus", "xor", "kotlin-stdlib"}, aME = "kotlin/MathKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class q extends p {
    @kotlin.internal.f
    private static final BigInteger a(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        bzs.j(bigInteger, "$receiver");
        BigInteger add = bigInteger.add(bigInteger2);
        bzs.f(add, "this.add(other)");
        return add;
    }

    @kotlin.internal.f
    private static final BigInteger b(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        bzs.j(bigInteger, "$receiver");
        BigInteger subtract = bigInteger.subtract(bigInteger2);
        bzs.f(subtract, "this.subtract(other)");
        return subtract;
    }

    @kotlin.internal.f
    private static final BigInteger c(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        bzs.j(bigInteger, "$receiver");
        BigInteger multiply = bigInteger.multiply(bigInteger2);
        bzs.f(multiply, "this.multiply(other)");
        return multiply;
    }

    @kotlin.internal.f
    private static final BigInteger d(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        bzs.j(bigInteger, "$receiver");
        BigInteger divide = bigInteger.divide(bigInteger2);
        bzs.f(divide, "this.divide(other)");
        return divide;
    }

    @ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger e(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        bzs.j(bigInteger, "$receiver");
        BigInteger remainder = bigInteger.remainder(bigInteger2);
        bzs.f(remainder, "this.remainder(other)");
        return remainder;
    }

    @kotlin.internal.f
    private static final BigInteger a(@cka BigInteger bigInteger) {
        bzs.j(bigInteger, "$receiver");
        BigInteger negate = bigInteger.negate();
        bzs.f(negate, "this.negate()");
        return negate;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger b(@cka BigInteger bigInteger) {
        bzs.j(bigInteger, "$receiver");
        BigInteger add = bigInteger.add(BigInteger.ONE);
        bzs.f(add, "this.add(BigInteger.ONE)");
        return add;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger c(@cka BigInteger bigInteger) {
        bzs.j(bigInteger, "$receiver");
        BigInteger subtract = bigInteger.subtract(BigInteger.ONE);
        bzs.f(subtract, "this.subtract(BigInteger.ONE)");
        return subtract;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger d(@cka BigInteger bigInteger) {
        BigInteger not = bigInteger.not();
        bzs.f(not, "this.not()");
        return not;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger f(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        BigInteger and = bigInteger.and(bigInteger2);
        bzs.f(and, "this.and(other)");
        return and;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger g(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        BigInteger or = bigInteger.or(bigInteger2);
        bzs.f(or, "this.or(other)");
        return or;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger h(@cka BigInteger bigInteger, BigInteger bigInteger2) {
        BigInteger xor = bigInteger.xor(bigInteger2);
        bzs.f(xor, "this.xor(other)");
        return xor;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger a(@cka BigInteger bigInteger, int i) {
        BigInteger shiftLeft = bigInteger.shiftLeft(i);
        bzs.f(shiftLeft, "this.shiftLeft(n)");
        return shiftLeft;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger b(@cka BigInteger bigInteger, int i) {
        BigInteger shiftRight = bigInteger.shiftRight(i);
        bzs.f(shiftRight, "this.shiftRight(n)");
        return shiftRight;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger rn(int i) {
        BigInteger valueOf = BigInteger.valueOf(i);
        bzs.f(valueOf, "BigInteger.valueOf(this.toLong())");
        return valueOf;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigInteger dk(long j) {
        BigInteger valueOf = BigInteger.valueOf(j);
        bzs.f(valueOf, "BigInteger.valueOf(this)");
        return valueOf;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal e(@cka BigInteger bigInteger) {
        return new BigDecimal(bigInteger);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    static /* synthetic */ BigDecimal a(BigInteger bigInteger, int i, MathContext mathContext, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 0;
        }
        if ((i2 & 2) != 0) {
            mathContext = MathContext.UNLIMITED;
            bzs.f(mathContext, "MathContext.UNLIMITED");
        }
        return new BigDecimal(bigInteger, i, mathContext);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final BigDecimal a(@cka BigInteger bigInteger, int i, MathContext mathContext) {
        return new BigDecimal(bigInteger, i, mathContext);
    }
}
