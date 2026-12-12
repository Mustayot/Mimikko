package okhttp3.internal.http1;

import android.support.v4.media.session.PlaybackStateCompat;
import def.cdf;
import def.cdg;
import def.cdh;
import def.cdm;
import def.cds;
import def.cea;
import def.ceb;
import def.cec;
import java.io.EOFException;
import java.io.IOException;
import java.net.ProtocolException;
import java.util.concurrent.TimeUnit;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.ae;
import okhttp3.internal.Internal;
import okhttp3.internal.Util;
import okhttp3.internal.connection.RealConnection;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.internal.http.HttpCodec;
import okhttp3.internal.http.HttpHeaders;
import okhttp3.internal.http.RealResponseBody;
import okhttp3.internal.http.RequestLine;
import okhttp3.internal.http.StatusLine;
import okhttp3.u;
import okhttp3.v;
import okhttp3.z;

/* loaded from: classes2.dex */
public final class Http1Codec implements HttpCodec {
    private static final int HEADER_LIMIT = 262144;
    private static final int STATE_CLOSED = 6;
    private static final int STATE_IDLE = 0;
    private static final int STATE_OPEN_REQUEST_BODY = 1;
    private static final int STATE_OPEN_RESPONSE_BODY = 4;
    private static final int STATE_READING_RESPONSE_BODY = 5;
    private static final int STATE_READ_RESPONSE_HEADERS = 3;
    private static final int STATE_WRITING_REQUEST_BODY = 2;
    final z client;
    final cdg sink;
    final cdh source;
    final StreamAllocation streamAllocation;
    int state = 0;
    private long headerLimit = PlaybackStateCompat.ACTION_SET_REPEAT_MODE;

    public Http1Codec(z zVar, StreamAllocation streamAllocation, cdh cdhVar, cdg cdgVar) {
        this.client = zVar;
        this.streamAllocation = streamAllocation;
        this.source = cdhVar;
        this.sink = cdgVar;
    }

    @Override // okhttp3.internal.http.HttpCodec
    public cea createRequestBody(ab abVar, long j) {
        if ("chunked".equalsIgnoreCase(abVar.oO("Transfer-Encoding"))) {
            return newChunkedSink();
        }
        if (j != -1) {
            return newFixedLengthSink(j);
        }
        throw new IllegalStateException("Cannot stream a request body without chunked encoding or a known content length!");
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void cancel() {
        RealConnection connection = this.streamAllocation.connection();
        if (connection != null) {
            connection.cancel();
        }
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void writeRequestHeaders(ab abVar) throws IOException {
        writeRequest(abVar.headers(), RequestLine.get(abVar, this.streamAllocation.connection().route().aRm().type()));
    }

    @Override // okhttp3.internal.http.HttpCodec
    public ae openResponseBody(ad adVar) throws IOException {
        this.streamAllocation.eventListener.f(this.streamAllocation.call);
        String oO = adVar.oO("Content-Type");
        if (!HttpHeaders.hasBody(adVar)) {
            return new RealResponseBody(oO, 0L, cds.e(newFixedLengthSource(0L)));
        }
        if ("chunked".equalsIgnoreCase(adVar.oO("Transfer-Encoding"))) {
            return new RealResponseBody(oO, -1L, cds.e(newChunkedSource(adVar.request().aRf())));
        }
        long contentLength = HttpHeaders.contentLength(adVar);
        if (contentLength != -1) {
            return new RealResponseBody(oO, contentLength, cds.e(newFixedLengthSource(contentLength)));
        }
        return new RealResponseBody(oO, -1L, cds.e(newUnknownLengthSource()));
    }

    public boolean isClosed() {
        return this.state == 6;
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void flushRequest() throws IOException {
        this.sink.flush();
    }

    @Override // okhttp3.internal.http.HttpCodec
    public void finishRequest() throws IOException {
        this.sink.flush();
    }

    public void writeRequest(u uVar, String str) throws IOException {
        if (this.state != 0) {
            throw new IllegalStateException("state: " + this.state);
        }
        this.sink.oW(str).oW("\r\n");
        int size = uVar.size();
        for (int i = 0; i < size; i++) {
            this.sink.oW(uVar.sh(i)).oW(": ").oW(uVar.sj(i)).oW("\r\n");
        }
        this.sink.oW("\r\n");
        this.state = 1;
    }

    @Override // okhttp3.internal.http.HttpCodec
    public ad.a readResponseHeaders(boolean z) throws IOException {
        if (this.state != 1 && this.state != 3) {
            throw new IllegalStateException("state: " + this.state);
        }
        try {
            StatusLine parse = StatusLine.parse(readHeaderLine());
            ad.a d = new ad.a().a(parse.protocol).sp(parse.code).oS(parse.message).d(readHeaders());
            if (z && parse.code == 100) {
                return null;
            }
            if (parse.code == 100) {
                this.state = 3;
                return d;
            }
            this.state = 4;
            return d;
        } catch (EOFException e) {
            IOException iOException = new IOException("unexpected end of stream on " + this.streamAllocation);
            iOException.initCause(e);
            throw iOException;
        }
    }

    private String readHeaderLine() throws IOException {
        String dF = this.source.dF(this.headerLimit);
        this.headerLimit -= dF.length();
        return dF;
    }

    public u readHeaders() throws IOException {
        u.a aVar = new u.a();
        while (true) {
            String readHeaderLine = readHeaderLine();
            if (readHeaderLine.length() != 0) {
                Internal.instance.addLenient(aVar, readHeaderLine);
            } else {
                return aVar.aSD();
            }
        }
    }

    public cea newChunkedSink() {
        if (this.state != 1) {
            throw new IllegalStateException("state: " + this.state);
        }
        this.state = 2;
        return new ChunkedSink();
    }

    public cea newFixedLengthSink(long j) {
        if (this.state != 1) {
            throw new IllegalStateException("state: " + this.state);
        }
        this.state = 2;
        return new FixedLengthSink(j);
    }

    public ceb newFixedLengthSource(long j) throws IOException {
        if (this.state != 4) {
            throw new IllegalStateException("state: " + this.state);
        }
        this.state = 5;
        return new FixedLengthSource(j);
    }

    public ceb newChunkedSource(v vVar) throws IOException {
        if (this.state != 4) {
            throw new IllegalStateException("state: " + this.state);
        }
        this.state = 5;
        return new ChunkedSource(vVar);
    }

    public ceb newUnknownLengthSource() throws IOException {
        if (this.state != 4) {
            throw new IllegalStateException("state: " + this.state);
        }
        if (this.streamAllocation == null) {
            throw new IllegalStateException("streamAllocation == null");
        }
        this.state = 5;
        this.streamAllocation.noNewStreams();
        return new UnknownLengthSource();
    }

    void detachTimeout(cdm cdmVar) {
        cec aUt = cdmVar.aUt();
        cdmVar.a(cec.NONE);
        aUt.clearDeadline();
        aUt.clearTimeout();
    }

    private final class FixedLengthSink implements cea {
        private long bytesRemaining;
        private boolean closed;
        private final cdm timeout;

        FixedLengthSink(long j) {
            this.timeout = new cdm(Http1Codec.this.sink.timeout());
            this.bytesRemaining = j;
        }

        @Override // def.cea
        public cec timeout() {
            return this.timeout;
        }

        @Override // def.cea
        public void write(cdf cdfVar, long j) throws IOException {
            if (this.closed) {
                throw new IllegalStateException("closed");
            }
            Util.checkOffsetAndCount(cdfVar.size(), 0L, j);
            if (j > this.bytesRemaining) {
                throw new ProtocolException("expected " + this.bytesRemaining + " bytes but received " + j);
            }
            Http1Codec.this.sink.write(cdfVar, j);
            this.bytesRemaining -= j;
        }

        @Override // def.cea, java.io.Flushable
        public void flush() throws IOException {
            if (this.closed) {
                return;
            }
            Http1Codec.this.sink.flush();
        }

        @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (this.closed) {
                return;
            }
            this.closed = true;
            if (this.bytesRemaining > 0) {
                throw new ProtocolException("unexpected end of stream");
            }
            Http1Codec.this.detachTimeout(this.timeout);
            Http1Codec.this.state = 3;
        }
    }

    private final class ChunkedSink implements cea {
        private boolean closed;
        private final cdm timeout;

        ChunkedSink() {
            this.timeout = new cdm(Http1Codec.this.sink.timeout());
        }

        @Override // def.cea
        public cec timeout() {
            return this.timeout;
        }

        @Override // def.cea
        public void write(cdf cdfVar, long j) throws IOException {
            if (this.closed) {
                throw new IllegalStateException("closed");
            }
            if (j == 0) {
                return;
            }
            Http1Codec.this.sink.dN(j);
            Http1Codec.this.sink.oW("\r\n");
            Http1Codec.this.sink.write(cdfVar, j);
            Http1Codec.this.sink.oW("\r\n");
        }

        @Override // def.cea, java.io.Flushable
        public synchronized void flush() throws IOException {
            if (this.closed) {
                return;
            }
            Http1Codec.this.sink.flush();
        }

        @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
        public synchronized void close() throws IOException {
            if (this.closed) {
                return;
            }
            this.closed = true;
            Http1Codec.this.sink.oW("0\r\n\r\n");
            Http1Codec.this.detachTimeout(this.timeout);
            Http1Codec.this.state = 3;
        }
    }

    private abstract class AbstractSource implements ceb {
        protected long bytesRead;
        protected boolean closed;
        protected final cdm timeout;

        private AbstractSource() {
            this.timeout = new cdm(Http1Codec.this.source.timeout());
            this.bytesRead = 0L;
        }

        @Override // def.ceb
        public cec timeout() {
            return this.timeout;
        }

        @Override // def.ceb
        public long read(cdf cdfVar, long j) throws IOException {
            try {
                long read = Http1Codec.this.source.read(cdfVar, j);
                if (read > 0) {
                    this.bytesRead += read;
                }
                return read;
            } catch (IOException e) {
                endOfInput(false, e);
                throw e;
            }
        }

        protected final void endOfInput(boolean z, IOException iOException) throws IOException {
            if (Http1Codec.this.state == 6) {
                return;
            }
            if (Http1Codec.this.state != 5) {
                throw new IllegalStateException("state: " + Http1Codec.this.state);
            }
            Http1Codec.this.detachTimeout(this.timeout);
            Http1Codec.this.state = 6;
            if (Http1Codec.this.streamAllocation != null) {
                Http1Codec.this.streamAllocation.streamFinished(!z, Http1Codec.this, this.bytesRead, iOException);
            }
        }
    }

    private class FixedLengthSource extends AbstractSource {
        private long bytesRemaining;

        FixedLengthSource(long j) throws IOException {
            super();
            this.bytesRemaining = j;
            if (this.bytesRemaining == 0) {
                endOfInput(true, null);
            }
        }

        @Override // okhttp3.internal.http1.Http1Codec.AbstractSource, def.ceb
        public long read(cdf cdfVar, long j) throws IOException {
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.closed) {
                throw new IllegalStateException("closed");
            }
            if (this.bytesRemaining == 0) {
                return -1L;
            }
            long read = super.read(cdfVar, Math.min(this.bytesRemaining, j));
            if (read == -1) {
                ProtocolException protocolException = new ProtocolException("unexpected end of stream");
                endOfInput(false, protocolException);
                throw protocolException;
            }
            this.bytesRemaining -= read;
            if (this.bytesRemaining == 0) {
                endOfInput(true, null);
            }
            return read;
        }

        @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (this.closed) {
                return;
            }
            if (this.bytesRemaining != 0 && !Util.discard(this, 100, TimeUnit.MILLISECONDS)) {
                endOfInput(false, null);
            }
            this.closed = true;
        }
    }

    private class ChunkedSource extends AbstractSource {
        private static final long NO_CHUNK_YET = -1;
        private long bytesRemainingInChunk;
        private boolean hasMoreChunks;
        private final v url;

        ChunkedSource(v vVar) {
            super();
            this.bytesRemainingInChunk = -1L;
            this.hasMoreChunks = true;
            this.url = vVar;
        }

        @Override // okhttp3.internal.http1.Http1Codec.AbstractSource, def.ceb
        public long read(cdf cdfVar, long j) throws IOException {
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.closed) {
                throw new IllegalStateException("closed");
            }
            if (!this.hasMoreChunks) {
                return -1L;
            }
            if (this.bytesRemainingInChunk == 0 || this.bytesRemainingInChunk == -1) {
                readChunkSize();
                if (!this.hasMoreChunks) {
                    return -1L;
                }
            }
            long read = super.read(cdfVar, Math.min(j, this.bytesRemainingInChunk));
            if (read == -1) {
                ProtocolException protocolException = new ProtocolException("unexpected end of stream");
                endOfInput(false, protocolException);
                throw protocolException;
            }
            this.bytesRemainingInChunk -= read;
            return read;
        }

        private void readChunkSize() throws IOException {
            if (this.bytesRemainingInChunk != -1) {
                Http1Codec.this.source.aUk();
            }
            try {
                this.bytesRemainingInChunk = Http1Codec.this.source.aUh();
                String trim = Http1Codec.this.source.aUk().trim();
                if (this.bytesRemainingInChunk < 0 || !(trim.isEmpty() || trim.startsWith(";"))) {
                    throw new ProtocolException("expected chunk size and optional extensions but was \"" + this.bytesRemainingInChunk + trim + "\"");
                }
                if (this.bytesRemainingInChunk == 0) {
                    this.hasMoreChunks = false;
                    HttpHeaders.receiveHeaders(Http1Codec.this.client.aTk(), this.url, Http1Codec.this.readHeaders());
                    endOfInput(true, null);
                }
            } catch (NumberFormatException e) {
                throw new ProtocolException(e.getMessage());
            }
        }

        @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (this.closed) {
                return;
            }
            if (this.hasMoreChunks && !Util.discard(this, 100, TimeUnit.MILLISECONDS)) {
                endOfInput(false, null);
            }
            this.closed = true;
        }
    }

    private class UnknownLengthSource extends AbstractSource {
        private boolean inputExhausted;

        UnknownLengthSource() {
            super();
        }

        @Override // okhttp3.internal.http1.Http1Codec.AbstractSource, def.ceb
        public long read(cdf cdfVar, long j) throws IOException {
            if (j < 0) {
                throw new IllegalArgumentException("byteCount < 0: " + j);
            }
            if (this.closed) {
                throw new IllegalStateException("closed");
            }
            if (this.inputExhausted) {
                return -1L;
            }
            long read = super.read(cdfVar, j);
            if (read != -1) {
                return read;
            }
            this.inputExhausted = true;
            endOfInput(true, null);
            return -1L;
        }

        @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (this.closed) {
                return;
            }
            if (!this.inputExhausted) {
                endOfInput(false, null);
            }
            this.closed = true;
        }
    }
}
