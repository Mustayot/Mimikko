package kotlin.io;

import def.bwz;
import def.bxp;
import def.bzp;
import def.bzs;
import def.bzt;
import def.ccq;
import def.ccr;
import def.cka;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.InputStream;
import java.io.Reader;
import java.io.StringReader;
import java.io.StringWriter;
import java.io.Writer;
import java.net.URL;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.aq;

/* compiled from: ReadWrite.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000X\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\u001a\u0017\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\b\b\u0002\u0010\u0003\u001a\u00020\u0004H\u0087\b\u001a\u0017\u0010\u0000\u001a\u00020\u0005*\u00020\u00062\b\b\u0002\u0010\u0003\u001a\u00020\u0004H\u0087\b\u001a\u001c\u0010\u0007\u001a\u00020\b*\u00020\u00022\u0006\u0010\t\u001a\u00020\u00062\b\b\u0002\u0010\u0003\u001a\u00020\u0004\u001a\u001e\u0010\n\u001a\u00020\u000b*\u00020\u00022\u0012\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000b0\r\u001a\u0010\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0010*\u00020\u0001\u001a\n\u0010\u0011\u001a\u00020\u0012*\u00020\u0013\u001a\u0010\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0015*\u00020\u0002\u001a\n\u0010\u0016\u001a\u00020\u000e*\u00020\u0002\u001a\u0017\u0010\u0016\u001a\u00020\u000e*\u00020\u00132\b\b\u0002\u0010\u0017\u001a\u00020\u0018H\u0087\b\u001a\r\u0010\u0019\u001a\u00020\u001a*\u00020\u000eH\u0087\b\u001a5\u0010\u001b\u001a\u0002H\u001c\"\u0004\b\u0000\u0010\u001c*\u00020\u00022\u0018\u0010\u001d\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\u0010\u0012\u0004\u0012\u0002H\u001c0\rH\u0087\bø\u0001\u0000¢\u0006\u0002\u0010\u001f\u0082\u0002\b\n\u0006\b\u0011(\u001e0\u0001¨\u0006 "}, aMD = {"buffered", "Ljava/io/BufferedReader;", "Ljava/io/Reader;", "bufferSize", "", "Ljava/io/BufferedWriter;", "Ljava/io/Writer;", "copyTo", "", "out", "forEachLine", "", "action", "Lkotlin/Function1;", "", "lineSequence", "Lkotlin/sequences/Sequence;", "readBytes", "", "Ljava/net/URL;", "readLines", "", "readText", "charset", "Ljava/nio/charset/Charset;", "reader", "Ljava/io/StringReader;", "useLines", "T", "block", "Requires newer compiler version to be inlined correctly.", "(Ljava/io/Reader;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "kotlin-stdlib"}, k = 2)
@bwz(name = "TextStreamsKt")
/* loaded from: classes2.dex */
public final class u {
    @kotlin.internal.f
    private static final BufferedReader a(@cka Reader reader, int i) {
        return reader instanceof BufferedReader ? (BufferedReader) reader : new BufferedReader(reader, i);
    }

    @kotlin.internal.f
    private static final BufferedWriter a(@cka Writer writer, int i) {
        return writer instanceof BufferedWriter ? (BufferedWriter) writer : new BufferedWriter(writer, i);
    }

    /* compiled from: ReadWrite.kt */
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
    public static final List<String> e(@cka Reader reader) {
        bzs.j(reader, "$receiver");
        ArrayList arrayList = new ArrayList();
        a(reader, new a(arrayList));
        return arrayList;
    }

    public static final <T> T b(@cka Reader reader, @cka bxp<? super ccq<String>, ? extends T> bxpVar) {
        bzs.j(reader, "$receiver");
        bzs.j(bxpVar, "block");
        BufferedReader bufferedReader = reader instanceof BufferedReader ? (BufferedReader) reader : new BufferedReader(reader, 8192);
        Throwable th = (Throwable) null;
        try {
            try {
                T invoke = bxpVar.invoke(c(bufferedReader));
                bzp.rC(1);
                if (kotlin.internal.l.D(1, 1, 0)) {
                    c.a(bufferedReader, th);
                } else {
                    bufferedReader.close();
                }
                bzp.rD(1);
                return invoke;
            } finally {
            }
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

    @kotlin.internal.f
    private static final StringReader mZ(@cka String str) {
        return new StringReader(str);
    }

    @cka
    public static final ccq<String> c(@cka BufferedReader bufferedReader) {
        bzs.j(bufferedReader, "$receiver");
        return ccr.e(new q(bufferedReader));
    }

    @cka
    public static final String f(@cka Reader reader) {
        bzs.j(reader, "$receiver");
        StringWriter stringWriter = new StringWriter();
        a(reader, stringWriter, 0, 2, null);
        String stringWriter2 = stringWriter.toString();
        bzs.f(stringWriter2, "buffer.toString()");
        return stringWriter2;
    }

    public static /* synthetic */ long a(Reader reader, Writer writer, int i, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            i = 8192;
        }
        return a(reader, writer, i);
    }

    public static final long a(@cka Reader reader, @cka Writer writer, int i) {
        bzs.j(reader, "$receiver");
        bzs.j(writer, "out");
        char[] cArr = new char[i];
        int read = reader.read(cArr);
        long j = 0;
        while (read >= 0) {
            writer.write(cArr, 0, read);
            j += read;
            read = reader.read(cArr);
        }
        return j;
    }

    @kotlin.internal.f
    private static final String a(@cka URL url, Charset charset) {
        return new String(g(url), charset);
    }

    @kotlin.internal.f
    static /* synthetic */ String a(URL url, Charset charset, int i, Object obj) {
        if ((i & 1) != 0) {
            charset = kotlin.text.d.UTF_8;
        }
        return new String(g(url), charset);
    }

    @cka
    public static final byte[] g(@cka URL url) {
        bzs.j(url, "$receiver");
        InputStream openStream = url.openStream();
        Throwable th = (Throwable) null;
        try {
            InputStream inputStream = openStream;
            bzs.f(inputStream, "it");
            return b.b(inputStream, 0, 1, (Object) null);
        } finally {
            c.a(openStream, th);
        }
    }

    @kotlin.internal.f
    static /* synthetic */ BufferedReader a(Reader reader, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 8192;
        }
        return reader instanceof BufferedReader ? (BufferedReader) reader : new BufferedReader(reader, i);
    }

    @kotlin.internal.f
    static /* synthetic */ BufferedWriter a(Writer writer, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 8192;
        }
        return writer instanceof BufferedWriter ? (BufferedWriter) writer : new BufferedWriter(writer, i);
    }

    public static final void a(@cka Reader reader, @cka bxp<? super String, aq> bxpVar) {
        bzs.j(reader, "$receiver");
        bzs.j(bxpVar, "action");
        BufferedReader bufferedReader = reader instanceof BufferedReader ? (BufferedReader) reader : new BufferedReader(reader, 8192);
        Throwable th = (Throwable) null;
        try {
            try {
                Iterator<String> it = c(bufferedReader).iterator();
                while (it.hasNext()) {
                    bxpVar.invoke(it.next());
                }
                aq aqVar = aq.dNh;
            } finally {
            }
        } finally {
            c.a(bufferedReader, th);
        }
    }
}
