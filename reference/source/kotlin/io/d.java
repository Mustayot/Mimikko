package kotlin.io;

import def.bwz;
import def.bxo;
import def.bzs;
import def.bzt;
import def.cal;
import def.car;
import def.cka;
import def.ckb;
import java.io.InputStream;
import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CharsetDecoder;
import java.nio.charset.CoderResult;

/* compiled from: Console.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000d\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0010\u000b\n\u0002\u0010\u0005\n\u0002\u0010\f\n\u0002\u0010\u0019\n\u0002\u0010\u0006\n\u0002\u0010\u0007\n\u0002\u0010\t\n\u0002\u0010\n\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u0013\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\rH\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000eH\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000fH\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0010H\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0012H\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0013H\u0087\b\u001a\u0011\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0014H\u0087\b\u001a\t\u0010\u0015\u001a\u00020\nH\u0087\b\u001a\u0013\u0010\u0015\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\rH\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000eH\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000fH\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0010H\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0011H\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0012H\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0001H\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0013H\u0087\b\u001a\u0011\u0010\u0015\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0014H\u0087\b\u001a\b\u0010\u0016\u001a\u0004\u0018\u00010\u0017\u001a\u001a\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0003\u001a\u00020\u0004H\u0000\u001a\f\u0010\u001a\u001a\u00020\r*\u00020\u001bH\u0002\u001a\f\u0010\u001c\u001a\u00020\u000f*\u00020\u001bH\u0002\u001a\f\u0010\u001d\u001a\u00020\n*\u00020\u001eH\u0002\u001a$\u0010\u001f\u001a\u00020\r*\u00020\u00042\u0006\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020\u001b2\u0006\u0010#\u001a\u00020\rH\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u001b\u0010\u0003\u001a\u00020\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0007\u0010\b\u001a\u0004\b\u0005\u0010\u0006¨\u0006$"}, aMD = {"BUFFER_SIZE", "", "LINE_SEPARATOR_MAX_LENGTH", "decoder", "Ljava/nio/charset/CharsetDecoder;", "getDecoder", "()Ljava/nio/charset/CharsetDecoder;", "decoder$delegate", "Lkotlin/Lazy;", "print", "", "message", "", "", "", "", "", "", "", "", "", "println", "readLine", "", "inputStream", "Ljava/io/InputStream;", "containsLineSeparator", "Ljava/nio/CharBuffer;", "dequeue", "flipBack", "Ljava/nio/Buffer;", "tryDecode", "byteBuffer", "Ljava/nio/ByteBuffer;", "charBuffer", "isEndOfStream", "kotlin-stdlib"}, k = 2)
@bwz(name = "ConsoleKt")
/* loaded from: classes2.dex */
public final class d {
    private static final int BUFFER_SIZE = 32;
    private static final int dOL = 2;
    static final /* synthetic */ kotlin.reflect.k[] $$delegatedProperties = {car.a(new cal(car.l(d.class, "kotlin-stdlib"), "decoder", "getDecoder()Ljava/nio/charset/CharsetDecoder;"))};
    private static final kotlin.l dOM = kotlin.m.a(a.INSTANCE);

    private static final CharsetDecoder aOf() {
        kotlin.l lVar = dOM;
        kotlin.reflect.k kVar = $$delegatedProperties[0];
        return (CharsetDecoder) lVar.getValue();
    }

    @kotlin.internal.f
    private static final void print(Object obj) {
        System.out.print(obj);
    }

    @kotlin.internal.f
    private static final void print(int i) {
        System.out.print(i);
    }

    @kotlin.internal.f
    private static final void print(long j) {
        System.out.print(j);
    }

    @kotlin.internal.f
    private static final void s(byte b) {
        System.out.print(Byte.valueOf(b));
    }

    @kotlin.internal.f
    private static final void r(short s) {
        System.out.print(Short.valueOf(s));
    }

    @kotlin.internal.f
    private static final void print(char c) {
        System.out.print(c);
    }

    @kotlin.internal.f
    private static final void print(boolean z) {
        System.out.print(z);
    }

    @kotlin.internal.f
    private static final void print(float f) {
        System.out.print(f);
    }

    @kotlin.internal.f
    private static final void print(double d) {
        System.out.print(d);
    }

    @kotlin.internal.f
    private static final void print(char[] cArr) {
        System.out.print(cArr);
    }

    @kotlin.internal.f
    private static final void println(Object obj) {
        System.out.println(obj);
    }

    @kotlin.internal.f
    private static final void println(int i) {
        System.out.println(i);
    }

    @kotlin.internal.f
    private static final void println(long j) {
        System.out.println(j);
    }

    @kotlin.internal.f
    private static final void t(byte b) {
        System.out.println(Byte.valueOf(b));
    }

    @kotlin.internal.f
    private static final void s(short s) {
        System.out.println(Short.valueOf(s));
    }

    @kotlin.internal.f
    private static final void println(char c) {
        System.out.println(c);
    }

    @kotlin.internal.f
    private static final void println(boolean z) {
        System.out.println(z);
    }

    @kotlin.internal.f
    private static final void println(float f) {
        System.out.println(f);
    }

    @kotlin.internal.f
    private static final void println(double d) {
        System.out.println(d);
    }

    @kotlin.internal.f
    private static final void println(char[] cArr) {
        System.out.println(cArr);
    }

    @kotlin.internal.f
    private static final void println() {
        System.out.println();
    }

    /* compiled from: Console.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Ljava/nio/charset/CharsetDecoder;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class a extends bzt implements bxo<CharsetDecoder> {
        public static final a INSTANCE = new a();

        a() {
            super(0);
        }

        @Override // def.bxo
        public final CharsetDecoder invoke() {
            return Charset.defaultCharset().newDecoder();
        }
    }

    @ckb
    public static final String readLine() {
        InputStream inputStream = System.in;
        bzs.f(inputStream, "System.`in`");
        return a(inputStream, aOf());
    }

    @ckb
    public static final String a(@cka InputStream inputStream, @cka CharsetDecoder charsetDecoder) {
        bzs.j(inputStream, "inputStream");
        bzs.j(charsetDecoder, "decoder");
        if (!(charsetDecoder.maxCharsPerByte() <= ((float) 1))) {
            throw new IllegalArgumentException("Encodings with multiple chars per byte are not supported".toString());
        }
        ByteBuffer allocate = ByteBuffer.allocate(32);
        CharBuffer allocate2 = CharBuffer.allocate(2);
        StringBuilder sb = new StringBuilder();
        int read = inputStream.read();
        if (read == -1) {
            return null;
        }
        do {
            allocate.put((byte) read);
            bzs.f(allocate, "byteBuffer");
            bzs.f(allocate2, "charBuffer");
            if (a(charsetDecoder, allocate, allocate2, false)) {
                if (a(allocate2)) {
                    break;
                }
                if (!allocate2.hasRemaining()) {
                    sb.append(b(allocate2));
                }
            }
            read = inputStream.read();
        } while (read != -1);
        a(charsetDecoder, allocate, allocate2, true);
        charsetDecoder.reset();
        int position = allocate2.position();
        char c = allocate2.get(0);
        char c2 = allocate2.get(1);
        switch (position) {
            case 1:
                if (c != '\n') {
                    sb.append(c);
                    break;
                }
                break;
            case 2:
                if (c != '\r' || c2 != '\n') {
                    sb.append(c);
                }
                if (c2 != '\n') {
                    sb.append(c2);
                    break;
                }
                break;
        }
        return sb.toString();
    }

    private static final boolean a(@cka CharsetDecoder charsetDecoder, ByteBuffer byteBuffer, CharBuffer charBuffer, boolean z) {
        int position = charBuffer.position();
        byteBuffer.flip();
        CoderResult decode = charsetDecoder.decode(byteBuffer, charBuffer, z);
        if (decode.isError()) {
            decode.throwException();
        }
        boolean z2 = charBuffer.position() > position;
        if (z2) {
            byteBuffer.clear();
        } else {
            a(byteBuffer);
        }
        return z2;
    }

    private static final boolean a(@cka CharBuffer charBuffer) {
        return charBuffer.get(1) == '\n' || charBuffer.get(0) == '\n';
    }

    private static final void a(@cka Buffer buffer) {
        buffer.position(buffer.limit());
        buffer.limit(buffer.capacity());
    }

    private static final char b(@cka CharBuffer charBuffer) {
        charBuffer.flip();
        char c = charBuffer.get();
        charBuffer.compact();
        return c;
    }
}
