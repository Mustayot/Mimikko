package okhttp3;

import com.tencent.bugly.beta.tinker.TinkerReport;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/* compiled from: CipherSuite.java */
/* loaded from: classes2.dex */
public final class i {
    final String javaName;
    static final Comparator<String> dTV = new Comparator<String>() { // from class: okhttp3.i.1
        @Override // java.util.Comparator
        public int compare(String str, String str2) {
            int min = Math.min(str.length(), str2.length());
            for (int i = 4; i < min; i++) {
                char charAt = str.charAt(i);
                char charAt2 = str2.charAt(i);
                if (charAt != charAt2) {
                    return charAt < charAt2 ? -1 : 1;
                }
            }
            int length = str.length();
            int length2 = str2.length();
            if (length != length2) {
                return length < length2 ? -1 : 1;
            }
            return 0;
        }
    };
    private static final Map<String, i> dTW = new TreeMap(dTV);
    public static final i dTX = ad("SSL_RSA_WITH_NULL_MD5", 1);
    public static final i dTY = ad("SSL_RSA_WITH_NULL_SHA", 2);
    public static final i dTZ = ad("SSL_RSA_EXPORT_WITH_RC4_40_MD5", 3);
    public static final i dUa = ad("SSL_RSA_WITH_RC4_128_MD5", 4);
    public static final i dUb = ad("SSL_RSA_WITH_RC4_128_SHA", 5);
    public static final i dUc = ad("SSL_RSA_EXPORT_WITH_DES40_CBC_SHA", 8);
    public static final i dUd = ad("SSL_RSA_WITH_DES_CBC_SHA", 9);
    public static final i dUe = ad("SSL_RSA_WITH_3DES_EDE_CBC_SHA", 10);
    public static final i dUf = ad("SSL_DHE_DSS_EXPORT_WITH_DES40_CBC_SHA", 17);
    public static final i dUg = ad("SSL_DHE_DSS_WITH_DES_CBC_SHA", 18);
    public static final i dUh = ad("SSL_DHE_DSS_WITH_3DES_EDE_CBC_SHA", 19);
    public static final i dUi = ad("SSL_DHE_RSA_EXPORT_WITH_DES40_CBC_SHA", 20);
    public static final i dUj = ad("SSL_DHE_RSA_WITH_DES_CBC_SHA", 21);
    public static final i dUk = ad("SSL_DHE_RSA_WITH_3DES_EDE_CBC_SHA", 22);
    public static final i dUl = ad("SSL_DH_anon_EXPORT_WITH_RC4_40_MD5", 23);
    public static final i dUm = ad("SSL_DH_anon_WITH_RC4_128_MD5", 24);
    public static final i dUn = ad("SSL_DH_anon_EXPORT_WITH_DES40_CBC_SHA", 25);
    public static final i dUo = ad("SSL_DH_anon_WITH_DES_CBC_SHA", 26);
    public static final i dUp = ad("SSL_DH_anon_WITH_3DES_EDE_CBC_SHA", 27);
    public static final i dUq = ad("TLS_KRB5_WITH_DES_CBC_SHA", 30);
    public static final i dUr = ad("TLS_KRB5_WITH_3DES_EDE_CBC_SHA", 31);
    public static final i dUs = ad("TLS_KRB5_WITH_RC4_128_SHA", 32);
    public static final i dUt = ad("TLS_KRB5_WITH_DES_CBC_MD5", 34);
    public static final i dUu = ad("TLS_KRB5_WITH_3DES_EDE_CBC_MD5", 35);
    public static final i dUv = ad("TLS_KRB5_WITH_RC4_128_MD5", 36);
    public static final i dUw = ad("TLS_KRB5_EXPORT_WITH_DES_CBC_40_SHA", 38);
    public static final i dUx = ad("TLS_KRB5_EXPORT_WITH_RC4_40_SHA", 40);
    public static final i dUy = ad("TLS_KRB5_EXPORT_WITH_DES_CBC_40_MD5", 41);
    public static final i dUz = ad("TLS_KRB5_EXPORT_WITH_RC4_40_MD5", 43);
    public static final i dUA = ad("TLS_RSA_WITH_AES_128_CBC_SHA", 47);
    public static final i dUB = ad("TLS_DHE_DSS_WITH_AES_128_CBC_SHA", 50);
    public static final i dUC = ad("TLS_DHE_RSA_WITH_AES_128_CBC_SHA", 51);
    public static final i dUD = ad("TLS_DH_anon_WITH_AES_128_CBC_SHA", 52);
    public static final i dUE = ad("TLS_RSA_WITH_AES_256_CBC_SHA", 53);
    public static final i dUF = ad("TLS_DHE_DSS_WITH_AES_256_CBC_SHA", 56);
    public static final i dUG = ad("TLS_DHE_RSA_WITH_AES_256_CBC_SHA", 57);
    public static final i dUH = ad("TLS_DH_anon_WITH_AES_256_CBC_SHA", 58);
    public static final i dUI = ad("TLS_RSA_WITH_NULL_SHA256", 59);
    public static final i dUJ = ad("TLS_RSA_WITH_AES_128_CBC_SHA256", 60);
    public static final i dUK = ad("TLS_RSA_WITH_AES_256_CBC_SHA256", 61);
    public static final i dUL = ad("TLS_DHE_DSS_WITH_AES_128_CBC_SHA256", 64);
    public static final i dUM = ad("TLS_RSA_WITH_CAMELLIA_128_CBC_SHA", 65);
    public static final i dUN = ad("TLS_DHE_DSS_WITH_CAMELLIA_128_CBC_SHA", 68);
    public static final i dUO = ad("TLS_DHE_RSA_WITH_CAMELLIA_128_CBC_SHA", 69);
    public static final i dUP = ad("TLS_DHE_RSA_WITH_AES_128_CBC_SHA256", 103);
    public static final i dUQ = ad("TLS_DHE_DSS_WITH_AES_256_CBC_SHA256", 106);
    public static final i dUR = ad("TLS_DHE_RSA_WITH_AES_256_CBC_SHA256", 107);
    public static final i dUS = ad("TLS_DH_anon_WITH_AES_128_CBC_SHA256", 108);
    public static final i dUT = ad("TLS_DH_anon_WITH_AES_256_CBC_SHA256", 109);
    public static final i dUU = ad("TLS_RSA_WITH_CAMELLIA_256_CBC_SHA", 132);
    public static final i dUV = ad("TLS_DHE_DSS_WITH_CAMELLIA_256_CBC_SHA", 135);
    public static final i dUW = ad("TLS_DHE_RSA_WITH_CAMELLIA_256_CBC_SHA", 136);
    public static final i dUX = ad("TLS_PSK_WITH_RC4_128_SHA", 138);
    public static final i dUY = ad("TLS_PSK_WITH_3DES_EDE_CBC_SHA", 139);
    public static final i dUZ = ad("TLS_PSK_WITH_AES_128_CBC_SHA", 140);
    public static final i dVa = ad("TLS_PSK_WITH_AES_256_CBC_SHA", 141);
    public static final i dVb = ad("TLS_RSA_WITH_SEED_CBC_SHA", 150);
    public static final i dVc = ad("TLS_RSA_WITH_AES_128_GCM_SHA256", TinkerReport.KEY_APPLIED_PACKAGE_CHECK_TINKER_ID_NOT_EQUAL);
    public static final i dVd = ad("TLS_RSA_WITH_AES_256_GCM_SHA384", TinkerReport.KEY_APPLIED_PACKAGE_CHECK_RES_META);
    public static final i dVe = ad("TLS_DHE_RSA_WITH_AES_128_GCM_SHA256", TinkerReport.KEY_APPLIED_PACKAGE_CHECK_TINKERFLAG_NOT_SUPPORT);
    public static final i dVf = ad("TLS_DHE_RSA_WITH_AES_256_GCM_SHA384", 159);
    public static final i dVg = ad("TLS_DHE_DSS_WITH_AES_128_GCM_SHA256", 162);
    public static final i dVh = ad("TLS_DHE_DSS_WITH_AES_256_GCM_SHA384", 163);
    public static final i dVi = ad("TLS_DH_anon_WITH_AES_128_GCM_SHA256", 166);
    public static final i dVj = ad("TLS_DH_anon_WITH_AES_256_GCM_SHA384", 167);
    public static final i dVk = ad("TLS_EMPTY_RENEGOTIATION_INFO_SCSV", 255);
    public static final i dVl = ad("TLS_FALLBACK_SCSV", 22016);
    public static final i dVm = ad("TLS_ECDH_ECDSA_WITH_NULL_SHA", 49153);
    public static final i dVn = ad("TLS_ECDH_ECDSA_WITH_RC4_128_SHA", 49154);
    public static final i dVo = ad("TLS_ECDH_ECDSA_WITH_3DES_EDE_CBC_SHA", 49155);
    public static final i dVp = ad("TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA", 49156);
    public static final i dVq = ad("TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA", 49157);
    public static final i dVr = ad("TLS_ECDHE_ECDSA_WITH_NULL_SHA", 49158);
    public static final i dVs = ad("TLS_ECDHE_ECDSA_WITH_RC4_128_SHA", 49159);
    public static final i dVt = ad("TLS_ECDHE_ECDSA_WITH_3DES_EDE_CBC_SHA", 49160);
    public static final i dVu = ad("TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA", 49161);
    public static final i dVv = ad("TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA", 49162);
    public static final i dVw = ad("TLS_ECDH_RSA_WITH_NULL_SHA", 49163);
    public static final i dVx = ad("TLS_ECDH_RSA_WITH_RC4_128_SHA", 49164);
    public static final i dVy = ad("TLS_ECDH_RSA_WITH_3DES_EDE_CBC_SHA", 49165);
    public static final i dVz = ad("TLS_ECDH_RSA_WITH_AES_128_CBC_SHA", 49166);
    public static final i dVA = ad("TLS_ECDH_RSA_WITH_AES_256_CBC_SHA", 49167);
    public static final i dVB = ad("TLS_ECDHE_RSA_WITH_NULL_SHA", 49168);
    public static final i dVC = ad("TLS_ECDHE_RSA_WITH_RC4_128_SHA", 49169);
    public static final i dVD = ad("TLS_ECDHE_RSA_WITH_3DES_EDE_CBC_SHA", 49170);
    public static final i dVE = ad("TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA", 49171);
    public static final i dVF = ad("TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA", 49172);
    public static final i dVG = ad("TLS_ECDH_anon_WITH_NULL_SHA", 49173);
    public static final i dVH = ad("TLS_ECDH_anon_WITH_RC4_128_SHA", 49174);
    public static final i dVI = ad("TLS_ECDH_anon_WITH_3DES_EDE_CBC_SHA", 49175);
    public static final i dVJ = ad("TLS_ECDH_anon_WITH_AES_128_CBC_SHA", 49176);
    public static final i dVK = ad("TLS_ECDH_anon_WITH_AES_256_CBC_SHA", 49177);
    public static final i dVL = ad("TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256", 49187);
    public static final i dVM = ad("TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384", 49188);
    public static final i dVN = ad("TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA256", 49189);
    public static final i dVO = ad("TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA384", 49190);
    public static final i dVP = ad("TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256", 49191);
    public static final i dVQ = ad("TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384", 49192);
    public static final i dVR = ad("TLS_ECDH_RSA_WITH_AES_128_CBC_SHA256", 49193);
    public static final i dVS = ad("TLS_ECDH_RSA_WITH_AES_256_CBC_SHA384", 49194);
    public static final i dVT = ad("TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256", 49195);
    public static final i dVU = ad("TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384", 49196);
    public static final i dVV = ad("TLS_ECDH_ECDSA_WITH_AES_128_GCM_SHA256", 49197);
    public static final i dVW = ad("TLS_ECDH_ECDSA_WITH_AES_256_GCM_SHA384", 49198);
    public static final i dVX = ad("TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256", 49199);
    public static final i dVY = ad("TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384", 49200);
    public static final i dVZ = ad("TLS_ECDH_RSA_WITH_AES_128_GCM_SHA256", 49201);
    public static final i dWa = ad("TLS_ECDH_RSA_WITH_AES_256_GCM_SHA384", 49202);
    public static final i dWb = ad("TLS_ECDHE_PSK_WITH_AES_128_CBC_SHA", 49205);
    public static final i dWc = ad("TLS_ECDHE_PSK_WITH_AES_256_CBC_SHA", 49206);
    public static final i dWd = ad("TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256", 52392);
    public static final i dWe = ad("TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256", 52393);
    public static final i dWf = ad("TLS_ECDHE_PSK_WITH_CHACHA20_POLY1305_SHA256", 52396);

    public static synchronized i nW(String str) {
        i iVar;
        synchronized (i.class) {
            iVar = dTW.get(str);
            if (iVar == null) {
                iVar = new i(str);
                dTW.put(str, iVar);
            }
        }
        return iVar;
    }

    static List<i> forJavaNames(String... strArr) {
        ArrayList arrayList = new ArrayList(strArr.length);
        for (String str : strArr) {
            arrayList.add(nW(str));
        }
        return Collections.unmodifiableList(arrayList);
    }

    private i(String str) {
        if (str == null) {
            throw new NullPointerException();
        }
        this.javaName = str;
    }

    private static i ad(String str, int i) {
        return nW(str);
    }

    public String javaName() {
        return this.javaName;
    }

    public String toString() {
        return this.javaName;
    }
}
