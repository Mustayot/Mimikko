package com.google.gson.stream;

import com.alipay.sdk.util.i;
import com.tencent.sonic.sdk.SonicSession;
import java.io.Closeable;
import java.io.Flushable;
import java.io.IOException;
import java.io.Writer;

/* compiled from: JsonWriter.java */
/* loaded from: classes.dex */
public class c implements Closeable, Flushable {
    private static final String[] aZa = new String[128];
    private static final String[] aZb;
    private boolean aUC;
    private boolean aUD;
    private boolean aUG;
    private String aZc;
    private String aZd;
    private final Writer out;
    private String separator;
    private int[] aYQ = new int[32];
    private int aWk = 0;

    static {
        for (int i = 0; i <= 31; i++) {
            aZa[i] = String.format("\\u%04x", Integer.valueOf(i));
        }
        aZa[34] = "\\\"";
        aZa[92] = "\\\\";
        aZa[9] = "\\t";
        aZa[8] = "\\b";
        aZa[10] = "\\n";
        aZa[13] = "\\r";
        aZa[12] = "\\f";
        aZb = (String[]) aZa.clone();
        aZb[60] = "\\u003c";
        aZb[62] = "\\u003e";
        aZb[38] = "\\u0026";
        aZb[61] = "\\u003d";
        aZb[39] = "\\u0027";
    }

    public c(Writer writer) {
        eJ(6);
        this.separator = ":";
        this.aUC = true;
        if (writer == null) {
            throw new NullPointerException("out == null");
        }
        this.out = writer;
    }

    public final void setIndent(String str) {
        if (str.length() == 0) {
            this.aZc = null;
            this.separator = ":";
        } else {
            this.aZc = str;
            this.separator = ": ";
        }
    }

    public final void setLenient(boolean z) {
        this.aUG = z;
    }

    public boolean isLenient() {
        return this.aUG;
    }

    public final void bN(boolean z) {
        this.aUD = z;
    }

    public final boolean IK() {
        return this.aUD;
    }

    public final void bO(boolean z) {
        this.aUC = z;
    }

    public final boolean IL() {
        return this.aUC;
    }

    public c Iv() throws IOException {
        IN();
        return f(1, "[");
    }

    public c Iw() throws IOException {
        return a(1, 2, "]");
    }

    public c Ix() throws IOException {
        IN();
        return f(3, "{");
    }

    public c Iy() throws IOException {
        return a(3, 5, i.d);
    }

    private c f(int i, String str) throws IOException {
        IQ();
        eJ(i);
        this.out.write(str);
        return this;
    }

    private c a(int i, int i2, String str) throws IOException {
        int IM = IM();
        if (IM != i2 && IM != i) {
            throw new IllegalStateException("Nesting problem.");
        }
        if (this.aZd != null) {
            throw new IllegalStateException("Dangling name: " + this.aZd);
        }
        this.aWk--;
        if (IM == i2) {
            IO();
        }
        this.out.write(str);
        return this;
    }

    private void eJ(int i) {
        if (this.aWk == this.aYQ.length) {
            int[] iArr = new int[this.aWk * 2];
            System.arraycopy(this.aYQ, 0, iArr, 0, this.aWk);
            this.aYQ = iArr;
        }
        int[] iArr2 = this.aYQ;
        int i2 = this.aWk;
        this.aWk = i2 + 1;
        iArr2[i2] = i;
    }

    private int IM() {
        if (this.aWk == 0) {
            throw new IllegalStateException("JsonWriter is closed.");
        }
        return this.aYQ[this.aWk - 1];
    }

    private void eL(int i) {
        this.aYQ[this.aWk - 1] = i;
    }

    public c cq(String str) throws IOException {
        if (str == null) {
            throw new NullPointerException("name == null");
        }
        if (this.aZd != null) {
            throw new IllegalStateException();
        }
        if (this.aWk == 0) {
            throw new IllegalStateException("JsonWriter is closed.");
        }
        this.aZd = str;
        return this;
    }

    private void IN() throws IOException {
        if (this.aZd != null) {
            IP();
            cv(this.aZd);
            this.aZd = null;
        }
    }

    public c cr(String str) throws IOException {
        if (str == null) {
            return Iz();
        }
        IN();
        IQ();
        cv(str);
        return this;
    }

    public c cu(String str) throws IOException {
        if (str == null) {
            return Iz();
        }
        IN();
        IQ();
        this.out.append((CharSequence) str);
        return this;
    }

    public c Iz() throws IOException {
        if (this.aZd != null) {
            if (this.aUC) {
                IN();
            } else {
                this.aZd = null;
                return this;
            }
        }
        IQ();
        this.out.write("null");
        return this;
    }

    public c bL(boolean z) throws IOException {
        IN();
        IQ();
        this.out.write(z ? SonicSession.OFFLINE_MODE_TRUE : SonicSession.OFFLINE_MODE_FALSE);
        return this;
    }

    public c b(Boolean bool) throws IOException {
        if (bool == null) {
            return Iz();
        }
        IN();
        IQ();
        this.out.write(bool.booleanValue() ? SonicSession.OFFLINE_MODE_TRUE : SonicSession.OFFLINE_MODE_FALSE);
        return this;
    }

    public c s(double d) throws IOException {
        if (Double.isNaN(d) || Double.isInfinite(d)) {
            throw new IllegalArgumentException("Numeric values must be finite, but was " + d);
        }
        IN();
        IQ();
        this.out.append((CharSequence) Double.toString(d));
        return this;
    }

    public c aR(long j) throws IOException {
        IN();
        IQ();
        this.out.write(Long.toString(j));
        return this;
    }

    public c b(Number number) throws IOException {
        if (number == null) {
            return Iz();
        }
        IN();
        String obj = number.toString();
        if (!this.aUG && (obj.equals("-Infinity") || obj.equals("Infinity") || obj.equals("NaN"))) {
            throw new IllegalArgumentException("Numeric values must be finite, but was " + number);
        }
        IQ();
        this.out.append((CharSequence) obj);
        return this;
    }

    public void flush() throws IOException {
        if (this.aWk == 0) {
            throw new IllegalStateException("JsonWriter is closed.");
        }
        this.out.flush();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.out.close();
        int i = this.aWk;
        if (i > 1 || (i == 1 && this.aYQ[i - 1] != 7)) {
            throw new IOException("Incomplete document");
        }
        this.aWk = 0;
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x0034  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void cv(String str) throws IOException {
        int i;
        String str2;
        String[] strArr = this.aUD ? aZb : aZa;
        this.out.write("\"");
        int length = str.length();
        int i2 = 0;
        while (i < length) {
            char charAt = str.charAt(i);
            if (charAt < 128) {
                str2 = strArr[charAt];
                i = str2 == null ? i + 1 : 0;
                if (i2 < i) {
                    this.out.write(str, i2, i - i2);
                }
                this.out.write(str2);
                i2 = i + 1;
            } else {
                if (charAt == 8232) {
                    str2 = "\\u2028";
                } else if (charAt == 8233) {
                    str2 = "\\u2029";
                }
                if (i2 < i) {
                }
                this.out.write(str2);
                i2 = i + 1;
            }
        }
        if (i2 < length) {
            this.out.write(str, i2, length - i2);
        }
        this.out.write("\"");
    }

    private void IO() throws IOException {
        if (this.aZc == null) {
            return;
        }
        this.out.write("\n");
        int i = this.aWk;
        for (int i2 = 1; i2 < i; i2++) {
            this.out.write(this.aZc);
        }
    }

    private void IP() throws IOException {
        int IM = IM();
        if (IM == 5) {
            this.out.write(44);
        } else if (IM != 3) {
            throw new IllegalStateException("Nesting problem.");
        }
        IO();
        eL(4);
    }

    private void IQ() throws IOException {
        switch (IM()) {
            case 1:
                eL(2);
                IO();
                return;
            case 2:
                this.out.append(',');
                IO();
                return;
            case 3:
            case 5:
            default:
                throw new IllegalStateException("Nesting problem.");
            case 4:
                this.out.append((CharSequence) this.separator);
                eL(5);
                return;
            case 6:
                break;
            case 7:
                if (!this.aUG) {
                    throw new IllegalStateException("JSON must have only one top-level value.");
                }
                break;
        }
        eL(7);
    }
}
