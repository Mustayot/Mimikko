package okhttp3;

import def.cdi;
import java.security.cert.Certificate;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import javax.annotation.Nullable;
import javax.net.ssl.SSLPeerUnverifiedException;
import okhttp3.internal.Util;
import okhttp3.internal.tls.CertificateChainCleaner;

/* compiled from: CertificatePinner.java */
/* loaded from: classes.dex */
public final class g {
    public static final g dTL = new a().aRP();
    private final Set<b> dTM;

    @Nullable
    private final CertificateChainCleaner dTN;

    g(Set<b> set, @Nullable CertificateChainCleaner certificateChainCleaner) {
        this.dTM = set;
        this.dTN = certificateChainCleaner;
    }

    public boolean equals(@Nullable Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof g) {
            g gVar = (g) obj;
            if (Util.equal(this.dTN, gVar.dTN) && this.dTM.equals(gVar.dTM)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((this.dTN != null ? this.dTN.hashCode() : 0) * 31) + this.dTM.hashCode();
    }

    public void d(String str, List<Certificate> list) throws SSLPeerUnverifiedException {
        List<b> nV = nV(str);
        if (nV.isEmpty()) {
            return;
        }
        if (this.dTN != null) {
            list = this.dTN.clean(list, str);
        }
        int size = list.size();
        for (int i = 0; i < size; i++) {
            X509Certificate x509Certificate = (X509Certificate) list.get(i);
            int size2 = nV.size();
            cdi cdiVar = null;
            cdi cdiVar2 = null;
            for (int i2 = 0; i2 < size2; i2++) {
                b bVar = nV.get(i2);
                if (bVar.dTR.equals("sha256/")) {
                    if (cdiVar == null) {
                        cdiVar = b(x509Certificate);
                    }
                    if (bVar.dTS.equals(cdiVar)) {
                        return;
                    }
                } else if (bVar.dTR.equals("sha1/")) {
                    if (cdiVar2 == null) {
                        cdiVar2 = a(x509Certificate);
                    }
                    if (bVar.dTS.equals(cdiVar2)) {
                        return;
                    }
                } else {
                    throw new AssertionError("unsupported hashAlgorithm: " + bVar.dTR);
                }
            }
        }
        StringBuilder sb = new StringBuilder();
        sb.append("Certificate pinning failure!");
        sb.append("\n  Peer certificate chain:");
        int size3 = list.size();
        for (int i3 = 0; i3 < size3; i3++) {
            X509Certificate x509Certificate2 = (X509Certificate) list.get(i3);
            sb.append("\n    ");
            sb.append(a((Certificate) x509Certificate2));
            sb.append(": ");
            sb.append(x509Certificate2.getSubjectDN().getName());
        }
        sb.append("\n  Pinned certificates for ");
        sb.append(str);
        sb.append(":");
        int size4 = nV.size();
        for (int i4 = 0; i4 < size4; i4++) {
            b bVar2 = nV.get(i4);
            sb.append("\n    ");
            sb.append(bVar2);
        }
        throw new SSLPeerUnverifiedException(sb.toString());
    }

    public void a(String str, Certificate... certificateArr) throws SSLPeerUnverifiedException {
        d(str, Arrays.asList(certificateArr));
    }

    List<b> nV(String str) {
        List<b> emptyList = Collections.emptyList();
        for (b bVar : this.dTM) {
            if (bVar.matches(str)) {
                if (emptyList.isEmpty()) {
                    emptyList = new ArrayList<>();
                }
                emptyList.add(bVar);
            }
        }
        return emptyList;
    }

    g a(@Nullable CertificateChainCleaner certificateChainCleaner) {
        return Util.equal(this.dTN, certificateChainCleaner) ? this : new g(this.dTM, certificateChainCleaner);
    }

    public static String a(Certificate certificate) {
        if (!(certificate instanceof X509Certificate)) {
            throw new IllegalArgumentException("Certificate pinning requires X509 certificates");
        }
        return "sha256/" + b((X509Certificate) certificate).base64();
    }

    static cdi a(X509Certificate x509Certificate) {
        return cdi.of(x509Certificate.getPublicKey().getEncoded()).sha1();
    }

    static cdi b(X509Certificate x509Certificate) {
        return cdi.of(x509Certificate.getPublicKey().getEncoded()).sha256();
    }

    /* compiled from: CertificatePinner.java */
    /* loaded from: classes2.dex */
    static final class b {
        private static final String dTP = "*.";
        final String dTQ;
        final String dTR;
        final cdi dTS;
        final String pattern;

        b(String str, String str2) {
            String aSK;
            this.pattern = str;
            if (str.startsWith(dTP)) {
                aSK = v.or("http://" + str.substring(dTP.length())).aSK();
            } else {
                aSK = v.or("http://" + str).aSK();
            }
            this.dTQ = aSK;
            if (str2.startsWith("sha1/")) {
                this.dTR = "sha1/";
                this.dTS = cdi.decodeBase64(str2.substring("sha1/".length()));
            } else if (str2.startsWith("sha256/")) {
                this.dTR = "sha256/";
                this.dTS = cdi.decodeBase64(str2.substring("sha256/".length()));
            } else {
                throw new IllegalArgumentException("pins must start with 'sha256/' or 'sha1/': " + str2);
            }
            if (this.dTS != null) {
                return;
            }
            throw new IllegalArgumentException("pins must be base64: " + str2);
        }

        boolean matches(String str) {
            if (this.pattern.startsWith(dTP)) {
                int indexOf = str.indexOf(46);
                return (str.length() - indexOf) - 1 == this.dTQ.length() && str.regionMatches(false, indexOf + 1, this.dTQ, 0, this.dTQ.length());
            }
            return str.equals(this.dTQ);
        }

        public boolean equals(Object obj) {
            if (obj instanceof b) {
                b bVar = (b) obj;
                if (this.pattern.equals(bVar.pattern) && this.dTR.equals(bVar.dTR) && this.dTS.equals(bVar.dTS)) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            return ((((527 + this.pattern.hashCode()) * 31) + this.dTR.hashCode()) * 31) + this.dTS.hashCode();
        }

        public String toString() {
            return this.dTR + this.dTS.base64();
        }
    }

    /* compiled from: CertificatePinner.java */
    /* loaded from: classes2.dex */
    public static final class a {
        private final List<b> dTO = new ArrayList();

        public a d(String str, String... strArr) {
            if (str == null) {
                throw new NullPointerException("pattern == null");
            }
            for (String str2 : strArr) {
                this.dTO.add(new b(str, str2));
            }
            return this;
        }

        public g aRP() {
            return new g(new LinkedHashSet(this.dTO), null);
        }
    }
}
