package okhttp3;

import android.support.v4.app.NotificationCompat;
import java.io.IOException;
import java.util.ArrayList;
import okhttp3.internal.NamedRunnable;
import okhttp3.internal.cache.CacheInterceptor;
import okhttp3.internal.connection.ConnectInterceptor;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.internal.http.BridgeInterceptor;
import okhttp3.internal.http.CallServerInterceptor;
import okhttp3.internal.http.RealInterceptorChain;
import okhttp3.internal.http.RetryAndFollowUpInterceptor;
import okhttp3.internal.platform.Platform;

/* compiled from: RealCall.java */
/* loaded from: classes2.dex */
final class aa implements e {
    final z client;
    final RetryAndFollowUpInterceptor dXT;
    private r eventListener;
    private boolean executed;
    final boolean forWebSocket;
    final ab originalRequest;

    private aa(z zVar, ab abVar, boolean z) {
        this.client = zVar;
        this.originalRequest = abVar;
        this.forWebSocket = z;
        this.dXT = new RetryAndFollowUpInterceptor(zVar, z);
    }

    static aa a(z zVar, ab abVar, boolean z) {
        aa aaVar = new aa(zVar, abVar, z);
        aaVar.eventListener = zVar.aTv().h(aaVar);
        return aaVar;
    }

    @Override // okhttp3.e
    public ab request() {
        return this.originalRequest;
    }

    @Override // okhttp3.e
    public ad aRN() throws IOException {
        synchronized (this) {
            if (this.executed) {
                throw new IllegalStateException("Already Executed");
            }
            this.executed = true;
        }
        aTy();
        this.eventListener.a(this);
        try {
            try {
                this.client.aTs().a(this);
                ad aTC = aTC();
                if (aTC != null) {
                    return aTC;
                }
                throw new IOException("Canceled");
            } catch (IOException e) {
                this.eventListener.a(this, e);
                throw e;
            }
        } finally {
            this.client.aTs().b(this);
        }
    }

    private void aTy() {
        this.dXT.setCallStackTrace(Platform.get().getStackTraceForCloseable("response.body().close()"));
    }

    @Override // okhttp3.e
    public void a(f fVar) {
        synchronized (this) {
            if (this.executed) {
                throw new IllegalStateException("Already Executed");
            }
            this.executed = true;
        }
        aTy();
        this.eventListener.a(this);
        this.client.aTs().a(new a(fVar));
    }

    @Override // okhttp3.e
    public void cancel() {
        this.dXT.cancel();
    }

    @Override // okhttp3.e
    public synchronized boolean isExecuted() {
        return this.executed;
    }

    @Override // okhttp3.e
    public boolean isCanceled() {
        return this.dXT.isCanceled();
    }

    @Override // okhttp3.e
    /* renamed from: aTz, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public aa clone() {
        return a(this.client, this.originalRequest, this.forWebSocket);
    }

    StreamAllocation streamAllocation() {
        return this.dXT.streamAllocation();
    }

    /* compiled from: RealCall.java */
    final class a extends NamedRunnable {
        private final f dXU;

        a(f fVar) {
            super("OkHttp %s", aa.this.aTB());
            this.dXU = fVar;
        }

        String aSK() {
            return aa.this.originalRequest.aRf().aSK();
        }

        ab request() {
            return aa.this.originalRequest;
        }

        aa aTD() {
            return aa.this;
        }

        @Override // okhttp3.internal.NamedRunnable
        protected void execute() {
            IOException e;
            ad aTC;
            boolean z = true;
            try {
                try {
                    aTC = aa.this.aTC();
                } catch (IOException e2) {
                    e = e2;
                    z = false;
                }
                try {
                    if (aa.this.dXT.isCanceled()) {
                        this.dXU.onFailure(aa.this, new IOException("Canceled"));
                    } else {
                        this.dXU.onResponse(aa.this, aTC);
                    }
                } catch (IOException e3) {
                    e = e3;
                    if (!z) {
                        aa.this.eventListener.a(aa.this, e);
                        this.dXU.onFailure(aa.this, e);
                    } else {
                        Platform.get().log(4, "Callback failure for " + aa.this.aTA(), e);
                    }
                }
            } finally {
                aa.this.client.aTs().c(this);
            }
        }
    }

    String aTA() {
        StringBuilder sb = new StringBuilder();
        sb.append(isCanceled() ? "canceled " : "");
        sb.append(this.forWebSocket ? "web socket" : NotificationCompat.CATEGORY_CALL);
        sb.append(" to ");
        sb.append(aTB());
        return sb.toString();
    }

    String aTB() {
        return this.originalRequest.aRf().aSW();
    }

    ad aTC() throws IOException {
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(this.client.aTt());
        arrayList.add(this.dXT);
        arrayList.add(new BridgeInterceptor(this.client.aTk()));
        arrayList.add(new CacheInterceptor(this.client.aTm()));
        arrayList.add(new ConnectInterceptor(this.client));
        if (!this.forWebSocket) {
            arrayList.addAll(this.client.aTu());
        }
        arrayList.add(new CallServerInterceptor(this.forWebSocket));
        return new RealInterceptorChain(arrayList, null, null, null, 0, this.originalRequest, this, this.eventListener, this.client.connectTimeoutMillis(), this.client.readTimeoutMillis(), this.client.writeTimeoutMillis()).proceed(this.originalRequest);
    }
}
