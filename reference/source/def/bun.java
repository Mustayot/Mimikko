/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bun
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bun.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;
import java.util.List;
import jp.live2d.Live2D;

/* loaded from: classes3.dex */
public abstract class bun {
    public static final int g = 32;
    protected int h = 32;
    protected float od = 1.0f;
    protected float bEG = 1.0f;
    protected float k = 1.0f;
    protected float oe = 1.0f;
    protected boolean m = false;
    protected boolean n = true;
    protected int o = -1;
    protected float[] dLV = new float[16];
    protected List dMA = new ArrayList();

    public static class a {
        public float a = 1.0f;
        public float b = 1.0f;
        public float c = 1.0f;
        public float d = 1.0f;
    }

    void a(int i) {
        this.o = i;
    }

    public void a(int i, float f, float f2, float f3, float f4) {
        if (i < this.dMA.size()) {
            a aVar = (a) this.dMA.get(i);
            aVar.a = f;
            aVar.b = f2;
            aVar.c = f3;
            aVar.d = f4;
        }
    }

    public abstract void a(int i, int i2, short[] sArr, float[] fArr, float[] fArr2, float f, int i3);

    public int aLg() {
        if (!Live2D.dLy) {
            return -1;
        }
        System.out.printf("オーバーライドする必要があります @generateModelTextureNo()", new Object[0]);
        return -1;
    }

    public boolean aLm() {
        return this.n;
    }

    public void aLw() {
    }

    int b() {
        return this.o;
    }

    protected void b(int i) {
        while (this.dMA.size() < i + 1) {
            this.dMA.add(new a());
        }
    }

    public void e(float[] fArr) {
        if (fArr.length != 16) {
            return;
        }
        for (int i = 0; i < 16; i++) {
            this.dLV[i] = fArr[i];
        }
    }

    public void gs(boolean z) {
        this.n = z;
    }

    public void gt(boolean z) {
        this.m = z;
    }

    public void l(float f, float f2, float f3, float f4) {
        if (f < 0.0f) {
            f = 0.0f;
        } else if (f > 1.0f) {
            f = 1.0f;
        }
        if (f2 < 0.0f) {
            f2 = 0.0f;
        } else if (f2 > 1.0f) {
            f2 = 1.0f;
        }
        if (f3 < 0.0f) {
            f3 = 0.0f;
        } else if (f3 > 1.0f) {
            f3 = 1.0f;
        }
        if (f4 < 0.0f) {
            f4 = 0.0f;
        } else if (f4 > 1.0f) {
            f4 = 1.0f;
        }
        this.od = f;
        this.bEG = f2;
        this.k = f3;
        this.oe = f4;
    }

    public void qP(int i) {
        if (Live2D.dLy) {
            System.out.printf("オーバーライドする必要があります @releaseModelTextureNo()", new Object[0]);
        }
    }
}
