package com.mimikko.live2d.framework;

import def.bfi;
import def.bvh;
import def.bvi;
import def.bvj;
import def.bvl;
import java.io.InputStream;
import java.util.ArrayList;
import jp.live2d.ALive2DModel;
import jp.live2d.physics.PhysicsHair;

/* compiled from: L2DPhysics.java */
/* loaded from: classes.dex */
public class j {
    private ArrayList<PhysicsHair> bNu = new ArrayList<>();
    private long bMX = bvl.aMp();

    public void a(ALive2DModel aLive2DModel) {
        long aMp = bvl.aMp() - this.bMX;
        for (int i = 0; i < this.bNu.size(); i++) {
            this.bNu.get(i).a(aLive2DModel, aMp);
        }
    }

    public static j B(InputStream inputStream) throws Exception {
        return Z(bvj.I(inputStream));
    }

    public static j Z(byte[] bArr) throws Exception {
        j jVar = new j();
        bvh.a mT = bvh.aj(bArr).mT("physics_hair");
        ArrayList arrayList = null;
        int size = mT.H(null).size();
        int i = 0;
        while (i < size) {
            bvh.a rl = mT.rl(i);
            PhysicsHair physicsHair = new PhysicsHair();
            bvh.a mT2 = rl.mT("setup");
            physicsHair.q(mT2.mT("length").aMi(), mT2.mT("regist").aMi(), mT2.mT("mass").aMi());
            bvh.a mT3 = rl.mT("src");
            int size2 = mT3.H(arrayList).size();
            for (int i2 = 0; i2 < size2; i2++) {
                bvh.a rl2 = mT3.rl(i2);
                String aVar = rl2.mT("id").toString();
                PhysicsHair.Src src = PhysicsHair.Src.SRC_TO_X;
                String aVar2 = rl2.mT("ptype").toString();
                if (aVar2.equals("x")) {
                    src = PhysicsHair.Src.SRC_TO_X;
                } else if (aVar2.equals("y")) {
                    src = PhysicsHair.Src.SRC_TO_Y;
                } else if (aVar2.equals("angle")) {
                    src = PhysicsHair.Src.SRC_TO_G_ANGLE;
                } else {
                    bvi.error("live2d", "Invalid parameter:PhysicsHair.Src");
                }
                physicsHair.a(src, aVar, rl2.mT(bfi.cRh).aMi(), rl2.mT("weight").aMi());
            }
            bvh.a mT4 = rl.mT("targets");
            int size3 = mT4.H(null).size();
            for (int i3 = 0; i3 < size3; i3++) {
                bvh.a rl3 = mT4.rl(i3);
                String aVar3 = rl3.mT("id").toString();
                PhysicsHair.Target target = PhysicsHair.Target.TARGET_FROM_ANGLE;
                String aVar4 = rl3.mT("ptype").toString();
                if (aVar4.equals("angle")) {
                    target = PhysicsHair.Target.TARGET_FROM_ANGLE;
                } else if (aVar4.equals("angle_v")) {
                    target = PhysicsHair.Target.TARGET_FROM_ANGLE_V;
                } else {
                    bvi.error("live2d", "Invalid parameter:PhysicsHair.Target");
                }
                physicsHair.a(target, aVar3, rl3.mT(bfi.cRh).aMi(), rl3.mT("weight").aMi());
            }
            jVar.bNu.add(physicsHair);
            i++;
            arrayList = null;
        }
        return jVar;
    }
}
