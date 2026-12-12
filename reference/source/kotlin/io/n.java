package kotlin.io;

import def.bxp;
import def.bya;
import def.bzp;
import def.bzs;
import def.bzt;
import def.ccb;
import def.ccq;
import def.cka;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.Reader;
import java.io.Writer;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import kotlin.aq;

/* compiled from: FileReadWrite.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000z\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a\u001c\u0010\u0005\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t\u001a!\u0010\n\u001a\u00020\u000b*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\f\u001a\u00020\rH\u0087\b\u001a!\u0010\u000e\u001a\u00020\u000f*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\f\u001a\u00020\rH\u0087\b\u001aB\u0010\u0010\u001a\u00020\u0001*\u00020\u000226\u0010\u0011\u001a2\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110\r¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0016\u0012\u0004\u0012\u00020\u00010\u0012\u001aJ\u0010\u0010\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0017\u001a\u00020\r26\u0010\u0011\u001a2\u0012\u0013\u0012\u00110\u0004¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0015\u0012\u0013\u0012\u00110\r¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u0016\u0012\u0004\u0012\u00020\u00010\u0012\u001a7\u0010\u0018\u001a\u00020\u0001*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\t2!\u0010\u0011\u001a\u001d\u0012\u0013\u0012\u00110\u0007¢\u0006\f\b\u0013\u0012\b\b\u0014\u0012\u0004\b\b(\u001a\u0012\u0004\u0012\u00020\u00010\u0019\u001a\r\u0010\u001b\u001a\u00020\u001c*\u00020\u0002H\u0087\b\u001a\r\u0010\u001d\u001a\u00020\u001e*\u00020\u0002H\u0087\b\u001a\u0017\u0010\u001f\u001a\u00020 *\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\tH\u0087\b\u001a\n\u0010!\u001a\u00020\u0004*\u00020\u0002\u001a\u001a\u0010\"\u001a\b\u0012\u0004\u0012\u00020\u00070#*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\t\u001a\u0014\u0010$\u001a\u00020\u0007*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\t\u001a\u0017\u0010%\u001a\u00020&*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\tH\u0087\b\u001a?\u0010'\u001a\u0002H(\"\u0004\b\u0000\u0010(*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\t2\u0018\u0010)\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00070*\u0012\u0004\u0012\u0002H(0\u0019H\u0087\bø\u0001\u0000¢\u0006\u0002\u0010,\u001a\u0012\u0010-\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a\u001c\u0010.\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t\u001a\u0017\u0010/\u001a\u000200*\u00020\u00022\b\b\u0002\u0010\b\u001a\u00020\tH\u0087\b\u0082\u0002\b\n\u0006\b\u0011(+0\u0001¨\u00061"}, aMD = {"appendBytes", "", "Ljava/io/File;", "array", "", "appendText", "text", "", "charset", "Ljava/nio/charset/Charset;", "bufferedReader", "Ljava/io/BufferedReader;", "bufferSize", "", "bufferedWriter", "Ljava/io/BufferedWriter;", "forEachBlock", "action", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", "buffer", "bytesRead", "blockSize", "forEachLine", "Lkotlin/Function1;", "line", "inputStream", "Ljava/io/FileInputStream;", "outputStream", "Ljava/io/FileOutputStream;", "printWriter", "Ljava/io/PrintWriter;", "readBytes", "readLines", "", "readText", "reader", "Ljava/io/InputStreamReader;", "useLines", "T", "block", "Lkotlin/sequences/Sequence;", "Requires newer compiler version to be inlined correctly.", "(Ljava/io/File;Ljava/nio/charset/Charset;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "writeBytes", "writeText", "writer", "Ljava/io/OutputStreamWriter;", "kotlin-stdlib"}, aME = "kotlin/io/FilesKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class n extends m {
    @kotlin.internal.f
    private static final InputStreamReader a(@cka File file, Charset charset) {
        return new InputStreamReader(new FileInputStream(file), charset);
    }

    @kotlin.internal.f
    static /* synthetic */ InputStreamReader a(File file, Charset charset, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        return new InputStreamReader(new FileInputStream(file), charset);
    }

    @kotlin.internal.f
    private static final BufferedReader a(@cka File file, Charset charset, int i) {
        Reader inputStreamReader = new InputStreamReader(new FileInputStream(file), charset);
        return inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, i);
    }

    @kotlin.internal.f
    static /* synthetic */ BufferedReader a(File file, Charset charset, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        if ((i2 & 2) != 0) {
            i = 8192;
        }
        Reader inputStreamReader = new InputStreamReader(new FileInputStream(file), charset);
        return inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, i);
    }

    @kotlin.internal.f
    private static final OutputStreamWriter b(@cka File file, Charset charset) {
        return new OutputStreamWriter(new FileOutputStream(file), charset);
    }

    @kotlin.internal.f
    static /* synthetic */ OutputStreamWriter b(File file, Charset charset, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        return new OutputStreamWriter(new FileOutputStream(file), charset);
    }

    @kotlin.internal.f
    private static final BufferedWriter b(@cka File file, Charset charset, int i) {
        Writer outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file), charset);
        return outputStreamWriter instanceof BufferedWriter ? (BufferedWriter) outputStreamWriter : new BufferedWriter(outputStreamWriter, i);
    }

    @kotlin.internal.f
    static /* synthetic */ BufferedWriter b(File file, Charset charset, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        if ((i2 & 2) != 0) {
            i = 8192;
        }
        Writer outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file), charset);
        return outputStreamWriter instanceof BufferedWriter ? (BufferedWriter) outputStreamWriter : new BufferedWriter(outputStreamWriter, i);
    }

    @kotlin.internal.f
    private static final PrintWriter c(@cka File file, Charset charset) {
        Writer outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file), charset);
        return new PrintWriter(outputStreamWriter instanceof BufferedWriter ? (BufferedWriter) outputStreamWriter : new BufferedWriter(outputStreamWriter, 8192));
    }

    @kotlin.internal.f
    static /* synthetic */ PrintWriter c(File file, Charset charset, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        Writer outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file), charset);
        return new PrintWriter(outputStreamWriter instanceof BufferedWriter ? (BufferedWriter) outputStreamWriter : new BufferedWriter(outputStreamWriter, 8192));
    }

    @cka
    public static final byte[] al(@cka File file) {
        bzs.j(file, "$receiver");
        FileInputStream fileInputStream = new FileInputStream(file);
        Throwable th = (Throwable) null;
        try {
            FileInputStream fileInputStream2 = fileInputStream;
            int i = 0;
            long length = file.length();
            if (length > Integer.MAX_VALUE) {
                throw new OutOfMemoryError("File " + file + " is too big (" + length + " bytes) to fit in memory.");
            }
            int i2 = (int) length;
            byte[] bArr = new byte[i2];
            while (i2 > 0) {
                int read = fileInputStream2.read(bArr, i, i2);
                if (read < 0) {
                    break;
                }
                i2 -= read;
                i += read;
            }
            if (i2 != 0) {
                bArr = Arrays.copyOf(bArr, i);
                bzs.f(bArr, "java.util.Arrays.copyOf(this, newSize)");
            }
            return bArr;
        } finally {
            c.a(fileInputStream, th);
        }
    }

    public static final void a(@cka File file, @cka byte[] bArr) {
        bzs.j(file, "$receiver");
        bzs.j(bArr, "array");
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        Throwable th = (Throwable) null;
        try {
            fileOutputStream.write(bArr);
            aq aqVar = aq.dNh;
        } finally {
            c.a(fileOutputStream, th);
        }
    }

    public static final void b(@cka File file, @cka byte[] bArr) {
        bzs.j(file, "$receiver");
        bzs.j(bArr, "array");
        FileOutputStream fileOutputStream = new FileOutputStream(file, true);
        Throwable th = (Throwable) null;
        try {
            fileOutputStream.write(bArr);
            aq aqVar = aq.dNh;
        } finally {
            c.a(fileOutputStream, th);
        }
    }

    @cka
    public static final String d(@cka File file, @cka Charset charset) {
        bzs.j(file, "$receiver");
        bzs.j(charset, "charset");
        return new String(l.al(file), charset);
    }

    @cka
    public static /* synthetic */ String d(File file, Charset charset, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        return l.d(file, charset);
    }

    public static final void a(@cka File file, @cka String str, @cka Charset charset) {
        bzs.j(file, "$receiver");
        bzs.j(str, "text");
        bzs.j(charset, "charset");
        byte[] bytes = str.getBytes(charset);
        bzs.f(bytes, "(this as java.lang.String).getBytes(charset)");
        l.a(file, bytes);
    }

    public static /* synthetic */ void a(File file, String str, Charset charset, int i, Object obj) {
        if ((i & 2) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        l.a(file, str, charset);
    }

    public static final void b(@cka File file, @cka String str, @cka Charset charset) {
        bzs.j(file, "$receiver");
        bzs.j(str, "text");
        bzs.j(charset, "charset");
        byte[] bytes = str.getBytes(charset);
        bzs.f(bytes, "(this as java.lang.String).getBytes(charset)");
        l.b(file, bytes);
    }

    public static /* synthetic */ void b(File file, String str, Charset charset, int i, Object obj) {
        if ((i & 2) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        l.b(file, str, charset);
    }

    public static final void a(@cka File file, @cka bya<? super byte[], ? super Integer, aq> byaVar) {
        bzs.j(file, "$receiver");
        bzs.j(byaVar, "action");
        l.a(file, 4096, byaVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v2, types: [byte[], java.lang.Object] */
    public static final void a(@cka File file, int i, @cka bya<? super byte[], ? super Integer, aq> byaVar) {
        bzs.j(file, "$receiver");
        bzs.j(byaVar, "action");
        ?? r4 = new byte[ccb.cB(i, 512)];
        FileInputStream fileInputStream = new FileInputStream(file);
        Throwable th = (Throwable) null;
        try {
            FileInputStream fileInputStream2 = fileInputStream;
            while (true) {
                int read = fileInputStream2.read(r4);
                if (read > 0) {
                    byaVar.invoke(r4, Integer.valueOf(read));
                } else {
                    aq aqVar = aq.dNh;
                    return;
                }
            }
        } finally {
            c.a(fileInputStream, th);
        }
    }

    public static /* synthetic */ void a(File file, Charset charset, bxp bxpVar, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        l.a(file, charset, (bxp<? super String, aq>) bxpVar);
    }

    public static final void a(@cka File file, @cka Charset charset, @cka bxp<? super String, aq> bxpVar) {
        bzs.j(file, "$receiver");
        bzs.j(charset, "charset");
        bzs.j(bxpVar, "action");
        u.a(new BufferedReader(new InputStreamReader(new FileInputStream(file), charset)), bxpVar);
    }

    @kotlin.internal.f
    private static final FileInputStream am(@cka File file) {
        return new FileInputStream(file);
    }

    @kotlin.internal.f
    private static final FileOutputStream an(@cka File file) {
        return new FileOutputStream(file);
    }

    @cka
    public static /* synthetic */ List e(File file, Charset charset, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        return l.e(file, charset);
    }

    /* compiled from: FileReadWrite.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n¢\u0006\u0002\b\u0004"}, aMD = {"<anonymous>", "", "it", "", "invoke"}, k = 3)
    static final class a extends bzt implements bxp<String, aq> {
        final /* synthetic */ ArrayList $result;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(ArrayList arrayList) {
            super(1);
            this.$result = arrayList;
        }

        @Override // def.bxp
        public /* bridge */ /* synthetic */ aq invoke(String str) {
            invoke2(str);
            return aq.dNh;
        }

        /* renamed from: invoke, reason: avoid collision after fix types in other method */
        public final void invoke2(@cka String str) {
            bzs.j(str, "it");
            this.$result.add(str);
        }
    }

    @cka
    public static final List<String> e(@cka File file, @cka Charset charset) {
        bzs.j(file, "$receiver");
        bzs.j(charset, "charset");
        ArrayList arrayList = new ArrayList();
        l.a(file, charset, new a(arrayList));
        return arrayList;
    }

    public static /* synthetic */ Object b(File file, Charset charset, bxp bxpVar, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        bzs.j(file, "$receiver");
        bzs.j(charset, "charset");
        bzs.j(bxpVar, "block");
        Reader inputStreamReader = new InputStreamReader(new FileInputStream(file), charset);
        BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
        Throwable th = (Throwable) null;
        try {
            Object invoke = bxpVar.invoke(u.c(bufferedReader));
            bzp.rC(1);
            if (kotlin.internal.l.D(1, 1, 0)) {
                c.a(bufferedReader, th);
            } else {
                bufferedReader.close();
            }
            bzp.rD(1);
            return invoke;
        } catch (Throwable th2) {
            bzp.rC(1);
            if (kotlin.internal.l.D(1, 1, 0)) {
                c.a(bufferedReader, th);
            } else if (th == null) {
                bufferedReader.close();
            } else {
                try {
                    bufferedReader.close();
                } catch (Throwable unused) {
                }
            }
            bzp.rD(1);
            throw th2;
        }
    }

    public static final <T> T b(@cka File file, @cka Charset charset, @cka bxp<? super ccq<String>, ? extends T> bxpVar) {
        bzs.j(file, "$receiver");
        bzs.j(charset, "charset");
        bzs.j(bxpVar, "block");
        Reader inputStreamReader = new InputStreamReader(new FileInputStream(file), charset);
        BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
        Throwable th = (Throwable) null;
        try {
            T invoke = bxpVar.invoke(u.c(bufferedReader));
            bzp.rC(1);
            if (kotlin.internal.l.D(1, 1, 0)) {
                c.a(bufferedReader, th);
            } else {
                bufferedReader.close();
            }
            bzp.rD(1);
            return invoke;
        } catch (Throwable th2) {
            bzp.rC(1);
            if (kotlin.internal.l.D(1, 1, 0)) {
                c.a(bufferedReader, th);
            } else if (th == null) {
                bufferedReader.close();
            } else {
                try {
                    bufferedReader.close();
                } catch (Throwable unused) {
                }
            }
            bzp.rD(1);
            throw th2;
        }
    }
}
