package jp.live2d.motion;

import def.bvi;
import def.bvl;
import java.util.ArrayList;
import java.util.Iterator;
import jp.live2d.ALive2DModel;

/* loaded from: classes2.dex */
public class d {
    boolean b = false;
    ArrayList a = new ArrayList();

    public static class a {
        static int g;
        int h;
        jp.live2d.motion.a dMM = null;
        boolean b = true;
        boolean c = false;
        long d = -1;
        long e = -1;
        long f = -1;

        a() {
            int i = g;
            g = i + 1;
            this.h = i;
        }

        boolean a() {
            return this.c;
        }

        public int aMb() {
            return this.h;
        }

        public void dg(long j) {
            long aMp = bvl.aMp() + j;
            if (this.f < 0 || aMp < this.f) {
                this.f = aMp;
            }
        }
    }

    public int a(jp.live2d.motion.a aVar, boolean z) {
        int size = this.a.size();
        for (int i = 0; i < size; i++) {
            a aVar2 = (a) this.a.get(i);
            if (aVar2 != null) {
                aVar2.dg(aVar2.dMM.aLR());
                if (this.b) {
                    bvi.n("MotionQueueManager[size:%2d]->startMotion() / start fade out (m%d)\n", Integer.valueOf(size), Integer.valueOf(aVar2.h));
                }
            }
        }
        if (aVar == null) {
            return -1;
        }
        a aVar3 = new a();
        aVar3.dMM = aVar;
        this.a.add(aVar3);
        int i2 = aVar3.h;
        if (this.b) {
            bvi.n("MotionQueueManager[size:%2d]->startMotion() / new motion (m%d)\n", Integer.valueOf(size), Integer.valueOf(i2));
        }
        return i2;
    }

    public ArrayList aLY() {
        return this.a;
    }

    public void aLZ() {
        Iterator it = this.a.iterator();
        while (it.hasNext()) {
            a aVar = (a) it.next();
            if (aVar != null) {
                jp.live2d.motion.a aVar2 = aVar.dMM;
            }
            it.remove();
        }
    }

    public void aMa() {
        System.out.printf("-- Dump --\n", new Object[0]);
        for (int i = 0; i < this.a.size(); i++) {
            System.out.printf("MotionQueueEnt[%d] :: %s\n", Integer.valueOf(this.a.size()), ((a) this.a.get(i)).dMM.toString());
        }
    }

    public boolean b(ALive2DModel aLive2DModel) {
        jp.live2d.motion.a aVar;
        try {
            Iterator it = this.a.iterator();
            boolean z = false;
            while (it.hasNext()) {
                a aVar2 = (a) it.next();
                if (aVar2 != null && (aVar = aVar2.dMM) != null) {
                    aVar.a(aLive2DModel, aVar2);
                    if (aVar2.a()) {
                        if (this.b) {
                            bvi.n("MotionQueueManager[size:%2d]->updateParam() / finish motion (m%d)\n", Integer.valueOf(this.a.size() - 1), Integer.valueOf(aVar2.h));
                        }
                        it.remove();
                    }
                    z = true;
                }
                it.remove();
            }
            return z;
        } catch (Exception e) {
            e.printStackTrace();
            return true;
        }
    }

    public void gu(boolean z) {
        this.b = z;
    }

    public boolean isFinished() {
        Iterator it = this.a.iterator();
        while (it.hasNext()) {
            a aVar = (a) it.next();
            if (aVar == null || aVar.dMM == null) {
                it.remove();
            } else if (!aVar.a()) {
                return false;
            }
        }
        return true;
    }

    public boolean rj(int i) {
        Iterator it = this.a.iterator();
        while (it.hasNext()) {
            a aVar = (a) it.next();
            if (aVar != null && aVar.h == i && !aVar.a()) {
                return false;
            }
        }
        return true;
    }
}
