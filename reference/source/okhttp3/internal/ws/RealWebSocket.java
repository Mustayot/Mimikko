package okhttp3.internal.ws;

import def.cdg;
import def.cdh;
import def.cdi;
import def.cds;
import java.io.Closeable;
import java.io.IOException;
import java.net.ProtocolException;
import java.net.SocketTimeoutException;
import java.util.ArrayDeque;
import java.util.Collections;
import java.util.List;
import java.util.Random;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import javax.annotation.Nullable;
import okhttp3.Protocol;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.ag;
import okhttp3.ah;
import okhttp3.e;
import okhttp3.f;
import okhttp3.internal.Internal;
import okhttp3.internal.Util;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.internal.ws.WebSocketReader;
import okhttp3.r;
import okhttp3.z;

/* loaded from: classes.dex */
public final class RealWebSocket implements ag, WebSocketReader.FrameCallback {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final long CANCEL_AFTER_CLOSE_MILLIS = 60000;
    private static final long MAX_QUEUE_SIZE = 16777216;
    private static final List<Protocol> ONLY_HTTP1 = Collections.singletonList(Protocol.HTTP_1_1);
    private boolean awaitingPong;
    private e call;
    private ScheduledFuture<?> cancelFuture;
    private boolean enqueuedClose;
    private ScheduledExecutorService executor;
    private boolean failed;
    private final String key;
    final ah listener;
    private final ab originalRequest;
    private final long pingIntervalMillis;
    private long queueSize;
    private final Random random;
    private WebSocketReader reader;
    private String receivedCloseReason;
    private int receivedPingCount;
    private int receivedPongCount;
    private int sentPingCount;
    private Streams streams;
    private WebSocketWriter writer;
    private final Runnable writerRunnable;
    private final ArrayDeque<cdi> pongQueue = new ArrayDeque<>();
    private final ArrayDeque<Object> messageAndCloseQueue = new ArrayDeque<>();
    private int receivedCloseCode = -1;

    public RealWebSocket(ab abVar, ah ahVar, Random random, long j) {
        if (!"GET".equals(abVar.method())) {
            throw new IllegalArgumentException("Request must be GET: " + abVar.method());
        }
        this.originalRequest = abVar;
        this.listener = ahVar;
        this.random = random;
        this.pingIntervalMillis = j;
        byte[] bArr = new byte[16];
        random.nextBytes(bArr);
        this.key = cdi.of(bArr).base64();
        this.writerRunnable = new Runnable() { // from class: okhttp3.internal.ws.RealWebSocket.1
            @Override // java.lang.Runnable
            public void run() {
                do {
                    try {
                    } catch (IOException e) {
                        RealWebSocket.this.failWebSocket(e, null);
                        return;
                    }
                } while (RealWebSocket.this.writeOneFrame());
            }
        };
    }

    @Override // okhttp3.ag
    public ab request() {
        return this.originalRequest;
    }

    @Override // okhttp3.ag
    public synchronized long queueSize() {
        return this.queueSize;
    }

    @Override // okhttp3.ag
    public void cancel() {
        this.call.cancel();
    }

    public void connect(z zVar) {
        z aTx = zVar.aTw().b(r.dWN).ch(ONLY_HTTP1).aTx();
        final ab build = this.originalRequest.aTF().aP("Upgrade", "websocket").aP("Connection", "Upgrade").aP("Sec-WebSocket-Key", this.key).aP("Sec-WebSocket-Version", "13").build();
        this.call = Internal.instance.newWebSocketCall(aTx, build);
        this.call.a(new f() { // from class: okhttp3.internal.ws.RealWebSocket.2
            @Override // okhttp3.f
            public void onResponse(e eVar, ad adVar) {
                try {
                    RealWebSocket.this.checkResponse(adVar);
                    StreamAllocation streamAllocation = Internal.instance.streamAllocation(eVar);
                    streamAllocation.noNewStreams();
                    Streams newWebSocketStreams = streamAllocation.connection().newWebSocketStreams(streamAllocation);
                    try {
                        RealWebSocket.this.listener.a(RealWebSocket.this, adVar);
                        RealWebSocket.this.initReaderAndWriter("OkHttp WebSocket " + build.aRf().aSW(), newWebSocketStreams);
                        streamAllocation.connection().socket().setSoTimeout(0);
                        RealWebSocket.this.loopReader();
                    } catch (Exception e) {
                        RealWebSocket.this.failWebSocket(e, null);
                    }
                } catch (ProtocolException e2) {
                    RealWebSocket.this.failWebSocket(e2, adVar);
                    Util.closeQuietly(adVar);
                }
            }

            @Override // okhttp3.f
            public void onFailure(e eVar, IOException iOException) {
                RealWebSocket.this.failWebSocket(iOException, null);
            }
        });
    }

    void checkResponse(ad adVar) throws ProtocolException {
        if (adVar.code() != 101) {
            throw new ProtocolException("Expected HTTP 101 response but was '" + adVar.code() + " " + adVar.message() + "'");
        }
        String oO = adVar.oO("Connection");
        if (!"Upgrade".equalsIgnoreCase(oO)) {
            throw new ProtocolException("Expected 'Connection' header value 'Upgrade' but was '" + oO + "'");
        }
        String oO2 = adVar.oO("Upgrade");
        if (!"websocket".equalsIgnoreCase(oO2)) {
            throw new ProtocolException("Expected 'Upgrade' header value 'websocket' but was '" + oO2 + "'");
        }
        String oO3 = adVar.oO("Sec-WebSocket-Accept");
        String base64 = cdi.encodeUtf8(this.key + "258EAFA5-E914-47DA-95CA-C5AB0DC85B11").sha1().base64();
        if (base64.equals(oO3)) {
            return;
        }
        throw new ProtocolException("Expected 'Sec-WebSocket-Accept' header value '" + base64 + "' but was '" + oO3 + "'");
    }

    public void initReaderAndWriter(String str, Streams streams) throws IOException {
        synchronized (this) {
            this.streams = streams;
            this.writer = new WebSocketWriter(streams.client, streams.sink, this.random);
            this.executor = new ScheduledThreadPoolExecutor(1, Util.threadFactory(str, false));
            if (this.pingIntervalMillis != 0) {
                this.executor.scheduleAtFixedRate(new PingRunnable(), this.pingIntervalMillis, this.pingIntervalMillis, TimeUnit.MILLISECONDS);
            }
            if (!this.messageAndCloseQueue.isEmpty()) {
                runWriter();
            }
        }
        this.reader = new WebSocketReader(streams.client, streams.source, this);
    }

    public void loopReader() throws IOException {
        while (this.receivedCloseCode == -1) {
            this.reader.processNextFrame();
        }
    }

    boolean processNextFrame() throws IOException {
        try {
            this.reader.processNextFrame();
            return this.receivedCloseCode == -1;
        } catch (Exception e) {
            failWebSocket(e, null);
            return false;
        }
    }

    void awaitTermination(int i, TimeUnit timeUnit) throws InterruptedException {
        this.executor.awaitTermination(i, timeUnit);
    }

    void tearDown() throws InterruptedException {
        if (this.cancelFuture != null) {
            this.cancelFuture.cancel(false);
        }
        this.executor.shutdown();
        this.executor.awaitTermination(10L, TimeUnit.SECONDS);
    }

    synchronized int sentPingCount() {
        return this.sentPingCount;
    }

    synchronized int receivedPingCount() {
        return this.receivedPingCount;
    }

    synchronized int receivedPongCount() {
        return this.receivedPongCount;
    }

    @Override // okhttp3.internal.ws.WebSocketReader.FrameCallback
    public void onReadMessage(String str) throws IOException {
        this.listener.a(this, str);
    }

    @Override // okhttp3.internal.ws.WebSocketReader.FrameCallback
    public void onReadMessage(cdi cdiVar) throws IOException {
        this.listener.a(this, cdiVar);
    }

    @Override // okhttp3.internal.ws.WebSocketReader.FrameCallback
    public synchronized void onReadPing(cdi cdiVar) {
        if (!this.failed && (!this.enqueuedClose || !this.messageAndCloseQueue.isEmpty())) {
            this.pongQueue.add(cdiVar);
            runWriter();
            this.receivedPingCount++;
        }
    }

    @Override // okhttp3.internal.ws.WebSocketReader.FrameCallback
    public synchronized void onReadPong(cdi cdiVar) {
        this.receivedPongCount++;
        this.awaitingPong = false;
    }

    @Override // okhttp3.internal.ws.WebSocketReader.FrameCallback
    public void onReadClose(int i, String str) {
        Streams streams;
        if (i == -1) {
            throw new IllegalArgumentException();
        }
        synchronized (this) {
            if (this.receivedCloseCode != -1) {
                throw new IllegalStateException("already closed");
            }
            this.receivedCloseCode = i;
            this.receivedCloseReason = str;
            if (this.enqueuedClose && this.messageAndCloseQueue.isEmpty()) {
                streams = this.streams;
                this.streams = null;
                if (this.cancelFuture != null) {
                    this.cancelFuture.cancel(false);
                }
                this.executor.shutdown();
            } else {
                streams = null;
            }
        }
        try {
            this.listener.a(this, i, str);
            if (streams != null) {
                this.listener.b(this, i, str);
            }
        } finally {
            Util.closeQuietly(streams);
        }
    }

    @Override // okhttp3.ag
    public boolean send(String str) {
        if (str == null) {
            throw new NullPointerException("text == null");
        }
        return send(cdi.encodeUtf8(str), 1);
    }

    @Override // okhttp3.ag
    public boolean send(cdi cdiVar) {
        if (cdiVar == null) {
            throw new NullPointerException("bytes == null");
        }
        return send(cdiVar, 2);
    }

    private synchronized boolean send(cdi cdiVar, int i) {
        if (!this.failed && !this.enqueuedClose) {
            if (this.queueSize + cdiVar.size() > MAX_QUEUE_SIZE) {
                close(1001, null);
                return false;
            }
            this.queueSize += cdiVar.size();
            this.messageAndCloseQueue.add(new Message(i, cdiVar));
            runWriter();
            return true;
        }
        return false;
    }

    synchronized boolean pong(cdi cdiVar) {
        if (!this.failed && (!this.enqueuedClose || !this.messageAndCloseQueue.isEmpty())) {
            this.pongQueue.add(cdiVar);
            runWriter();
            return true;
        }
        return false;
    }

    @Override // okhttp3.ag
    public boolean close(int i, String str) {
        return close(i, str, CANCEL_AFTER_CLOSE_MILLIS);
    }

    synchronized boolean close(int i, String str, long j) {
        WebSocketProtocol.validateCloseCode(i);
        cdi cdiVar = null;
        if (str != null) {
            cdiVar = cdi.encodeUtf8(str);
            if (cdiVar.size() > 123) {
                throw new IllegalArgumentException("reason.size() > 123: " + str);
            }
        }
        if (!this.failed && !this.enqueuedClose) {
            this.enqueuedClose = true;
            this.messageAndCloseQueue.add(new Close(i, cdiVar, j));
            runWriter();
            return true;
        }
        return false;
    }

    private void runWriter() {
        if (this.executor != null) {
            this.executor.execute(this.writerRunnable);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0052 A[Catch: all -> 0x0056, TRY_ENTER, TryCatch #1 {all -> 0x0056, blocks: (B:18:0x0052, B:21:0x0058, B:23:0x005c, B:24:0x0078, B:32:0x0087, B:33:0x0088, B:35:0x008c, B:37:0x0097, B:38:0x00a1, B:39:0x00a6, B:26:0x0079, B:27:0x0083), top: B:16:0x0050, inners: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0058 A[Catch: all -> 0x0056, TryCatch #1 {all -> 0x0056, blocks: (B:18:0x0052, B:21:0x0058, B:23:0x005c, B:24:0x0078, B:32:0x0087, B:33:0x0088, B:35:0x008c, B:37:0x0097, B:38:0x00a1, B:39:0x00a6, B:26:0x0079, B:27:0x0083), top: B:16:0x0050, inners: #0 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    boolean writeOneFrame() throws IOException {
        Object obj;
        String str;
        int i;
        synchronized (this) {
            if (this.failed) {
                return false;
            }
            WebSocketWriter webSocketWriter = this.writer;
            cdi poll = this.pongQueue.poll();
            Streams streams = null;
            try {
                if (poll == null) {
                    obj = this.messageAndCloseQueue.poll();
                    if (obj instanceof Close) {
                        i = this.receivedCloseCode;
                        str = this.receivedCloseReason;
                        if (i != -1) {
                            Streams streams2 = this.streams;
                            this.streams = null;
                            this.executor.shutdown();
                            streams = streams2;
                        } else {
                            this.cancelFuture = this.executor.schedule(new CancelRunnable(), ((Close) obj).cancelAfterCloseMillis, TimeUnit.MILLISECONDS);
                        }
                        if (poll == null) {
                            webSocketWriter.writePong(poll);
                        } else if (obj instanceof Message) {
                            cdi cdiVar = ((Message) obj).data;
                            cdg f = cds.f(webSocketWriter.newMessageSink(((Message) obj).formatOpcode, cdiVar.size()));
                            f.d(cdiVar);
                            f.close();
                            synchronized (this) {
                                this.queueSize -= cdiVar.size();
                            }
                        } else if (obj instanceof Close) {
                            Close close = (Close) obj;
                            webSocketWriter.writeClose(close.code, close.reason);
                            if (streams != null) {
                                this.listener.b(this, i, str);
                            }
                        } else {
                            throw new AssertionError();
                        }
                        Util.closeQuietly(streams);
                        return true;
                    }
                    if (obj == null) {
                        return false;
                    }
                    str = null;
                } else {
                    obj = null;
                    str = null;
                }
                if (poll == null) {
                }
                Util.closeQuietly(streams);
                return true;
            } catch (Throwable th) {
                Util.closeQuietly(streams);
                throw th;
            }
            i = -1;
        }
    }

    /* loaded from: classes2.dex */
    private final class PingRunnable implements Runnable {
        PingRunnable() {
        }

        @Override // java.lang.Runnable
        public void run() {
            RealWebSocket.this.writePingFrame();
        }
    }

    void writePingFrame() {
        synchronized (this) {
            if (this.failed) {
                return;
            }
            WebSocketWriter webSocketWriter = this.writer;
            int i = this.awaitingPong ? this.sentPingCount : -1;
            this.sentPingCount++;
            this.awaitingPong = true;
            if (i != -1) {
                failWebSocket(new SocketTimeoutException("sent ping but didn't receive pong within " + this.pingIntervalMillis + "ms (after " + (i - 1) + " successful ping/pongs)"), null);
                return;
            }
            try {
                webSocketWriter.writePing(cdi.EMPTY);
            } catch (IOException e) {
                failWebSocket(e, null);
            }
        }
    }

    public void failWebSocket(Exception exc, @Nullable ad adVar) {
        synchronized (this) {
            if (this.failed) {
                return;
            }
            this.failed = true;
            Streams streams = this.streams;
            this.streams = null;
            if (this.cancelFuture != null) {
                this.cancelFuture.cancel(false);
            }
            if (this.executor != null) {
                this.executor.shutdown();
            }
            try {
                this.listener.a(this, exc, adVar);
            } finally {
                Util.closeQuietly(streams);
            }
        }
    }

    /* loaded from: classes2.dex */
    static final class Message {
        final cdi data;
        final int formatOpcode;

        Message(int i, cdi cdiVar) {
            this.formatOpcode = i;
            this.data = cdiVar;
        }
    }

    /* loaded from: classes2.dex */
    static final class Close {
        final long cancelAfterCloseMillis;
        final int code;
        final cdi reason;

        Close(int i, cdi cdiVar, long j) {
            this.code = i;
            this.reason = cdiVar;
            this.cancelAfterCloseMillis = j;
        }
    }

    /* loaded from: classes2.dex */
    public static abstract class Streams implements Closeable {
        public final boolean client;
        public final cdg sink;
        public final cdh source;

        public Streams(boolean z, cdh cdhVar, cdg cdgVar) {
            this.client = z;
            this.source = cdhVar;
            this.sink = cdgVar;
        }
    }

    /* loaded from: classes2.dex */
    final class CancelRunnable implements Runnable {
        CancelRunnable() {
        }

        @Override // java.lang.Runnable
        public void run() {
            RealWebSocket.this.cancel();
        }
    }
}
