/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdg
 * 原始类名 : BufferedSink
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.channels.WritableByteChannel;
import java.nio.charset.Charset;

/* compiled from: BufferedSink.java */
/* loaded from: classes.dex */
public interface BufferedSink extends Sink, WritableByteChannel {
    long a(ceb cebVar) throws IOException;

    cdg a(ceb cebVar, long j) throws IOException;

    cdf aTW();

    OutputStream aTX();

    cdg aTZ() throws IOException;

    cdg aUr() throws IOException;

    cdg b(String str, int i, int i2, Charset charset) throws IOException;

    cdg bk(byte[] bArr) throws IOException;

    cdg d(cdi cdiVar) throws IOException;

    cdg d(String str, Charset charset) throws IOException;

    cdg dN(long j) throws IOException;

    cdg dO(long j) throws IOException;

    cdg dP(long j) throws IOException;

    cdg dQ(long j) throws IOException;

    @Override // def.cea, java.io.Flushable
    void flush() throws IOException;

    cdg m(byte[] bArr, int i, int i2) throws IOException;

    cdg oW(String str) throws IOException;

    cdg sA(int i) throws IOException;

    cdg sB(int i) throws IOException;

    cdg sC(int i) throws IOException;

    cdg sD(int i) throws IOException;

    cdg sy(int i) throws IOException;

    cdg sz(int i) throws IOException;

    cdg z(String str, int i, int i2) throws IOException;
}
