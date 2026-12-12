/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdh
 * 原始类名 : BufferedSource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.InputStream;
import java.nio.channels.ReadableByteChannel;
import java.nio.charset.Charset;
import javax.annotation.Nullable;

/* compiled from: BufferedSource.java */
/* loaded from: classes.dex */
public interface BufferedSource extends Source, ReadableByteChannel {
    int a(cdt cdtVar) throws IOException;

    long a(byte b, long j, long j2) throws IOException;

    long a(cdi cdiVar, long j) throws IOException;

    long a(cea ceaVar) throws IOException;

    String a(long j, Charset charset) throws IOException;

    void a(cdf cdfVar, long j) throws IOException;

    boolean a(long j, cdi cdiVar) throws IOException;

    boolean a(long j, cdi cdiVar, int i, int i2) throws IOException;

    cdf aTW();

    boolean aUa() throws IOException;

    InputStream aUb();

    short aUd() throws IOException;

    int aUe() throws IOException;

    long aUf() throws IOException;

    long aUg() throws IOException;

    long aUh() throws IOException;

    String aUi() throws IOException;

    @Nullable
    String aUj() throws IOException;

    String aUk() throws IOException;

    int aUl() throws IOException;

    byte[] ap() throws IOException;

    long b(cdi cdiVar) throws IOException;

    long b(cdi cdiVar, long j) throws IOException;

    long c(byte b, long j) throws IOException;

    long c(cdi cdiVar) throws IOException;

    String c(Charset charset) throws IOException;

    void dA(long j) throws IOException;

    boolean dB(long j) throws IOException;

    cdi dD(long j) throws IOException;

    String dE(long j) throws IOException;

    String dF(long j) throws IOException;

    byte[] dH(long j) throws IOException;

    void dI(long j) throws IOException;

    int read(byte[] bArr) throws IOException;

    int read(byte[] bArr, int i, int i2) throws IOException;

    byte readByte() throws IOException;

    cdi readByteString() throws IOException;

    void readFully(byte[] bArr) throws IOException;

    int readInt() throws IOException;

    long readLong() throws IOException;

    short readShort() throws IOException;

    long v(byte b) throws IOException;
}
