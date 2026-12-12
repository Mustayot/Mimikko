/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amd
 * 原始类名 : V1SchemeUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ApkSignatureSchemeV2Verifier;
import java.io.DataInput;
import java.io.DataOutput;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.channels.FileChannel;
import java.util.Enumeration;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;

/* compiled from: V1SchemeUtil.java */
/* loaded from: classes3.dex */
public class V1SchemeUtil {
    public static void f(File file, String str) throws Exception {
        RandomAccessFile randomAccessFile;
        RandomAccessFile randomAccessFile2;
        if (file == null || !file.exists() || !file.isFile() || str == null || str.isEmpty()) {
            throw new Exception("param error , file : " + file + " , channel : " + str);
        }
        byte[] bytes = str.getBytes("UTF-8");
        amc<ByteBuffer, Long> E = E(file);
        if (E.getFirst().remaining() == 22) {
            System.out.println("file : " + file.getAbsolutePath() + " , has no comment");
            try {
                randomAccessFile2 = new RandomAccessFile(file, "rw");
                try {
                    randomAccessFile2.seek(file.length() - 2);
                    a(bytes.length + 2 + amb.buc.length, randomAccessFile2);
                    randomAccessFile2.write(bytes);
                    a(bytes.length, randomAccessFile2);
                    randomAccessFile2.write(amb.buc);
                    randomAccessFile2.close();
                } catch (Throwable th) {
                    th = th;
                    if (randomAccessFile2 != null) {
                        randomAccessFile2.close();
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
                randomAccessFile2 = null;
            }
        } else {
            System.out.println("file : " + file.getAbsolutePath() + " , has comment");
            if (D(file)) {
                try {
                    String C = C(file);
                    if (C != null) {
                        file.delete();
                        throw new R("file : " + file.getAbsolutePath() + " has a channel : " + C + ", only ignore");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            int m = amg.m(E.getFirst(), 20);
            int length = bytes.length + m + 2 + amb.buc.length;
            try {
                randomAccessFile = new RandomAccessFile(file, "rw");
                try {
                    randomAccessFile.seek((E.getSecond().longValue() + 22) - 2);
                    a(length, randomAccessFile);
                    randomAccessFile.seek(E.getSecond().longValue() + 22 + m);
                    randomAccessFile.write(bytes);
                    a(bytes.length, randomAccessFile);
                    randomAccessFile.write(amb.buc);
                    randomAccessFile.close();
                } catch (Throwable th3) {
                    th = th3;
                    if (randomAccessFile != null) {
                        randomAccessFile.close();
                    }
                    throw th;
                }
            } catch (Throwable th4) {
                th = th4;
                randomAccessFile = null;
            }
        }
    }

    public static String C(File file) throws Exception {
        RandomAccessFile randomAccessFile;
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
            try {
                long length = randomAccessFile.length();
                byte[] bArr = new byte[amb.buc.length];
                long length2 = length - amb.buc.length;
                randomAccessFile.seek(length2);
                randomAccessFile.readFully(bArr);
                if (P(bArr)) {
                    long j = length2 - 2;
                    randomAccessFile.seek(j);
                    int a2 = a(randomAccessFile);
                    if (a2 > 0) {
                        randomAccessFile.seek(j - a2);
                        byte[] bArr2 = new byte[a2];
                        randomAccessFile.readFully(bArr2);
                        String str = new String(bArr2, "UTF-8");
                        randomAccessFile.close();
                        return str;
                    }
                    throw new Exception("zip channel info not found");
                }
                throw new Exception("zip v1 magic not found");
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

    private static void a(int i, DataOutput dataOutput) throws IOException {
        ByteBuffer order = ByteBuffer.allocate(2).order(ByteOrder.LITTLE_ENDIAN);
        order.putShort((short) i);
        dataOutput.write(order.array());
    }

    private static short a(DataInput dataInput) throws IOException {
        byte[] bArr = new byte[2];
        dataInput.readFully(bArr);
        return ByteBuffer.wrap(bArr).order(ByteOrder.LITTLE_ENDIAN).getShort(0);
    }

    public static boolean D(File file) throws IOException {
        RandomAccessFile randomAccessFile;
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
            try {
                long length = randomAccessFile.length();
                byte[] bArr = new byte[amb.buc.length];
                randomAccessFile.seek(length - amb.buc.length);
                randomAccessFile.readFully(bArr);
                boolean P = P(bArr);
                randomAccessFile.close();
                return P;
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

    private static boolean P(byte[] bArr) {
        if (bArr.length != amb.buc.length) {
            return false;
        }
        for (int i = 0; i < amb.buc.length; i++) {
            if (bArr[i] != amb.buc[i]) {
                return false;
            }
        }
        return true;
    }

    public static amc<ByteBuffer, Long> E(File file) throws IOException, amf.b {
        RandomAccessFile randomAccessFile;
        if (file == null || !file.exists() || !file.isFile()) {
            return null;
        }
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
            try {
                amc<ByteBuffer, Long> b = amf.b(randomAccessFile);
                if (amg.b(randomAccessFile, b.getSecond().longValue())) {
                    throw new ApkSignatureSchemeV2Verifier.b("ZIP64 APK not supported");
                }
                randomAccessFile.close();
                return b;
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

    public static void b(File file, File file2) throws IOException {
        FileChannel fileChannel;
        if (!file2.exists()) {
            file2.createNewFile();
        }
        FileChannel fileChannel2 = null;
        try {
            FileChannel channel = new FileInputStream(file).getChannel();
            try {
                fileChannel = new FileOutputStream(file2).getChannel();
                try {
                    fileChannel.transferFrom(channel, 0L, channel.size());
                    if (channel != null) {
                        channel.close();
                    }
                    if (fileChannel != null) {
                        fileChannel.close();
                    }
                } catch (Throwable th) {
                    fileChannel2 = channel;
                    th = th;
                    if (fileChannel2 != null) {
                        fileChannel2.close();
                    }
                    if (fileChannel != null) {
                        fileChannel.close();
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                fileChannel2 = channel;
                th = th2;
                fileChannel = null;
            }
        } catch (Throwable th3) {
            th = th3;
            fileChannel = null;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:8:0x0028, code lost:
    
        r1 = r0.getJarEntry(r3.getName());
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean F(File file) {
        try {
            JarFile jarFile = new JarFile(file);
            JarEntry jarEntry = jarFile.getJarEntry("META-INF/MANIFEST.MF");
            JarEntry jarEntry2 = null;
            Enumeration<JarEntry> entries = jarFile.entries();
            while (true) {
                if (!entries.hasMoreElements()) {
                    break;
                }
                JarEntry nextElement = entries.nextElement();
                if (nextElement.getName().matches("META-INF/\\w+\\.SF")) {
                    break;
                }
            }
            return (jarEntry == null || jarEntry2 == null) ? false : true;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    /* compiled from: V1SchemeUtil.java */
    public static class R extends Exception {
        static final long serialVersionUID = -3387516993124229949L;

        public a() {
        }

        public a(String str) {
            super(str);
        }
    }
}
