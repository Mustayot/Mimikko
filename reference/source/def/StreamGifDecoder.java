/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pp
 * 原始类名 : StreamGifDecoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.util.Log;
import com.bumptech.glide.load.ImageHeaderParser;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.List;

/* compiled from: StreamGifDecoder.java */
/* loaded from: classes.dex */
public class StreamGifDecoder implements com.bumptech.glide.load.h<InputStream, pi> {
    private static final String TAG = "StreamGifDecoder";
    private final com.bumptech.glide.load.h<ByteBuffer, pi> aGD;
    private final mi ayb;
    private final List<ImageHeaderParser> ays;

    public pp(List<ImageHeaderParser> list, com.bumptech.glide.load.h<ByteBuffer, pi> hVar, mi miVar) {
        this.ays = list;
        this.aGD = hVar;
        this.ayb = miVar;
    }

    @Override // com.bumptech.glide.load.h
    public boolean a(@NonNull InputStream inputStream, @NonNull com.bumptech.glide.load.g gVar) throws IOException {
        return !((Boolean) gVar.a(po.aGC)).booleanValue() && com.bumptech.glide.load.c.a(this.ays, inputStream, this.ayb) == ImageHeaderParser.ImageType.GIF;
    }

    @Override // com.bumptech.glide.load.h
    public com.bumptech.glide.load.engine.t<pi> a(@NonNull InputStream inputStream, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) throws IOException {
        byte[] l = l(inputStream);
        if (l == null) {
            return null;
        }
        return this.aGD.a(ByteBuffer.wrap(l), i, i2, gVar);
    }

    private static byte[] l(InputStream inputStream) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(16384);
        try {
            byte[] bArr = new byte[16384];
            while (true) {
                int read = inputStream.read(bArr);
                if (read != -1) {
                    byteArrayOutputStream.write(bArr, 0, read);
                } else {
                    byteArrayOutputStream.flush();
                    return byteArrayOutputStream.toByteArray();
                }
            }
        } catch (IOException e) {
            if (!Log.isLoggable(TAG, 5)) {
                return null;
            }
            Log.w(TAG, "Error reading data from stream", e);
            return null;
        }
    }
}
