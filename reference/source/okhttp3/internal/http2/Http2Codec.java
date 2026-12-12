package okhttp3.internal.http2;

import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.alipay.sdk.cons.c;
import def.cdf;
import def.cdi;
import def.cdl;
import def.cds;
import def.cea;
import def.ceb;
import java.io.IOException;
import java.net.ProtocolException;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.TimeUnit;
import okhttp3.Protocol;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.ae;
import okhttp3.internal.Internal;
import okhttp3.internal.Util;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.internal.http.HttpCodec;
import okhttp3.internal.http.RealResponseBody;
import okhttp3.internal.http.RequestLine;
import okhttp3.internal.http.StatusLine;
import okhttp3.u;
import okhttp3.w;
import okhttp3.z;

/* loaded from: classes2.dex */
public final class Http2Codec implements HttpCodec {
    private final w.a chain;
    private final Http2Connection connection;
    private final Protocol protocol;
    private Http2Stream stream;
    final StreamAllocation streamAllocation;
    private static final cdi CONNECTION = cdi.encodeUtf8("connection");
    private static final cdi HOST = cdi.encodeUtf8(c.f);
    private static final cdi KEEP_ALIVE = cdi.encodeUtf8("keep-alive");
    private static final cdi PROXY_CONNECTION = cdi.encodeUtf8("proxy-connection");
    private static final cdi TRANSFER_ENCODING = cdi.encodeUtf8("transfer-encoding");
    private static final cdi TE = cdi.encodeUtf8("te");
    private static final cdi ENCODING = cdi.encodeUtf8("encoding");
    private static final cdi UPGRADE = cdi.encodeUtf8("upgrade");
    private static final List<cdi> HTTP_2_SKIPPED_REQUEST_HEADERS = Util.immutableList(CONNECTION, HOST, KEEP_ALIVE, PROXY_CONNECTION, TE, TRANSFER_ENCODING, ENCODING, UPGRADE, Header.TARGET_METHOD, Header.TARGET_PATH, Header.TARGET_SCHEME, Header.TARGET_AUTHORITY);
    private static final List<cdi> HTTP_2_SKIPPED_RESPONSE_HEADERS = Util.immutableList(CONNECTION, HOST, KEEP_ALIVE, PROXY_CONNECTION, TE, TRANSFER_ENCODING, ENCODING, UPGRADE);

    public Http2Codec(z zVar, w.a aVar, StreamAllocation streamAllocation, Http2Connection http2Connection) {
        Protocol protocol;
        this.chain = aVar;
        this.streamAllocation = streamAllocation;
        this.connection = http2Connection;
        if (zVar.aRj().contains(Protocol.H2_PRIOR_KNOWLEDGE)) {
            protocol = Protocol.H2_PRIOR_KNOWLEDGE;
        } else {
            protocol = Protocol.HTTP_2;
        }
        this.protocol = protocol;
    }

    @Override // okhttp3.internal.http.HttpCodec
    public cea createRequestBody(ab abVar, long j) {
        return this.stream.getSink();
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void writeRequestHeaders(ab abVar) throws IOException {
        if (this.stream != null) {
            return;
        }
        this.stream = this.connection.newStream(http2HeadersList(abVar), abVar.aTi() != null);
        this.stream.readTimeout().timeout(this.chain.readTimeoutMillis(), TimeUnit.MILLISECONDS);
        this.stream.writeTimeout().timeout(this.chain.writeTimeoutMillis(), TimeUnit.MILLISECONDS);
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void flushRequest() throws IOException {
        this.connection.flush();
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void finishRequest() throws IOException {
        this.stream.getSink().close();
    }

    @Override // okhttp3.internal.http.HttpCodec
    public ad.a readResponseHeaders(boolean z) throws IOException {
        ad.a readHttp2HeadersList = readHttp2HeadersList(this.stream.takeResponseHeaders(), this.protocol);
        if (z && Internal.instance.code(readHttp2HeadersList) == 100) {
            return null;
        }
        return readHttp2HeadersList;
    }

    public static List<Header> http2HeadersList(ab abVar) {
        u headers = abVar.headers();
        ArrayList arrayList = new ArrayList(headers.size() + 4);
        arrayList.add(new Header(Header.TARGET_METHOD, abVar.method()));
        arrayList.add(new Header(Header.TARGET_PATH, RequestLine.requestPath(abVar.aRf())));
        String oO = abVar.oO(HttpHeaders.HOST);
        if (oO != null) {
            arrayList.add(new Header(Header.TARGET_AUTHORITY, oO));
        }
        arrayList.add(new Header(Header.TARGET_SCHEME, abVar.aRf().aRQ()));
        int size = headers.size();
        for (int i = 0; i < size; i++) {
            cdi encodeUtf8 = cdi.encodeUtf8(headers.sh(i).toLowerCase(Locale.US));
            if (!HTTP_2_SKIPPED_REQUEST_HEADERS.contains(encodeUtf8)) {
                arrayList.add(new Header(encodeUtf8, headers.sj(i)));
            }
        }
        return arrayList;
    }

    public static ad.a readHttp2HeadersList(List<Header> list, Protocol protocol) throws IOException {
        u.a aVar = new u.a();
        int size = list.size();
        u.a aVar2 = aVar;
        StatusLine statusLine = null;
        for (int i = 0; i < size; i++) {
            Header header = list.get(i);
            if (header == null) {
                if (statusLine != null && statusLine.code == 100) {
                    aVar2 = new u.a();
                    statusLine = null;
                }
            } else {
                cdi cdiVar = header.name;
                String utf8 = header.value.utf8();
                if (cdiVar.equals(Header.RESPONSE_STATUS)) {
                    statusLine = StatusLine.parse("HTTP/1.1 " + utf8);
                } else if (!HTTP_2_SKIPPED_RESPONSE_HEADERS.contains(cdiVar)) {
                    Internal.instance.addLenient(aVar2, cdiVar.utf8(), utf8);
                }
            }
        }
        if (statusLine == null) {
            throw new ProtocolException("Expected ':status' header not present");
        }
        return new ad.a().a(protocol).sp(statusLine.code).oS(statusLine.message).d(aVar2.aSD());
    }

    @Override // okhttp3.internal.http.HttpCodec
    public ae openResponseBody(ad adVar) throws IOException {
        this.streamAllocation.eventListener.f(this.streamAllocation.call);
        return new RealResponseBody(adVar.oO("Content-Type"), okhttp3.internal.http.HttpHeaders.contentLength(adVar), cds.e(new StreamFinishingSource(this.stream.getSource())));
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void cancel() {
        if (this.stream != null) {
            this.stream.closeLater(ErrorCode.CANCEL);
        }
    }

    class StreamFinishingSource extends cdl {
        long bytesRead;
        boolean completed;

        StreamFinishingSource(ceb cebVar) {
            super(cebVar);
            this.completed = false;
            this.bytesRead = 0L;
        }

        @Override // def.cdl, def.ceb
        public long read(cdf cdfVar, long j) throws IOException {
            try {
                long read = delegate().read(cdfVar, j);
                if (read > 0) {
                    this.bytesRead += read;
                }
                return read;
            } catch (IOException e) {
                endOfInput(e);
                throw e;
            }
        }

        @Override // def.cdl, def.ceb, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            super.close();
            endOfInput(null);
        }

        private void endOfInput(IOException iOException) {
            if (this.completed) {
                return;
            }
            this.completed = true;
            Http2Codec.this.streamAllocation.streamFinished(false, Http2Codec.this, this.bytesRead, iOException);
        }
    }
}
