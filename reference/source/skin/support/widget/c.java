package skin.support.widget;

/* compiled from: SkinCompatHelper.java */
/* loaded from: classes2.dex */
public abstract class c {
    public static final int INVALID_ID = 0;
    protected static final String eif = "1";

    public abstract void aeq();

    public static final int tq(int i) {
        if (Integer.toHexString(i).startsWith("1")) {
            return 0;
        }
        return i;
    }
}
