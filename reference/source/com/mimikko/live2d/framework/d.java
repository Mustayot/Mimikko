package com.mimikko.live2d.framework;

import def.bvh;
import def.bvj;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Set;
import jp.live2d.ALive2DModel;
import jp.live2d.motion.d;

/* compiled from: L2DExpressionMotion.java */
/* loaded from: classes.dex */
public class d extends jp.live2d.motion.a {
    public static final int TYPE_ADD = 1;
    private static final String bMY = "DEFAULT";
    public static final int bMZ = 0;
    public static final int bNa = 2;
    private ArrayList<a> bNb = new ArrayList<>();

    /* compiled from: L2DExpressionMotion.java */
    public static class a {
        public String id;
        public int type;
        public float value;
    }

    @Override // jp.live2d.motion.a
    public void a(ALive2DModel aLive2DModel, long j, float f, d.a aVar) {
        for (int size = this.bNb.size() - 1; size >= 0; size--) {
            a aVar2 = this.bNb.get(size);
            if (aVar2.type == 1) {
                aLive2DModel.d(aVar2.id, aVar2.value, f);
            } else if (aVar2.type == 2) {
                aLive2DModel.e(aVar2.id, aVar2.value, f);
            } else if (aVar2.type == 0) {
                aLive2DModel.c(aVar2.id, aVar2.value, f);
            }
        }
    }

    public static d y(InputStream inputStream) throws Exception {
        return X(bvj.I(inputStream));
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x0097  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00ac  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static d X(byte[] bArr) throws Exception {
        int i;
        d dVar = new d();
        bvh.a aj = bvh.aj(bArr);
        dVar.rh(aj.mT("fade_in").rk(1000));
        dVar.ri(aj.mT("fade_out").rk(1000));
        if (aj.mT("params") == null) {
            return dVar;
        }
        bvh.a mT = aj.mT("params");
        int size = mT.H(null).size();
        dVar.bNb = new ArrayList<>(size);
        for (int i2 = 0; i2 < size; i2++) {
            bvh.a rl = mT.rl(i2);
            String aVar = rl.mT("id").toString();
            float aMi = rl.mT("val").aMi();
            String aVar2 = rl.mT("calc") != null ? rl.mT("calc").toString() : "add";
            if (!aVar2.equals("add")) {
                if (aVar2.equals("mult")) {
                    i = 2;
                } else if (aVar2.equals("set")) {
                    i = 0;
                }
                if (i != 1) {
                    aMi -= rl.mT("def") != null ? rl.mT("def").aMi() : 0.0f;
                } else if (i == 2) {
                    float bD = rl.mT("def") == null ? 1.0f : rl.mT("def").bD(0.0f);
                    if (bD == 0.0f) {
                        bD = 1.0f;
                    }
                    aMi /= bD;
                }
                a aVar3 = new a();
                aVar3.id = aVar;
                aVar3.type = i;
                aVar3.value = aMi;
                dVar.bNb.add(aVar3);
            }
            i = 1;
            if (i != 1) {
            }
            a aVar32 = new a();
            aVar32.id = aVar;
            aVar32.type = i;
            aVar32.value = aMi;
            dVar.bNb.add(aVar32);
        }
        return dVar;
    }

    public static HashMap<String, jp.live2d.motion.a> z(InputStream inputStream) throws Exception {
        HashMap<String, jp.live2d.motion.a> hashMap = new HashMap<>();
        bvh.a aj = bvh.aj(bvj.I(inputStream));
        bvh.a mT = aj.mT(bMY);
        for (String str : aj.keySet()) {
            if (!bMY.equals(str)) {
                hashMap.put(str, a(mT, aj.mT(str)));
            }
        }
        return hashMap;
    }

    private static d a(bvh.a aVar, bvh.a aVar2) {
        d dVar = new d();
        dVar.rh(aVar2.mT("FADE_IN").rk(1000));
        dVar.ri(aVar2.mT("FADE_OUT").rk(1000));
        bvh.a mT = aVar.mT("PARAMS");
        bvh.a mT2 = aVar2.mT("PARAMS");
        Set keySet = mT2.keySet();
        ArrayList arrayList = new ArrayList();
        Iterator it = keySet.iterator();
        while (it.hasNext()) {
            arrayList.add((String) it.next());
        }
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            String str = (String) arrayList.get(size);
            float bD = mT2.mT(str).bD(0.0f) - mT.mT(str).bD(0.0f);
            a aVar3 = new a();
            aVar3.id = str;
            aVar3.type = 1;
            aVar3.value = bD;
            dVar.bNb.add(aVar3);
        }
        return dVar;
    }
}
