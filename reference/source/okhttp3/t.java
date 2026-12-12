package okhttp3;

import java.io.IOException;
import java.security.Principal;
import java.security.cert.Certificate;
import java.security.cert.X509Certificate;
import java.util.Collections;
import java.util.List;
import javax.annotation.Nullable;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSession;
import okhttp3.internal.Util;

/* compiled from: Handshake.java */
/* loaded from: classes.dex */
public final class t {
    private final TlsVersion dWT;
    private final i dWU;
    private final List<Certificate> dWV;
    private final List<Certificate> dWW;

    private t(TlsVersion tlsVersion, i iVar, List<Certificate> list, List<Certificate> list2) {
        this.dWT = tlsVersion;
        this.dWU = iVar;
        this.dWV = list;
        this.dWW = list2;
    }

    public static t a(SSLSession sSLSession) throws IOException {
        Certificate[] certificateArr;
        List emptyList;
        List emptyList2;
        String cipherSuite = sSLSession.getCipherSuite();
        if (cipherSuite == null) {
            throw new IllegalStateException("cipherSuite == null");
        }
        if ("SSL_NULL_WITH_NULL_NULL".equals(cipherSuite)) {
            throw new IOException("cipherSuite == SSL_NULL_WITH_NULL_NULL");
        }
        i nW = i.nW(cipherSuite);
        String protocol = sSLSession.getProtocol();
        if (protocol == null) {
            throw new IllegalStateException("tlsVersion == null");
        }
        if ("NONE".equals(protocol)) {
            throw new IOException("tlsVersion == NONE");
        }
        TlsVersion forJavaName = TlsVersion.forJavaName(protocol);
        try {
            certificateArr = sSLSession.getPeerCertificates();
        } catch (SSLPeerUnverifiedException unused) {
            certificateArr = null;
        }
        if (certificateArr != null) {
            emptyList = Util.immutableList(certificateArr);
        } else {
            emptyList = Collections.emptyList();
        }
        Certificate[] localCertificates = sSLSession.getLocalCertificates();
        if (localCertificates != null) {
            emptyList2 = Util.immutableList(localCertificates);
        } else {
            emptyList2 = Collections.emptyList();
        }
        return new t(forJavaName, nW, emptyList, emptyList2);
    }

    public static t a(TlsVersion tlsVersion, i iVar, List<Certificate> list, List<Certificate> list2) {
        if (tlsVersion == null) {
            throw new NullPointerException("tlsVersion == null");
        }
        if (iVar == null) {
            throw new NullPointerException("cipherSuite == null");
        }
        return new t(tlsVersion, iVar, Util.immutableList(list), Util.immutableList(list2));
    }

    public TlsVersion aSt() {
        return this.dWT;
    }

    public i aSu() {
        return this.dWU;
    }

    public List<Certificate> aSv() {
        return this.dWV;
    }

    @Nullable
    public Principal aSw() {
        if (this.dWV.isEmpty()) {
            return null;
        }
        return ((X509Certificate) this.dWV.get(0)).getSubjectX500Principal();
    }

    public List<Certificate> aSx() {
        return this.dWW;
    }

    @Nullable
    public Principal aSy() {
        if (this.dWW.isEmpty()) {
            return null;
        }
        return ((X509Certificate) this.dWW.get(0)).getSubjectX500Principal();
    }

    public boolean equals(@Nullable Object obj) {
        if (!(obj instanceof t)) {
            return false;
        }
        t tVar = (t) obj;
        return this.dWT.equals(tVar.dWT) && this.dWU.equals(tVar.dWU) && this.dWV.equals(tVar.dWV) && this.dWW.equals(tVar.dWW);
    }

    public int hashCode() {
        return ((((((527 + this.dWT.hashCode()) * 31) + this.dWU.hashCode()) * 31) + this.dWV.hashCode()) * 31) + this.dWW.hashCode();
    }
}
