/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.btx
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/btx.smali
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.opengl.GLUtils;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.ShortBuffer;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;

/* loaded from: classes3.dex */
public class btx {
    static final int d = 999;
    static FloatBuffer dMi;
    static FloatBuffer dMj;
    static ShortBuffer dMk;
    static FloatBuffer dMl;
    static int e;
    static ByteBuffer g;
    static float[] h = new float[8];
    static byte[] i = new byte[16];

    public static int a(GL10 gl10, Context context, String str, boolean z) {
        return a(gl10, context.getAssets().open(str), z);
    }

    public static int a(GL10 gl10, Bitmap bitmap) {
        return a(gl10, bitmap, true);
    }

    public static int a(GL10 gl10, Bitmap bitmap, boolean z) {
        int height = bitmap.getHeight();
        int width = bitmap.getWidth();
        int e2 = e(gl10);
        gl10.glBindTexture(3553, e2);
        try {
            ((GL11) gl10).glTexParameteri(3553, 33169, 1);
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        gl10.glTexParameterf(3553, 10241, 9729.0f);
        gl10.glTexParameterf(3553, 10241, 9987.0f);
        gl10.glTexParameterf(3553, 10240, 9729.0f);
        gl10.glTexParameterf(3553, 10242, 33071.0f);
        gl10.glTexParameterf(3553, 10243, 33071.0f);
        gl10.glTexEnvf(8960, 8704, 8448.0f);
        Bitmap bitmap2 = bitmap;
        int i2 = 0;
        while (height >= 1 && width >= 1) {
            GLUtils.texImage2D(3553, i2, bitmap2, 0);
            if (height != 1 && width != 1) {
                i2++;
                height /= 2;
                width /= 2;
                Bitmap createScaledBitmap = Bitmap.createScaledBitmap(bitmap2, width, height, true);
                if (z || bitmap2 != bitmap) {
                    bitmap2.recycle();
                }
                bitmap2 = createScaledBitmap;
            } else if (z || bitmap2 != bitmap) {
                bitmap2.recycle();
            }
        }
        return e2;
    }

    public static int a(GL10 gl10, InputStream inputStream, boolean z) {
        Bitmap decodeStream = BitmapFactory.decodeStream(inputStream);
        if (z) {
            return a(gl10, decodeStream);
        }
        int e2 = e(gl10);
        gl10.glBindTexture(3553, e2);
        gl10.glTexParameterf(3553, 10241, 9729.0f);
        gl10.glTexParameterf(3553, 10240, 9729.0f);
        gl10.glTexParameterf(3553, 10242, 33071.0f);
        gl10.glTexParameterf(3553, 10243, 33071.0f);
        gl10.glTexEnvf(8960, 8704, 8448.0f);
        GLUtils.texImage2D(3553, 0, decodeStream, 0);
        decodeStream.recycle();
        return e2;
    }

    public static ByteBuffer a(ByteBuffer byteBuffer, byte[] bArr) {
        if (byteBuffer == null || byteBuffer.capacity() < bArr.length) {
            byteBuffer = jx(bArr.length * 2);
        } else {
            byteBuffer.clear();
        }
        byteBuffer.put(bArr);
        byteBuffer.position(0);
        return byteBuffer;
    }

    public static FloatBuffer a(FloatBuffer floatBuffer, float[] fArr) {
        if (floatBuffer == null || floatBuffer.capacity() < fArr.length) {
            floatBuffer = jv(fArr.length * 2);
        } else {
            floatBuffer.clear();
        }
        floatBuffer.put(fArr);
        floatBuffer.position(0);
        return floatBuffer;
    }

    public static void a(GL10 gl10, float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, int i2) {
        a(gl10, f, f2, f5 - f, f4, i2);
        float f9 = f5 + f7;
        a(gl10, f9, f2, (f + f3) - f9, f4, i2);
        a(gl10, f5, f2, f7, f6 - f2, i2);
        float f10 = f6 + f8;
        a(gl10, f5, f10, f7, (f2 + f4) - f10, i2);
    }

    public static void a(GL10 gl10, float f, float f2, float f3, float f4, int i2) {
        if (f3 == 0.0f || f4 == 0.0f) {
            return;
        }
        h[0] = f;
        h[1] = f2;
        float f5 = f3 + f;
        h[2] = f5;
        h[3] = f2;
        h[4] = f;
        float f6 = f2 + f4;
        h[5] = f6;
        h[6] = f5;
        h[7] = f6;
        byte b = (byte) ((i2 >> 16) & 255);
        i[0] = b;
        i[4] = b;
        i[8] = b;
        i[12] = b;
        byte b2 = (byte) ((i2 >> 8) & 255);
        i[1] = b2;
        i[5] = b2;
        i[9] = b2;
        i[13] = b2;
        byte b3 = (byte) (i2 & 255);
        i[2] = b3;
        i[6] = b3;
        i[10] = b3;
        i[14] = b3;
        byte b4 = (byte) ((i2 >> 24) & 255);
        i[3] = b4;
        i[7] = b4;
        i[11] = b4;
        i[15] = b4;
        dMl = a(dMl, h);
        g = a(g, i);
        gl10.glDisable(3553);
        gl10.glEnableClientState(32884);
        gl10.glEnableClientState(32886);
        gl10.glVertexPointer(2, 5126, 0, dMl);
        gl10.glColorPointer(4, 5121, 0, g);
        gl10.glDrawArrays(5, 0, 4);
        gl10.glDisableClientState(32886);
        gl10.glDisableClientState(32884);
    }

    public static void a(GL10 gl10, int i2, float f, float f2, float f3, float f4) {
        a(gl10, i2, f, f2, f3, f4, 0.0f, 0.0f, 1.0f, 1.0f);
    }

    public static void a(GL10 gl10, int i2, float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8) {
        float f9 = f5 + f7;
        float f10 = f6 + f8;
        float f11 = f + f3;
        float f12 = f2 + f4;
        dMi = a(dMi, new float[]{f5, f6, f9, f6, f9, f10, f5, f10});
        dMj = a(dMj, new float[]{f, f2, f11, f2, f11, f12, f, f12});
        dMk = b(dMk, new short[]{0, 1, 2, 0, 2, 3});
        gl10.glTexCoordPointer(2, 5126, 0, dMi);
        gl10.glVertexPointer(2, 5126, 0, dMj);
        gl10.glBindTexture(3553, i2);
        gl10.glDrawElements(4, 6, 5123, dMk);
    }

    private static ShortBuffer b(ShortBuffer shortBuffer, short[] sArr) {
        if (shortBuffer == null || shortBuffer.capacity() < sArr.length) {
            shortBuffer = jw(sArr.length * 2);
        } else {
            shortBuffer.clear();
        }
        shortBuffer.clear();
        shortBuffer.put(sArr);
        shortBuffer.position(0);
        return shortBuffer;
    }

    public static int e(GL10 gl10) {
        int i2 = 0;
        int i3 = 0;
        while (true) {
            if (i2 < 999) {
                int[] iArr = new int[1];
                gl10.glGenTextures(1, iArr, 0);
                int i4 = iArr[0];
                if (i4 >= 0) {
                    i3 = i4;
                    break;
                }
                gl10.glDeleteTextures(1, iArr, 0);
                i2++;
                i3 = i4;
            } else {
                break;
            }
        }
        if (i2 != 999) {
            return i3;
        }
        bvi.error("gen texture loops over 999times @UtOpenGL", new Object[0]);
        return 0;
    }

    public static FloatBuffer jv(int i2) {
        ByteBuffer allocateDirect = ByteBuffer.allocateDirect(i2 * 4);
        allocateDirect.order(ByteOrder.nativeOrder());
        return allocateDirect.asFloatBuffer();
    }

    public static ShortBuffer jw(int i2) {
        ByteBuffer allocateDirect = ByteBuffer.allocateDirect(i2 * 4);
        allocateDirect.order(ByteOrder.nativeOrder());
        return allocateDirect.asShortBuffer();
    }

    public static ByteBuffer jx(int i2) {
        ByteBuffer allocateDirect = ByteBuffer.allocateDirect(i2 * 4);
        allocateDirect.order(ByteOrder.nativeOrder());
        return allocateDirect;
    }
}
