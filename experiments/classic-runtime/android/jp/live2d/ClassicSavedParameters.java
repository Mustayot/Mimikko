package jp.live2d;

/** A bounded copy of the saved authored parameters in the staged Cubism 2 model. */
public final class ClassicSavedParameters {
    private static final int MAX_AUTHORED_PARAMETERS = 4096;

    private final float[] values;
    private final boolean[] included;

    private ClassicSavedParameters(int count) {
        values = new float[count];
        included = new boolean[count];
    }

    /** Call at MOC load, before optional motion tracks or parameter aliases are resolved. */
    public static int authoredCount(ALive2DModel model) {
        int count = model.aLj().k;
        return count > 0 && count <= MAX_AUTHORED_PARAMETERS ? count : 0;
    }

    public static ClassicSavedParameters capture(ALive2DModel model, int count, ClassicSavedParameters reuse) {
        b context = model.aLj();
        if (!supported(context, count)) return null;
        // q is the aLf/aLe buffer before gaze, breath, roll, physics and pose.
        for (int i = 0; i < count; i++) {
            if (!Float.isFinite(context.q[i])) return null;
        }
        ClassicSavedParameters snapshot = reuse != null && reuse.values.length == count
                ? reuse : new ClassicSavedParameters(count);
        System.arraycopy(context.q, 0, snapshot.values, 0, count);
        java.util.Arrays.fill(snapshot.included, true);
        return snapshot;
    }

    /** Keep only already settled values that have not changed on a later shown active frame. */
    public static ClassicSavedParameters retainUnchanged(ALive2DModel model, int count,
            ClassicSavedParameters shown, ClassicSavedParameters reuse) {
        b context = model.aLj();
        if (shown == null || count != shown.values.length || !supported(context, count)) return null;
        for (int i = 0; i < count; i++) {
            if (!Float.isFinite(context.q[i])) return null;
        }
        ClassicSavedParameters snapshot = reuse != null && reuse != shown && reuse.values.length == count
                ? reuse : new ClassicSavedParameters(count);
        boolean any = false;
        for (int i = 0; i < count; i++) {
            boolean keep = shown.included[i] && context.q[i] == shown.values[i];
            snapshot.included[i] = keep;
            if (keep) {
                snapshot.values[i] = shown.values[i];
                any = true;
            }
        }
        return any ? snapshot : null;
    }

    public void restore(ALive2DModel model, int count) {
        b context = model.aLj();
        if (count == values.length && supported(context, count)) {
            // The next ordinary aLe loads this basis; no motion is enqueued.
            for (int i = 0; i < count; i++) {
                if (included[i]) context.q[i] = values[i];
            }
        }
    }

    private static boolean supported(b context, int count) {
        return count > 0 && count <= MAX_AUTHORED_PARAMETERS && count <= context.k && count <= context.q.length;
    }
}
