package okhttp3;

import java.util.Arrays;
import java.util.List;
import javax.annotation.Nullable;
import javax.net.ssl.SSLSocket;
import okhttp3.internal.Util;

/* compiled from: ConnectionSpec.java */
/* loaded from: classes.dex */
public final class l {
    private static final i[] dWl = {i.dVT, i.dVX, i.dVU, i.dVY, i.dWe, i.dWd};
    private static final i[] dWm = {i.dVT, i.dVX, i.dVU, i.dVY, i.dWe, i.dWd, i.dVE, i.dVF, i.dVc, i.dVd, i.dUA, i.dUE, i.dUe};
    public static final l dWn = new a(true).a(dWl).a(TlsVersion.TLS_1_2).gF(true).aSa();
    public static final l dWo = new a(true).a(dWm).a(TlsVersion.TLS_1_2, TlsVersion.TLS_1_1, TlsVersion.TLS_1_0).gF(true).aSa();
    public static final l dWp = new a(dWo).a(TlsVersion.TLS_1_0).gF(true).aSa();
    public static final l dWq = new a(false).aSa();
    final boolean dWr;
    final boolean dWs;

    @Nullable
    final String[] dWt;

    @Nullable
    final String[] dWu;

    l(a aVar) {
        this.dWr = aVar.dWr;
        this.dWt = aVar.dWt;
        this.dWu = aVar.dWu;
        this.dWs = aVar.dWs;
    }

    public boolean aRU() {
        return this.dWr;
    }

    @Nullable
    public List<i> aRV() {
        if (this.dWt != null) {
            return i.forJavaNames(this.dWt);
        }
        return null;
    }

    @Nullable
    public List<TlsVersion> aRW() {
        if (this.dWu != null) {
            return TlsVersion.forJavaNames(this.dWu);
        }
        return null;
    }

    public boolean aRX() {
        return this.dWs;
    }

    void a(SSLSocket sSLSocket, boolean z) {
        l b = b(sSLSocket, z);
        if (b.dWu != null) {
            sSLSocket.setEnabledProtocols(b.dWu);
        }
        if (b.dWt != null) {
            sSLSocket.setEnabledCipherSuites(b.dWt);
        }
    }

    private l b(SSLSocket sSLSocket, boolean z) {
        String[] enabledCipherSuites;
        String[] enabledProtocols;
        if (this.dWt != null) {
            enabledCipherSuites = Util.intersect(i.dTV, sSLSocket.getEnabledCipherSuites(), this.dWt);
        } else {
            enabledCipherSuites = sSLSocket.getEnabledCipherSuites();
        }
        if (this.dWu != null) {
            enabledProtocols = Util.intersect(Util.NATURAL_ORDER, sSLSocket.getEnabledProtocols(), this.dWu);
        } else {
            enabledProtocols = sSLSocket.getEnabledProtocols();
        }
        String[] supportedCipherSuites = sSLSocket.getSupportedCipherSuites();
        int indexOf = Util.indexOf(i.dTV, supportedCipherSuites, "TLS_FALLBACK_SCSV");
        if (z && indexOf != -1) {
            enabledCipherSuites = Util.concat(enabledCipherSuites, supportedCipherSuites[indexOf]);
        }
        return new a(this).z(enabledCipherSuites).A(enabledProtocols).aSa();
    }

    public boolean a(SSLSocket sSLSocket) {
        if (!this.dWr) {
            return false;
        }
        if (this.dWu == null || Util.nonEmptyIntersection(Util.NATURAL_ORDER, this.dWu, sSLSocket.getEnabledProtocols())) {
            return this.dWt == null || Util.nonEmptyIntersection(i.dTV, this.dWt, sSLSocket.getEnabledCipherSuites());
        }
        return false;
    }

    public boolean equals(@Nullable Object obj) {
        if (!(obj instanceof l)) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        l lVar = (l) obj;
        if (this.dWr != lVar.dWr) {
            return false;
        }
        return !this.dWr || (Arrays.equals(this.dWt, lVar.dWt) && Arrays.equals(this.dWu, lVar.dWu) && this.dWs == lVar.dWs);
    }

    public int hashCode() {
        if (this.dWr) {
            return ((((527 + Arrays.hashCode(this.dWt)) * 31) + Arrays.hashCode(this.dWu)) * 31) + (!this.dWs ? 1 : 0);
        }
        return 17;
    }

    public String toString() {
        if (!this.dWr) {
            return "ConnectionSpec()";
        }
        return "ConnectionSpec(cipherSuites=" + (this.dWt != null ? aRV().toString() : "[all enabled]") + ", tlsVersions=" + (this.dWu != null ? aRW().toString() : "[all enabled]") + ", supportsTlsExtensions=" + this.dWs + ")";
    }

    /* compiled from: ConnectionSpec.java */
    public static final class a {
        boolean dWr;
        boolean dWs;

        @Nullable
        String[] dWt;

        @Nullable
        String[] dWu;

        a(boolean z) {
            this.dWr = z;
        }

        public a(l lVar) {
            this.dWr = lVar.dWr;
            this.dWt = lVar.dWt;
            this.dWu = lVar.dWu;
            this.dWs = lVar.dWs;
        }

        public a aRY() {
            if (!this.dWr) {
                throw new IllegalStateException("no cipher suites for cleartext connections");
            }
            this.dWt = null;
            return this;
        }

        public a a(i... iVarArr) {
            if (!this.dWr) {
                throw new IllegalStateException("no cipher suites for cleartext connections");
            }
            String[] strArr = new String[iVarArr.length];
            for (int i = 0; i < iVarArr.length; i++) {
                strArr[i] = iVarArr[i].javaName;
            }
            return z(strArr);
        }

        public a z(String... strArr) {
            if (!this.dWr) {
                throw new IllegalStateException("no cipher suites for cleartext connections");
            }
            if (strArr.length == 0) {
                throw new IllegalArgumentException("At least one cipher suite is required");
            }
            this.dWt = (String[]) strArr.clone();
            return this;
        }

        public a aRZ() {
            if (!this.dWr) {
                throw new IllegalStateException("no TLS versions for cleartext connections");
            }
            this.dWu = null;
            return this;
        }

        public a a(TlsVersion... tlsVersionArr) {
            if (!this.dWr) {
                throw new IllegalStateException("no TLS versions for cleartext connections");
            }
            String[] strArr = new String[tlsVersionArr.length];
            for (int i = 0; i < tlsVersionArr.length; i++) {
                strArr[i] = tlsVersionArr[i].javaName;
            }
            return A(strArr);
        }

        public a A(String... strArr) {
            if (!this.dWr) {
                throw new IllegalStateException("no TLS versions for cleartext connections");
            }
            if (strArr.length == 0) {
                throw new IllegalArgumentException("At least one TLS version is required");
            }
            this.dWu = (String[]) strArr.clone();
            return this;
        }

        public a gF(boolean z) {
            if (!this.dWr) {
                throw new IllegalStateException("no TLS extensions for cleartext connections");
            }
            this.dWs = z;
            return this;
        }

        public l aSa() {
            return new l(this);
        }
    }
}
