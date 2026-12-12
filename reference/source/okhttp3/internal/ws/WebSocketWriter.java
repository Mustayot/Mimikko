package okhttp3.internal.ws;

import android.support.v4.media.session.PlaybackStateCompat;
import def.cdf;
import def.cdg;
import def.cdi;
import def.cea;
import def.cec;
import java.io.IOException;
import java.util.Random;

/* loaded from: classes2.dex */
final class WebSocketWriter {
    boolean activeWriter;
    final cdf buffer = new cdf();
    final FrameSink frameSink = new FrameSink();
    final boolean isClient;
    private final cdf.a maskCursor;
    private final byte[] maskKey;
    final Random random;
    final cdg sink;
    final cdf sinkBuffer;
    boolean writerClosed;

    WebSocketWriter(boolean z, cdg cdgVar, Random random) {
        if (cdgVar == null) {
            throw new NullPointerException("sink == null");
        }
        if (random == null) {
            throw new NullPointerException("random == null");
        }
        this.isClient = z;
        this.sink = cdgVar;
        this.sinkBuffer = cdgVar.aTW();
        this.random = random;
        this.maskKey = z ? new byte[4] : null;
        this.maskCursor = z ? new cdf.a() : null;
    }

    void writePing(cdi cdiVar) throws IOException {
        writeControlFrame(9, cdiVar);
    }

    void writePong(cdi cdiVar) throws IOException {
        writeControlFrame(10, cdiVar);
    }

    void writeClose(int i, cdi cdiVar) throws IOException {
        cdi cdiVar2 = cdi.EMPTY;
        if (i != 0 || cdiVar != null) {
            if (i != 0) {
                WebSocketProtocol.validateCloseCode(i);
            }
            cdf cdfVar = new cdf();
            cdfVar.sB(i);
            if (cdiVar != null) {
                cdfVar.d(cdiVar);
            }
            cdiVar2 = cdfVar.readByteString();
        }
        try {
            writeControlFrame(8, cdiVar2);
        } finally {
            this.writerClosed = true;
        }
    }

    private void writeControlFrame(int i, cdi cdiVar) throws IOException {
        if (this.writerClosed) {
            throw new IOException("closed");
        }
        int size = cdiVar.size();
        if (size > 125) {
            throw new IllegalArgumentException("Payload size must be less than or equal to 125");
        }
        this.sinkBuffer.sC(i | 128);
        if (this.isClient) {
            this.sinkBuffer.sC(size | 128);
            this.random.nextBytes(this.maskKey);
            this.sinkBuffer.bk(this.maskKey);
            if (size > 0) {
                long size2 = this.sinkBuffer.size();
                this.sinkBuffer.d(cdiVar);
                this.sinkBuffer.b(this.maskCursor);
                this.maskCursor.dR(size2);
                WebSocketProtocol.toggleMask(this.maskCursor, this.maskKey);
                this.maskCursor.close();
            }
        } else {
            this.sinkBuffer.sC(size);
            this.sinkBuffer.d(cdiVar);
        }
        this.sink.flush();
    }

    cea newMessageSink(int i, long j) {
        if (this.activeWriter) {
            throw new IllegalStateException("Another message writer is active. Did you call close()?");
        }
        this.activeWriter = true;
        this.frameSink.formatOpcode = i;
        this.frameSink.contentLength = j;
        this.frameSink.isFirstFrame = true;
        this.frameSink.closed = false;
        return this.frameSink;
    }

    void writeMessageFrame(int i, long j, boolean z, boolean z2) throws IOException {
        if (this.writerClosed) {
            throw new IOException("closed");
        }
        if (!z) {
            i = 0;
        }
        if (z2) {
            i |= 128;
        }
        this.sinkBuffer.sC(i);
        int i2 = this.isClient ? 128 : 0;
        if (j <= 125) {
            this.sinkBuffer.sC(((int) j) | i2);
        } else if (j <= 65535) {
            this.sinkBuffer.sC(i2 | 126);
            this.sinkBuffer.sB((int) j);
        } else {
            this.sinkBuffer.sC(i2 | 127);
            this.sinkBuffer.dQ(j);
        }
        if (this.isClient) {
            this.random.nextBytes(this.maskKey);
            this.sinkBuffer.bk(this.maskKey);
            if (j > 0) {
                long size = this.sinkBuffer.size();
                this.sinkBuffer.write(this.buffer, j);
                this.sinkBuffer.b(this.maskCursor);
                this.maskCursor.dR(size);
                WebSocketProtocol.toggleMask(this.maskCursor, this.maskKey);
                this.maskCursor.close();
            }
        } else {
            this.sinkBuffer.write(this.buffer, j);
        }
        this.sink.aTZ();
    }

    final class FrameSink implements cea {
        boolean closed;
        long contentLength;
        int formatOpcode;
        boolean isFirstFrame;

        FrameSink() {
        }

        @Override // def.cea
        public void write(cdf cdfVar, long j) throws IOException {
            if (this.closed) {
                throw new IOException("closed");
            }
            WebSocketWriter.this.buffer.write(cdfVar, j);
            boolean z = this.isFirstFrame && this.contentLength != -1 && WebSocketWriter.this.buffer.size() > this.contentLength - PlaybackStateCompat.ACTION_PLAY_FROM_URI;
            long aUc = WebSocketWriter.this.buffer.aUc();
            if (aUc <= 0 || z) {
                return;
            }
            WebSocketWriter.this.writeMessageFrame(this.formatOpcode, aUc, this.isFirstFrame, false);
            this.isFirstFrame = false;
        }

        @Override // def.cea, java.io.Flushable
        public void flush() throws IOException {
            if (this.closed) {
                throw new IOException("closed");
            }
            WebSocketWriter.this.writeMessageFrame(this.formatOpcode, WebSocketWriter.this.buffer.size(), this.isFirstFrame, false);
            this.isFirstFrame = false;
        }

        @Override // def.cea
        public cec timeout() {
            return WebSocketWriter.this.sink.timeout();
        }

        @Override // def.cea, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            if (this.closed) {
                throw new IOException("closed");
            }
            WebSocketWriter.this.writeMessageFrame(this.formatOpcode, WebSocketWriter.this.buffer.size(), this.isFirstFrame, true);
            this.closed = true;
            WebSocketWriter.this.activeWriter = false;
        }
    }
}
