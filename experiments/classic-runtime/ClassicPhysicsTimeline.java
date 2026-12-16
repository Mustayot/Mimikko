package org.mimikko.launcher.companion;

import def.btw;
import def.buy;
import jp.live2d.Live2D;
import jp.live2d.physics.PhysicsHair;

import java.io.DataInputStream;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

final class ClassicPhysicsTimeline {
    private static void require(boolean condition) {
        if (!condition) throw new IllegalStateException("Physics fixture mismatch");
    }

    private static float finite(float n) {
        require(Float.isFinite(n));
        return n;
    }

    static void sample(btw model, DataInputStream in, String mode, int tick) throws Exception {
        require(tick >= 31 && tick <= 240);
        Set<String> parameters = new HashSet<>();
        for (Object item : model.aLd().getParamDefSet().getParamDefFloatList()) {
            parameters.add(((buy) item).getParamID().toString());
        }
        List<PhysicsHair> strands = new ArrayList<>();
        List<String> targets = new ArrayList<>();
        int rows = in.readInt();
        require(rows >= 1 && rows <= 128);
        for (int i = 0; i < rows; i++) {
            float len = finite(in.readFloat()), drag = finite(in.readFloat()), mass = finite(in.readFloat());
            require(len > 0 && mass > 0);
            PhysicsHair strand = new PhysicsHair();
            strand.q(len, drag, mass);
            int sources = in.readInt();
            require(sources > 0 && sources <= 128);
            for (int j = 0; j < sources; j++) {
                PhysicsHair.Src source = PhysicsHair.Src.valueOf(in.readUTF());
                String id = in.readUTF();
                require(parameters.contains(id));
                strand.a(source, id, finite(in.readFloat()), finite(in.readFloat()));
            }
            int outputs = in.readInt();
            require(outputs > 0 && outputs <= 128);
            for (int j = 0; j < outputs; j++) {
                PhysicsHair.Target target = PhysicsHair.Target.valueOf(in.readUTF());
                String id = in.readUTF();
                require(parameters.contains(id));
                strand.a(target, id, finite(in.readFloat()), finite(in.readFloat()));
                if (!targets.contains(id)) targets.add(id);
            }
            strands.add(strand);
        }
        require(in.read() == -1);
        boolean stimulus = !mode.equals("physics-still");
        boolean physics = !mode.equals("physics-off");
        float maxEarly = 0, maxLate = 0;
        int changed = 0;
        Set<String> moved = new HashSet<>();
        model.aLf();
        for (int frame = 1; frame <= tick; frame++) {
            model.aLe();
            float drive = stimulus && frame >= 10 && frame < 30 ? 1 : 0;
            model.d("PARAM_ANGLE_X", 15 * drive);
            model.d("PARAM_ANGLE_Z", -10 * drive);
            model.d("PARAM_BODY_ANGLE_X", 4 * drive);
            if (physics) for (PhysicsHair strand : strands) strand.a(model, frame * 16L);
            model.update();
            require(Live2D.getError() == 0);
            boolean active = false;
            for (String id : targets) {
                float value = Math.abs(finite(model.mG(id)));
                if (value > .001f) {
                    moved.add(id);
                    active = true;
                }
                if (frame < 50) maxEarly = Math.max(maxEarly, value);
                if (frame > 210) maxLate = Math.max(maxLate, value);
            }
            if (active) changed++;
        }
        System.err.printf("Physics at tick %d: %d strands / %d targets / %d changed / %d nonzero "
                        + "ticks / early %.6f / late %.6f%n",
                tick, strands.size(), targets.size(), moved.size(), changed, maxEarly, maxLate);
        if (physics && stimulus) {
            require(moved.size() == targets.size() && maxEarly > 0);
            if (tick == 240) require(maxLate < maxEarly);
        } else {
            require(moved.isEmpty());
        }
    }
}
