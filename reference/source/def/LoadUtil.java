/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aui
 * 原始类名 : LoadUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aui.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.opengl.GLUtils;
import java.io.IOException;
import java.io.InputStream;
import javax.microedition.khronos.opengles.GL10;
import javax.microedition.khronos.opengles.GL11;

/* compiled from: LoadUtil.java */
/* loaded from: classes3.dex */
public class LoadUtil {
    static final int bPR = 999;

    public static int a(GL10 gl10, InputStream inputStream, boolean z) throws IOException {
        Bitmap decodeStream = BitmapFactory.decodeStream(auc.Yt().D(inputStream));
        if (z) {
            return a(gl10, decodeStream);
        }
        int e = e(gl10);
        gl10.glBindTexture(3553, e);
        gl10.glTexParameterf(3553, 10241, 9729.0f);
        gl10.glTexParameterf(3553, 10240, 9729.0f);
        gl10.glTexParameterf(3553, 10242, 33071.0f);
        gl10.glTexParameterf(3553, 10243, 33071.0f);
        gl10.glTexEnvf(8960, 8704, 8448.0f);
        GLUtils.texImage2D(3553, 0, decodeStream, 0);
        decodeStream.recycle();
        return e;
    }

    public static int e(GL10 gl10) {
        int i = 0;
        int i2 = 0;
        while (true) {
            if (i >= 999) {
                break;
            }
            int[] iArr = {0};
            gl10.glGenTextures(1, iArr, 0);
            int i3 = iArr[0];
            if (i3 >= 0) {
                i2 = i3;
                break;
            }
            gl10.glDeleteTextures(1, iArr, 0);
            i++;
            i2 = i3;
        }
        if (i != 999) {
            return i2;
        }
        bvi.error("gen texture loops over 999times @UtOpenGL", new Object[0]);
        return 0;
    }

    public static int a(GL10 gl10, Bitmap bitmap) {
        return a(gl10, bitmap, true);
    }

    public static int a(GL10 gl10, Bitmap bitmap, boolean z) {
        int height = bitmap.getHeight();
        int width = bitmap.getWidth();
        int e = e(gl10);
        gl10.glBindTexture(3553, e);
        try {
            ((GL11) gl10).glTexParameteri(3553, 33169, 1);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        gl10.glTexParameterf(3553, 10241, 9729.0f);
        gl10.glTexParameterf(3553, 10241, 9987.0f);
        gl10.glTexParameterf(3553, 10240, 9729.0f);
        gl10.glTexParameterf(3553, 10242, 33071.0f);
        gl10.glTexParameterf(3553, 10243, 33071.0f);
        gl10.glTexEnvf(8960, 8704, 8448.0f);
        Bitmap bitmap2 = bitmap;
        int i = 0;
        while (height >= 1 && width >= 1) {
            GLUtils.texImage2D(3553, i, bitmap2, 0);
            if (height != 1 && width != 1) {
                i++;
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
        return e;
    }
}
