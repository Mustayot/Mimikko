/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bty
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bty.smali
 * ========================================================================= */
package def;

import def.bun;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import javax.microedition.khronos.opengles.GL10;

/* loaded from: classes3.dex */
public class bty extends bun {
    static final int a = 32;
    static final int b = 9999;
    static FloatBuffer dMo;
    static FloatBuffer dMp;
    static ShortBuffer dMq;
    private int[] dMm = new int[32];
    GL10 dMn;

    public bty() {
        dMo = rd(256);
        dMp = rd(256);
        dMq = re(256);
    }

    private static FloatBuffer b(FloatBuffer floatBuffer, float[] fArr) {
        if (floatBuffer == null || floatBuffer.capacity() < fArr.length) {
            floatBuffer = rd(fArr.length * 2);
        } else {
            floatBuffer.clear();
        }
        floatBuffer.put(fArr);
        floatBuffer.position(0);
        return floatBuffer;
    }

    private static ShortBuffer b(ShortBuffer shortBuffer, short[] sArr) {
        if (shortBuffer == null || shortBuffer.capacity() < sArr.length) {
            shortBuffer = re(sArr.length * 2);
        } else {
            shortBuffer.clear();
        }
        shortBuffer.put(sArr);
        shortBuffer.position(0);
        return shortBuffer;
    }

    private static FloatBuffer rd(int i) {
        ByteBuffer allocateDirect = ByteBuffer.allocateDirect(i * 4);
        allocateDirect.order(ByteOrder.nativeOrder());
        return allocateDirect.asFloatBuffer();
    }

    private static ShortBuffer re(int i) {
        return ShortBuffer.allocate(i);
    }

    public void a() {
        for (int i = 0; i < this.dMm.length; i++) {
            if (this.dMm[i] != 0) {
                this.dMn.glDeleteTextures(1, this.dMm, i);
                this.dMm[i] = 0;
            }
        }
    }

    public void a(int i, int i2) {
        int length = this.dMm.length;
        int i3 = i + 1;
        if (length < i3) {
            int[] iArr = new int[Math.max(length * 2, i3 + 10)];
            System.arraycopy(this.dMm, 0, iArr, 0, this.dMm.length);
            this.dMm = iArr;
        }
        this.dMm[i] = i2;
        b(i);
    }

    @Override // def.bun
    public void a(int i, int i2, short[] sArr, float[] fArr, float[] fArr2, float f, int i3) {
        float f2;
        float f3;
        float f4;
        if (f < 0.01d) {
            return;
        }
        GL10 gl10 = this.dMn;
        if (gl10 == null) {
            throw new RuntimeException("描画の前にmodel.setGL( gl )を呼ぶ必要があります");
        }
        if (this.m) {
            gl10.glEnable(2884);
        } else {
            gl10.glDisable(2884);
        }
        gl10.glEnable(3553);
        gl10.glEnable(3042);
        int i4 = 1;
        switch (i3) {
            case 1:
                break;
            case 2:
                i4 = com.mimikko.schedule.utils.audiopicker.d.ddZ;
                r3 = 0;
                break;
            default:
                r3 = this.n ? 1 : 770;
                i4 = 771;
                break;
        }
        gl10.glBlendFunc(r3, i4);
        if (((int) (255.0f * f * this.od)) >= 0) {
        }
        float f5 = ((bun.a) this.dMA.get(i)).a;
        float f6 = ((bun.a) this.dMA.get(i)).b;
        float f7 = ((bun.a) this.dMA.get(i)).c;
        if (this.n) {
            f2 = this.bEG * f * f5;
            f3 = this.k * f * f6;
            f4 = this.oe * f;
        } else {
            f2 = this.bEG * f5;
            f3 = this.k * f6;
            f4 = this.oe;
        }
        gl10.glColor4f(f2, f3, f4 * f7, this.od * f);
        gl10.glBindTexture(3553, this.dMm[i]);
        gl10.glEnableClientState(32888);
        gl10.glEnableClientState(32884);
        dMo = b(dMo, fArr2);
        gl10.glTexCoordPointer(2, 5126, 0, dMo);
        dMp = b(dMp, fArr);
        gl10.glVertexPointer(2, 5126, 0, dMp);
        dMq = b(dMq, sArr);
        gl10.glDrawElements(4, i2, 5123, dMq);
    }

    public void a(GL10 gl10) {
        this.dMn = gl10;
    }

    @Override // def.bun
    public int aLg() {
        int length = this.dMm.length;
        for (int i = this.h; i < length; i++) {
            if (this.dMm[i] < 1) {
                this.dMm[i] = b;
                return i;
            }
        }
        int[] iArr = new int[length * 2];
        System.arraycopy(this.dMm, 0, iArr, 0, this.dMm.length);
        this.dMm = iArr;
        this.dMm[length] = b;
        return length;
    }

    @Override // def.bun
    public void aLw() {
        this.dMn.glFrontFace(2304);
    }

    @Override // def.bun
    public void qP(int i) {
        if (i < this.dMm.length) {
            this.dMm[i] = 0;
        }
    }
}
