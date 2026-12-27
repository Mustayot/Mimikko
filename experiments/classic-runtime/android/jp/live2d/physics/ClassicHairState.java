package jp.live2d.physics;

/** CPU state of one staged Cubism 2 strand, independent of the live model and GL. */
public final class ClassicHairState {
    private final PhysicsHair.c anchor = new PhysicsHair.c();
    private final PhysicsHair.c end = new PhysicsHair.c();
    private float length, gravity, angle, previousAngle, angularVelocity;
    private long started, sampled;

    public void capture(PhysicsHair source) {
        copyNode(source.dMN, anchor);
        copyNode(source.dMO, end);
        length = source.c;
        gravity = source.d;
        angle = source.dLQ;
        previousAngle = source.g;
        angularVelocity = source.h;
        started = source.i;
        sampled = source.j;
    }

    public void restore(PhysicsHair target) {
        copyNode(anchor, target.dMN);
        copyNode(end, target.dMO);
        target.c = length;
        target.d = gravity;
        target.dLQ = angle;
        target.g = previousAngle;
        target.h = angularVelocity;
        target.i = started;
        target.j = sampled;
    }

    // The repaired 2.0.06 solver reads prior positions/velocity as well as the
    // current nodes. Do not copy the immutable authored source/target bindings.
    private static void copyNode(PhysicsHair.c from, PhysicsHair.c to) {
        to.b = from.b;
        to.c = from.c;
        to.d = from.d;
        to.e = from.e;
        to.dLQ = from.dLQ;
        to.g = from.g;
        to.h = from.h;
        to.od = from.od;
        to.bEG = from.bEG;
        to.k = from.k;
        to.oe = from.oe;
        to.of = from.of;
    }
}
