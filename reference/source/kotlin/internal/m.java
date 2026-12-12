package kotlin.internal;

import kotlin.aa;
import kotlin.s;

/* compiled from: progressionUtil.kt */
@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0012\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0006\u001a \u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0001H\u0002\u001a \u0010\u0000\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u00052\u0006\u0010\u0003\u001a\u00020\u00052\u0006\u0010\u0004\u001a\u00020\u0005H\u0002\u001a \u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0007\u001a\u00020\u00012\u0006\u0010\b\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\u0001H\u0001\u001a \u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00052\u0006\u0010\b\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0005H\u0001\u001a\u0018\u0010\n\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0002\u001a\u0018\u0010\n\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u00052\u0006\u0010\u0003\u001a\u00020\u0005H\u0002¨\u0006\u000b"}, aMD = {"differenceModulo", "", com.umeng.commonsdk.proguard.g.al, "b", "c", "", "getProgressionLastElement", "start", "end", "step", "mod", "kotlin-runtime"}, k = 2)
/* loaded from: classes2.dex */
public final class m {
    private static final int cx(int i, int i2) {
        int i3 = i % i2;
        return i3 >= 0 ? i3 : i3 + i2;
    }

    private static final long B(long j, long j2) {
        long j3 = j % j2;
        return j3 >= 0 ? j3 : j3 + j2;
    }

    private static final int E(int i, int i2, int i3) {
        return cx(cx(i, i3) - cx(i2, i3), i3);
    }

    private static final long h(long j, long j2, long j3) {
        return B(B(j, j3) - B(j2, j3), j3);
    }

    @aa
    public static final int F(int i, int i2, int i3) {
        if (i3 > 0) {
            return i2 - E(i2, i, i3);
        }
        if (i3 < 0) {
            return i2 + E(i, i2, -i3);
        }
        throw new IllegalArgumentException("Step is zero.");
    }

    @aa
    public static final long i(long j, long j2, long j3) {
        if (j3 > 0) {
            return j2 - h(j2, j, j3);
        }
        if (j3 < 0) {
            return j2 + h(j, j2, -j3);
        }
        throw new IllegalArgumentException("Step is zero.");
    }
}
