/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqm
 * 原始类名 : DiskLruCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.BufferedWriter;
import java.io.Closeable;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.concurrent.Callable;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/* compiled from: DiskLruCache.java */
/* loaded from: classes3.dex */
public final class DiskLruCache implements Closeable {
    private static Pattern a = Pattern.compile("[a-z0-9_-]{1,120}");
    private static final OutputStream bCX = new OutputStream() { // from class: def.aqm.2
        @Override // java.io.OutputStream
        public final void write(int i) throws IOException {
        }
    };
    private final File b;
    private final File bCQ;
    private final File bCR;
    private Writer bCS;
    private aqn bCU;
    private final File d;
    private final int f;
    private long g;
    private final int h;
    private int l;
    private long i = 0;
    private final LinkedHashMap<String, c> bCT = new LinkedHashMap<>(0, 0.75f, true);
    private long n = 0;
    private ThreadPoolExecutor bCV = new ThreadPoolExecutor(0, 1, 60, TimeUnit.SECONDS, new LinkedBlockingQueue());
    private final Callable<Void> bCW = new Callable<Void>() { // from class: def.aqm.1
        /* JADX INFO: Access modifiers changed from: private */
        @Override // java.util.concurrent.Callable
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void call() throws Exception {
            synchronized (aqm.this) {
                if (aqm.this.bCS == null) {
                    return null;
                }
                aqm.this.i();
                if (aqm.this.g()) {
                    aqm.this.f();
                    aqm.a(aqm.this, 0);
                }
                return null;
            }
        }
    };

    /* compiled from: DiskLruCache.java */
    public final class R {
        private final c bCZ;
        private final boolean[] bDa;
        private boolean c;

        /* compiled from: DiskLruCache.java */
        /* renamed from: def.aqm$a$a, reason: collision with other inner class name */
        class C0135a extends FilterOutputStream {
            private C0135a(OutputStream outputStream) {
                super(outputStream);
            }

            /* synthetic */ C0135a(a aVar, OutputStream outputStream, byte b) {
                this(outputStream);
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
            public final void close() {
                try {
                    this.out.close();
                } catch (IOException unused) {
                    a.b(a.this, true);
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream, java.io.Flushable
            public final void flush() {
                try {
                    this.out.flush();
                } catch (IOException unused) {
                    a.b(a.this, true);
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public final void write(int i) {
                try {
                    this.out.write(i);
                } catch (IOException unused) {
                    a.b(a.this, true);
                }
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public final void write(byte[] bArr, int i, int i2) {
                try {
                    this.out.write(bArr, i, i2);
                } catch (IOException unused) {
                    a.b(a.this, true);
                }
            }
        }

        private a(c cVar) {
            this.bCZ = cVar;
            this.bDa = cVar.c ? null : new boolean[aqm.this.h];
        }

        /* synthetic */ a(aqm aqmVar, c cVar, byte b) {
            this(cVar);
        }

        static /* synthetic */ boolean b(a aVar, boolean z) {
            aVar.c = true;
            return true;
        }

        public final void a() throws IOException {
            if (!this.c) {
                aqm.this.a(this, true);
            } else {
                aqm.this.a(this, false);
                aqm.this.c(this.bCZ.a);
            }
        }

        public final void b() throws IOException {
            aqm.this.a(this, false);
        }

        public final OutputStream iW(int i) throws IOException {
            FileOutputStream fileOutputStream;
            C0135a c0135a;
            byte b = 0;
            if (aqm.this.h <= 0) {
                throw new IllegalArgumentException("Expected index 0 to be greater than 0 and less than the maximum value count of " + aqm.this.h);
            }
            synchronized (aqm.this) {
                if (this.bCZ.bDf != this) {
                    throw new IllegalStateException();
                }
                if (!this.bCZ.c) {
                    this.bDa[0] = true;
                }
                File iZ = this.bCZ.iZ(0);
                try {
                    fileOutputStream = new FileOutputStream(iZ);
                } catch (FileNotFoundException unused) {
                    aqm.this.b.mkdirs();
                    try {
                        fileOutputStream = new FileOutputStream(iZ);
                    } catch (FileNotFoundException unused2) {
                        return aqm.bCX;
                    }
                }
                c0135a = new C0135a(this, fileOutputStream, b);
            }
            return c0135a;
        }
    }

    /* compiled from: DiskLruCache.java */
    public final class ArchTaskExecutor implements Closeable {
        private final InputStream[] bDd;

        private b(aqm aqmVar, String str, long j, InputStream[] inputStreamArr, long[] jArr) {
            this.bDd = inputStreamArr;
        }

        /* synthetic */ b(aqm aqmVar, String str, long j, InputStream[] inputStreamArr, long[] jArr, byte b) {
            this(aqmVar, str, j, inputStreamArr, jArr);
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            for (InputStream inputStream : this.bDd) {
                aqp.a(inputStream);
            }
        }

        public final InputStream iX(int i) {
            return this.bDd[0];
        }
    }

    /* compiled from: DiskLruCache.java */
    final class DefaultTaskExecutor {
        private final String a;
        private final long[] bDe;
        private a bDf;
        private boolean c;
        private long e;

        private c(String str) {
            this.a = str;
            this.bDe = new long[aqm.this.h];
        }

        /* synthetic */ c(aqm aqmVar, String str, byte b) {
            this(str);
        }

        static /* synthetic */ void a(c cVar, String[] strArr) throws IOException {
            if (strArr.length != aqm.this.h) {
                throw c(strArr);
            }
            for (int i = 0; i < strArr.length; i++) {
                try {
                    cVar.bDe[i] = Long.parseLong(strArr[i]);
                } catch (NumberFormatException unused) {
                    throw c(strArr);
                }
            }
        }

        static /* synthetic */ boolean a(c cVar, boolean z) {
            cVar.c = true;
            return true;
        }

        private static IOException c(String[] strArr) throws IOException {
            throw new IOException("unexpected journal line: " + Arrays.toString(strArr));
        }

        public final String a() throws IOException {
            StringBuilder sb = new StringBuilder();
            for (long j : this.bDe) {
                sb.append(' ');
                sb.append(j);
            }
            return sb.toString();
        }

        public final File iY(int i) {
            return new File(aqm.this.b, this.a + "." + i);
        }

        public final File iZ(int i) {
            return new File(aqm.this.b, this.a + "." + i + ".tmp");
        }
    }

    private aqm(File file, int i, int i2, long j) {
        this.b = file;
        this.f = i;
        this.bCQ = new File(file, "journal");
        this.d = new File(file, "journal.tmp");
        this.bCR = new File(file, "journal.bkp");
        this.h = i2;
        this.g = j;
    }

    static /* synthetic */ int a(aqm aqmVar, int i) {
        aqmVar.l = 0;
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void a(a aVar, boolean z) throws IOException {
        c cVar = aVar.bCZ;
        if (cVar.bDf != aVar) {
            throw new IllegalStateException();
        }
        if (z && !cVar.c) {
            for (int i = 0; i < this.h; i++) {
                if (!aVar.bDa[i]) {
                    aVar.b();
                    throw new IllegalStateException("Newly created entry didn't create value for index " + i);
                }
                if (!cVar.iZ(i).exists()) {
                    aVar.b();
                    return;
                }
            }
        }
        for (int i2 = 0; i2 < this.h; i2++) {
            File iZ = cVar.iZ(i2);
            if (!z) {
                a(iZ);
            } else if (iZ.exists()) {
                File iY = cVar.iY(i2);
                iZ.renameTo(iY);
                long j = cVar.bDe[i2];
                long length = iY.length();
                cVar.bDe[i2] = length;
                this.i = (this.i - j) + length;
            }
        }
        this.l++;
        cVar.bDf = null;
        if (cVar.c || z) {
            c.a(cVar, true);
            this.bCS.write("CLEAN " + cVar.a + cVar.a() + '\n');
            if (z) {
                long j2 = this.n;
                this.n = 1 + j2;
                cVar.e = j2;
            }
        } else {
            this.bCT.remove(cVar.a);
            this.bCS.write("REMOVE " + cVar.a + '\n');
        }
        this.bCS.flush();
        if (this.i > this.g || g()) {
            this.bCV.submit(this.bCW);
        }
    }

    private static void a(File file) throws IOException {
        if (file.exists() && !file.delete()) {
            throw new IOException();
        }
    }

    public static aqm b(File file, int i, int i2, long j) throws IOException {
        if (j <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        File file2 = new File(file, "journal.bkp");
        if (file2.exists()) {
            File file3 = new File(file, "journal");
            if (file3.exists()) {
                file2.delete();
            } else {
                b(file2, file3, false);
            }
        }
        aqm aqmVar = new DiskLruCache(file, 1, 1, j);
        if (aqmVar.bCQ.exists()) {
            try {
                aqmVar.d();
                aqmVar.e();
                aqmVar.bCS = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(aqmVar.bCQ, true), aqp.bDj));
                return aqmVar;
            } catch (Throwable unused) {
                aqmVar.close();
                aqp.a(aqmVar.b);
            }
        }
        file.mkdirs();
        aqm aqmVar2 = new DiskLruCache(file, 1, 1, j);
        aqmVar2.f();
        return aqmVar2;
    }

    private static void b(File file, File file2, boolean z) throws IOException {
        if (z) {
            a(file2);
        }
        if (!file.renameTo(file2)) {
            throw new IOException();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:49:0x00f4, code lost:
    
        throw new java.io.IOException("unexpected journal line: " + r3);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void d() throws IOException {
        String substring;
        aqo aqoVar = new StrictLineReader(new FileInputStream(this.bCQ), aqp.bDj);
        try {
            String a2 = aqoVar.a();
            String a3 = aqoVar.a();
            String a4 = aqoVar.a();
            String a5 = aqoVar.a();
            String a6 = aqoVar.a();
            if (!"libcore.io.DiskLruCache".equals(a2) || !"1".equals(a3) || !Integer.toString(this.f).equals(a4) || !Integer.toString(this.h).equals(a5) || !"".equals(a6)) {
                throw new IOException("unexpected journal header: [" + a2 + ", " + a3 + ", " + a5 + ", " + a6 + "]");
            }
            byte b2 = 0;
            int i = 0;
            while (true) {
                try {
                    String a7 = aqoVar.a();
                    int indexOf = a7.indexOf(32);
                    if (indexOf == -1) {
                        throw new IOException("unexpected journal line: " + a7);
                    }
                    int i2 = indexOf + 1;
                    int indexOf2 = a7.indexOf(32, i2);
                    if (indexOf2 == -1) {
                        substring = a7.substring(i2);
                        if (indexOf == 6 && a7.startsWith("REMOVE")) {
                            this.bCT.remove(substring);
                            i++;
                        }
                    } else {
                        substring = a7.substring(i2, indexOf2);
                    }
                    c cVar = this.bCT.get(substring);
                    if (cVar == null) {
                        cVar = new DefaultTaskExecutor(this, substring, b2);
                        this.bCT.put(substring, cVar);
                    }
                    if (indexOf2 != -1 && indexOf == 5 && a7.startsWith("CLEAN")) {
                        String[] split = a7.substring(indexOf2 + 1).split(" ");
                        c.a(cVar, true);
                        cVar.bDf = null;
                        c.a(cVar, split);
                    } else if (indexOf2 == -1 && indexOf == 5 && a7.startsWith("DIRTY")) {
                        cVar.bDf = new R(this, cVar, b2);
                    } else if (indexOf2 != -1 || indexOf != 4 || !a7.startsWith("READ")) {
                        break;
                    }
                    i++;
                } catch (EOFException unused) {
                    this.l = i - this.bCT.size();
                    aqp.a(aqoVar);
                    return;
                }
            }
        } catch (Throwable th) {
            aqp.a(aqoVar);
            throw th;
        }
    }

    private static void d(String str) {
        if (a.matcher(str).matches()) {
            return;
        }
        throw new IllegalArgumentException("keys must match regex [a-z0-9_-]{1,120}: \"" + str + "\"");
    }

    private void e() throws IOException {
        a(this.d);
        Iterator<c> it = this.bCT.values().iterator();
        while (it.hasNext()) {
            c next = it.next();
            int i = 0;
            if (next.bDf == null) {
                while (i < this.h) {
                    this.i += next.bDe[i];
                    i++;
                }
            } else {
                next.bDf = null;
                while (i < this.h) {
                    a(next.iY(i));
                    a(next.iZ(i));
                    i++;
                }
                it.remove();
            }
        }
    }

    private synchronized a f(String str, long j) throws IOException {
        h();
        d(str);
        c cVar = this.bCT.get(str);
        byte b2 = 0;
        if (cVar == null) {
            cVar = new DefaultTaskExecutor(this, str, b2);
            this.bCT.put(str, cVar);
        } else if (cVar.bDf != null) {
            return null;
        }
        a aVar = new R(this, cVar, b2);
        cVar.bDf = aVar;
        this.bCS.write("DIRTY " + str + '\n');
        this.bCS.flush();
        return aVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void f() throws IOException {
        if (this.bCS != null) {
            this.bCS.close();
        }
        BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.d), aqp.bDj));
        try {
            bufferedWriter.write("libcore.io.DiskLruCache");
            bufferedWriter.write("\n");
            bufferedWriter.write("1");
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.f));
            bufferedWriter.write("\n");
            bufferedWriter.write(Integer.toString(this.h));
            bufferedWriter.write("\n");
            bufferedWriter.write("\n");
            for (c cVar : this.bCT.values()) {
                bufferedWriter.write(cVar.bDf != null ? "DIRTY " + cVar.a + '\n' : "CLEAN " + cVar.a + cVar.a() + '\n');
            }
            bufferedWriter.close();
            if (this.bCQ.exists()) {
                b(this.bCQ, this.bCR, true);
            }
            b(this.d, this.bCQ, false);
            this.bCR.delete();
            this.bCS = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(this.bCQ, true), aqp.bDj));
        } catch (Throwable th) {
            bufferedWriter.close();
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean g() {
        return this.l >= 2000 && this.l >= this.bCT.size();
    }

    private void h() {
        if (this.bCS == null) {
            throw new IllegalStateException("cache is closed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() throws IOException {
        while (this.i > this.g) {
            String key = this.bCT.entrySet().iterator().next().getKey();
            c(key);
            if (this.bCU != null) {
                this.bCU.a(key);
            }
        }
    }

    public final void a(aqn aqnVar) {
        this.bCU = aqnVar;
    }

    public final synchronized boolean a() {
        return this.bCS == null;
    }

    public final synchronized void b() throws IOException {
        h();
        i();
        this.bCS.flush();
    }

    public final synchronized boolean c(String str) throws IOException {
        h();
        d(str);
        c cVar = this.bCT.get(str);
        if (cVar != null && cVar.bDf == null) {
            for (int i = 0; i < this.h; i++) {
                File iY = cVar.iY(i);
                if (iY.exists() && !iY.delete()) {
                    throw new IOException("failed to delete " + iY);
                }
                this.i -= cVar.bDe[i];
                cVar.bDe[i] = 0;
            }
            this.l++;
            this.bCS.append((CharSequence) ("REMOVE " + str + '\n'));
            this.bCT.remove(str);
            if (g()) {
                this.bCV.submit(this.bCW);
            }
            return true;
        }
        return false;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() throws IOException {
        if (this.bCS == null) {
            return;
        }
        Iterator it = new ArrayList(this.bCT.values()).iterator();
        while (it.hasNext()) {
            c cVar = (c) it.next();
            if (cVar.bDf != null) {
                cVar.bDf.b();
            }
        }
        i();
        this.bCS.close();
        this.bCS = null;
    }

    public final synchronized b ef(String str) throws IOException {
        h();
        d(str);
        c cVar = this.bCT.get(str);
        if (cVar == null) {
            return null;
        }
        if (!cVar.c) {
            return null;
        }
        InputStream[] inputStreamArr = new InputStream[this.h];
        for (int i = 0; i < this.h; i++) {
            try {
                inputStreamArr[i] = new FileInputStream(cVar.iY(i));
            } catch (FileNotFoundException unused) {
                for (int i2 = 0; i2 < this.h && inputStreamArr[i2] != null; i2++) {
                    aqp.a(inputStreamArr[i2]);
                }
                return null;
            }
        }
        this.l++;
        this.bCS.append((CharSequence) ("READ " + str + '\n'));
        if (g()) {
            this.bCV.submit(this.bCW);
        }
        return new ArchTaskExecutor(this, str, cVar.e, inputStreamArr, cVar.bDe, (byte) 0);
    }

    public final a eg(String str) throws IOException {
        return f(str, -1L);
    }
}
