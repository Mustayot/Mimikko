package okhttp3;

import com.tencent.sonic.sdk.SonicSessionConnection;
import java.util.concurrent.TimeUnit;
import javax.annotation.Nullable;
import okhttp3.internal.http.HttpHeaders;

/* compiled from: CacheControl.java */
/* loaded from: classes.dex */
public final class d {
    public static final d dTx = new a().aRH().aRM();
    public static final d dTy = new a().aRJ().b(Integer.MAX_VALUE, TimeUnit.SECONDS).aRM();
    private final boolean dFd;
    private final boolean dTA;
    private final int dTB;
    private final int dTC;
    private final boolean dTD;
    private final boolean dTE;
    private final boolean dTF;
    private final int dTG;
    private final int dTH;
    private final boolean dTI;
    private final boolean dTJ;

    @Nullable
    String dTK;
    private final boolean dTz;

    private d(boolean z, boolean z2, int i, int i2, boolean z3, boolean z4, boolean z5, int i3, int i4, boolean z6, boolean z7, boolean z8, @Nullable String str) {
        this.dTz = z;
        this.dTA = z2;
        this.dTB = i;
        this.dTC = i2;
        this.dTD = z3;
        this.dTE = z4;
        this.dTF = z5;
        this.dTG = i3;
        this.dTH = i4;
        this.dTI = z6;
        this.dTJ = z7;
        this.dFd = z8;
        this.dTK = str;
    }

    d(a aVar) {
        this.dTz = aVar.dTz;
        this.dTA = aVar.dTA;
        this.dTB = aVar.dTB;
        this.dTC = -1;
        this.dTD = false;
        this.dTE = false;
        this.dTF = false;
        this.dTG = aVar.dTG;
        this.dTH = aVar.dTH;
        this.dTI = aVar.dTI;
        this.dTJ = aVar.dTJ;
        this.dFd = aVar.dFd;
    }

    public boolean aRw() {
        return this.dTz;
    }

    public boolean aRx() {
        return this.dTA;
    }

    public int aRy() {
        return this.dTB;
    }

    public int aRz() {
        return this.dTC;
    }

    public boolean isPrivate() {
        return this.dTD;
    }

    public boolean aRA() {
        return this.dTE;
    }

    public boolean aRB() {
        return this.dTF;
    }

    public int aRC() {
        return this.dTG;
    }

    public int aRD() {
        return this.dTH;
    }

    public boolean aRE() {
        return this.dTI;
    }

    public boolean aRF() {
        return this.dTJ;
    }

    public boolean immutable() {
        return this.dFd;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0043  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static d a(u uVar) {
        int i;
        int i2;
        int i3;
        String str;
        int size = uVar.size();
        boolean z = true;
        String str2 = null;
        boolean z2 = false;
        boolean z3 = false;
        int i4 = -1;
        int i5 = -1;
        boolean z4 = false;
        boolean z5 = false;
        boolean z6 = false;
        int i6 = -1;
        int i7 = -1;
        boolean z7 = false;
        boolean z8 = false;
        boolean z9 = false;
        while (i < size) {
            String sh = uVar.sh(i);
            String sj = uVar.sj(i);
            if (!sh.equalsIgnoreCase("Cache-Control")) {
                i = sh.equalsIgnoreCase(SonicSessionConnection.HTTP_HEAD_FIELD_PRAGMA) ? 0 : i + 1;
            } else if (str2 == null) {
                str2 = sj;
                for (i2 = 0; i2 < sj.length(); i2 = i3) {
                    int skipUntil = HttpHeaders.skipUntil(sj, i2, "=,;");
                    String trim = sj.substring(i2, skipUntil).trim();
                    if (skipUntil == sj.length() || sj.charAt(skipUntil) == ',' || sj.charAt(skipUntil) == ';') {
                        i3 = skipUntil + 1;
                        str = null;
                    } else {
                        int skipWhitespace = HttpHeaders.skipWhitespace(sj, skipUntil + 1);
                        if (skipWhitespace < sj.length() && sj.charAt(skipWhitespace) == '\"') {
                            int i8 = skipWhitespace + 1;
                            int skipUntil2 = HttpHeaders.skipUntil(sj, i8, "\"");
                            str = sj.substring(i8, skipUntil2);
                            i3 = skipUntil2 + 1;
                        } else {
                            i3 = HttpHeaders.skipUntil(sj, skipWhitespace, ",;");
                            str = sj.substring(skipWhitespace, i3).trim();
                        }
                    }
                    if ("no-cache".equalsIgnoreCase(trim)) {
                        z2 = true;
                    } else if ("no-store".equalsIgnoreCase(trim)) {
                        z3 = true;
                    } else if ("max-age".equalsIgnoreCase(trim)) {
                        i4 = HttpHeaders.parseSeconds(str, -1);
                    } else if ("s-maxage".equalsIgnoreCase(trim)) {
                        i5 = HttpHeaders.parseSeconds(str, -1);
                    } else if ("private".equalsIgnoreCase(trim)) {
                        z4 = true;
                    } else if ("public".equalsIgnoreCase(trim)) {
                        z5 = true;
                    } else if ("must-revalidate".equalsIgnoreCase(trim)) {
                        z6 = true;
                    } else if ("max-stale".equalsIgnoreCase(trim)) {
                        i6 = HttpHeaders.parseSeconds(str, Integer.MAX_VALUE);
                    } else if ("min-fresh".equalsIgnoreCase(trim)) {
                        i7 = HttpHeaders.parseSeconds(str, -1);
                    } else if ("only-if-cached".equalsIgnoreCase(trim)) {
                        z7 = true;
                    } else if ("no-transform".equalsIgnoreCase(trim)) {
                        z8 = true;
                    } else if ("immutable".equalsIgnoreCase(trim)) {
                        z9 = true;
                    }
                }
            }
            z = false;
            while (i2 < sj.length()) {
            }
        }
        return new d(z2, z3, i4, i5, z4, z5, z6, i6, i7, z7, z8, z9, !z ? null : str2);
    }

    public String toString() {
        String str = this.dTK;
        if (str != null) {
            return str;
        }
        String aRG = aRG();
        this.dTK = aRG;
        return aRG;
    }

    private String aRG() {
        StringBuilder sb = new StringBuilder();
        if (this.dTz) {
            sb.append("no-cache, ");
        }
        if (this.dTA) {
            sb.append("no-store, ");
        }
        if (this.dTB != -1) {
            sb.append("max-age=");
            sb.append(this.dTB);
            sb.append(", ");
        }
        if (this.dTC != -1) {
            sb.append("s-maxage=");
            sb.append(this.dTC);
            sb.append(", ");
        }
        if (this.dTD) {
            sb.append("private, ");
        }
        if (this.dTE) {
            sb.append("public, ");
        }
        if (this.dTF) {
            sb.append("must-revalidate, ");
        }
        if (this.dTG != -1) {
            sb.append("max-stale=");
            sb.append(this.dTG);
            sb.append(", ");
        }
        if (this.dTH != -1) {
            sb.append("min-fresh=");
            sb.append(this.dTH);
            sb.append(", ");
        }
        if (this.dTI) {
            sb.append("only-if-cached, ");
        }
        if (this.dTJ) {
            sb.append("no-transform, ");
        }
        if (this.dFd) {
            sb.append("immutable, ");
        }
        if (sb.length() == 0) {
            return "";
        }
        sb.delete(sb.length() - 2, sb.length());
        return sb.toString();
    }

    /* compiled from: CacheControl.java */
    /* loaded from: classes2.dex */
    public static final class a {
        boolean dFd;
        boolean dTA;
        int dTB = -1;
        int dTG = -1;
        int dTH = -1;
        boolean dTI;
        boolean dTJ;
        boolean dTz;

        public a aRH() {
            this.dTz = true;
            return this;
        }

        public a aRI() {
            this.dTA = true;
            return this;
        }

        public a a(int i, TimeUnit timeUnit) {
            if (i < 0) {
                throw new IllegalArgumentException("maxAge < 0: " + i);
            }
            long seconds = timeUnit.toSeconds(i);
            this.dTB = seconds > 2147483647L ? Integer.MAX_VALUE : (int) seconds;
            return this;
        }

        public a b(int i, TimeUnit timeUnit) {
            if (i < 0) {
                throw new IllegalArgumentException("maxStale < 0: " + i);
            }
            long seconds = timeUnit.toSeconds(i);
            this.dTG = seconds > 2147483647L ? Integer.MAX_VALUE : (int) seconds;
            return this;
        }

        public a c(int i, TimeUnit timeUnit) {
            if (i < 0) {
                throw new IllegalArgumentException("minFresh < 0: " + i);
            }
            long seconds = timeUnit.toSeconds(i);
            this.dTH = seconds > 2147483647L ? Integer.MAX_VALUE : (int) seconds;
            return this;
        }

        public a aRJ() {
            this.dTI = true;
            return this;
        }

        public a aRK() {
            this.dTJ = true;
            return this;
        }

        public a aRL() {
            this.dFd = true;
            return this;
        }

        public d aRM() {
            return new d(this);
        }
    }
}
