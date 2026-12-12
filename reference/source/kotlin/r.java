package kotlin;

import def.ber;
import def.bzg;
import def.bzj;
import def.cka;

/* compiled from: Numbers.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000&\n\u0000\n\u0002\u0010\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\u001a\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0087\b\u001a\u0015\u0010\u0000\u001a\u00020\u0005*\u00020\u00062\u0006\u0010\u0003\u001a\u00020\u0007H\u0087\b\u001a\r\u0010\b\u001a\u00020\t*\u00020\u0001H\u0087\b\u001a\r\u0010\b\u001a\u00020\t*\u00020\u0005H\u0087\b\u001a\r\u0010\n\u001a\u00020\t*\u00020\u0001H\u0087\b\u001a\r\u0010\n\u001a\u00020\t*\u00020\u0005H\u0087\b\u001a\r\u0010\u000b\u001a\u00020\t*\u00020\u0001H\u0087\b\u001a\r\u0010\u000b\u001a\u00020\t*\u00020\u0005H\u0087\b\u001a\r\u0010\f\u001a\u00020\u0004*\u00020\u0001H\u0087\b\u001a\r\u0010\f\u001a\u00020\u0007*\u00020\u0005H\u0087\b\u001a\r\u0010\r\u001a\u00020\u0004*\u00020\u0001H\u0087\b\u001a\r\u0010\r\u001a\u00020\u0007*\u00020\u0005H\u0087\b¨\u0006\u000e"}, aMD = {"fromBits", "", "Lkotlin/Double$Companion;", "bits", "", "", "Lkotlin/Float$Companion;", "", "isFinite", "", "isInfinite", "isNaN", "toBits", "toRawBits", "kotlin-stdlib"}, aME = "kotlin/MathKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class r extends q {
    @kotlin.internal.f
    private static final boolean isNaN(double d) {
        return Double.isNaN(d);
    }

    @kotlin.internal.f
    private static final boolean isNaN(float f) {
        return Float.isNaN(f);
    }

    @kotlin.internal.f
    private static final boolean isInfinite(double d) {
        return Double.isInfinite(d);
    }

    @kotlin.internal.f
    private static final boolean isInfinite(float f) {
        return Float.isInfinite(f);
    }

    @kotlin.internal.f
    private static final boolean isFinite(double d) {
        return (Double.isInfinite(d) || Double.isNaN(d)) ? false : true;
    }

    @kotlin.internal.f
    private static final boolean isFinite(float f) {
        return (Float.isInfinite(f) || Float.isNaN(f)) ? false : true;
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final long B(double d) {
        return Double.doubleToLongBits(d);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final long C(double d) {
        return Double.doubleToRawLongBits(d);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final double a(@cka bzg bzgVar, long j) {
        return Double.longBitsToDouble(j);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final int bF(float f) {
        return Float.floatToIntBits(f);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final int bG(float f) {
        return Float.floatToRawIntBits(f);
    }

    @ad(aMJ = ber.VERSION_NAME)
    @kotlin.internal.f
    private static final float a(@cka bzj bzjVar, int i) {
        return Float.intBitsToFloat(i);
    }
}
