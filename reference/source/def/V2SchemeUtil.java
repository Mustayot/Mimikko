/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ame
 * 原始类名 : V2SchemeUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ame.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ApkSignatureSchemeV2Verifier;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.LinkedHashMap;
import java.util.Map;

/* compiled from: V2SchemeUtil.java */
/* loaded from: classes3.dex */
public class V2SchemeUtil {
    public static Map<Integer, ByteBuffer> Y(ByteBuffer byteBuffer) throws ApkSignatureSchemeV2Verifier.b {
        amf.ac(byteBuffer);
        ByteBuffer a = amf.a(byteBuffer, 8, byteBuffer.capacity() - 24);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i = 0;
        while (a.hasRemaining()) {
            i++;
            if (a.remaining() < 8) {
                throw new ApkSignatureSchemeV2Verifier.b("Insufficient data to read size of APK Signing Block entry #" + i);
            }
            long j = a.getLong();
            if (j < 4 || j > 2147483647L) {
                throw new ApkSignatureSchemeV2Verifier.b("APK Signing Block entry #" + i + " size out of range: " + j);
            }
            int i2 = (int) j;
            int position = a.position() + i2;
            if (i2 > a.remaining()) {
                throw new ApkSignatureSchemeV2Verifier.b("APK Signing Block entry #" + i + " size out of range: " + i2 + ", available: " + a.remaining());
            }
            int i3 = a.getInt();
            linkedHashMap.put(Integer.valueOf(i3), amf.l(a, i2 - 4));
            if (i3 == 1896449818) {
                System.out.println("find V2 signature block Id : 1896449818");
            }
            a.position(position);
        }
        if (!linkedHashMap.isEmpty()) {
            return linkedHashMap;
        }
        throw new ApkSignatureSchemeV2Verifier.b("not have Id-Value Pair in APK Signing Block entry #" + i);
    }

    public static ByteBuffer G(File file) throws ApkSignatureSchemeV2Verifier.b, IOException {
        RandomAccessFile randomAccessFile;
        if (file == null || !file.exists() || !file.isFile()) {
            return null;
        }
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
            try {
                amc<ByteBuffer, Long> b = amf.b(randomAccessFile);
                ByteBuffer first = b.getFirst();
                long longValue = b.getSecond().longValue();
                if (amg.b(randomAccessFile, longValue)) {
                    throw new ApkSignatureSchemeV2Verifier.b("ZIP64 APK not supported");
                }
                ByteBuffer first2 = amf.a(randomAccessFile, amf.e(first, longValue)).getFirst();
                randomAccessFile.close();
                return first2;
            } catch (Throwable th) {
                th = th;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            randomAccessFile = null;
        }
    }

    public static ama a(File file, boolean z) throws IOException, amf.b {
        RandomAccessFile randomAccessFile;
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
            try {
                amc<ByteBuffer, Long> b = amf.b(randomAccessFile);
                ByteBuffer first = b.getFirst();
                long longValue = b.getSecond().longValue();
                if (amg.b(randomAccessFile, longValue)) {
                    throw new ApkSignatureSchemeV2Verifier.b("ZIP64 APK not supported");
                }
                long e = amf.e(first, longValue);
                amc<ByteBuffer, Long> a = amf.a(randomAccessFile, e);
                amc<ByteBuffer, Long> a2 = a(randomAccessFile, e, (int) (longValue - e));
                ama amaVar = new ApkSectionInfo();
                amaVar.lowMemory = z;
                amaVar.btU = file.length();
                if (!z) {
                    amaVar.btV = a(randomAccessFile, (int) a.getSecond().longValue());
                }
                amaVar.btW = a;
                amaVar.btX = a2;
                amaVar.btY = b;
                amaVar.Rs();
                System.out.println("baseApk : " + file.getAbsolutePath() + "\nApkSectionInfo = " + amaVar);
                randomAccessFile.close();
                return amaVar;
            } catch (Throwable th) {
                th = th;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
            randomAccessFile = null;
        }
    }

    public static amc<ByteBuffer, Long> a(RandomAccessFile randomAccessFile, long j, int i) throws IOException {
        return amc.i(b(randomAccessFile, j, i), Long.valueOf(j));
    }

    public static amc<ByteBuffer, Long> a(RandomAccessFile randomAccessFile, int i) throws IOException {
        return amc.i(b(randomAccessFile, 0L, i), 0L);
    }

    private static ByteBuffer b(RandomAccessFile randomAccessFile, long j, int i) throws IOException {
        ByteBuffer allocate = ByteBuffer.allocate(i);
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        randomAccessFile.seek(j);
        randomAccessFile.readFully(allocate.array(), allocate.arrayOffset(), allocate.capacity());
        return allocate;
    }

    public static ByteBuffer o(Map<Integer, ByteBuffer> map) {
        if (map == null || map.isEmpty()) {
            throw new RuntimeException("getNewApkV2SchemeBlock , id value pair is empty");
        }
        long j = 24;
        while (map.entrySet().iterator().hasNext()) {
            j += r2.next().getValue().remaining() + 12;
        }
        ByteBuffer allocate = ByteBuffer.allocate((int) (8 + j));
        allocate.order(ByteOrder.LITTLE_ENDIAN);
        allocate.putLong(j);
        for (Map.Entry<Integer, ByteBuffer> entry : map.entrySet()) {
            ByteBuffer value = entry.getValue();
            allocate.putLong(value.remaining() + 4);
            allocate.putInt(entry.getKey().intValue());
            allocate.put(value.array(), value.arrayOffset() + value.position(), value.remaining());
        }
        allocate.putLong(j);
        allocate.putLong(amf.but);
        allocate.putLong(amf.bus);
        if (allocate.remaining() > 0) {
            throw new RuntimeException("generateNewApkV2SchemeBlock error");
        }
        allocate.flip();
        return allocate;
    }

    public static boolean dm(String str) throws Exception {
        return amf.dn(str);
    }

    public static boolean H(File file) {
        try {
            return Y(G(file)).containsKey(Integer.valueOf(amf.buv));
        } catch (amf.b unused) {
            System.out.println("APK : " + file.getAbsolutePath() + " not have apk signature block");
            return false;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }
}
