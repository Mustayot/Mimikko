package kotlin;

@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
/* loaded from: classes2.dex */
public final /* synthetic */ class n {
    public static final /* synthetic */ int[] dBf = new int[LazyThreadSafetyMode.values().length];

    static {
        dBf[LazyThreadSafetyMode.SYNCHRONIZED.ordinal()] = 1;
        dBf[LazyThreadSafetyMode.PUBLICATION.ordinal()] = 2;
        dBf[LazyThreadSafetyMode.NONE.ordinal()] = 3;
    }
}
