package com.google.gson.stream;

import com.tencent.bugly.beta.tinker.TinkerReport;
import com.tencent.sonic.sdk.SonicSession;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import kotlin.text.aa;

/* compiled from: JsonReader.java */
/* loaded from: classes.dex */
public class a implements Closeable {
    private static final int aYA = 17;
    private static final int aYB = 0;
    private static final int aYC = 1;
    private static final int aYD = 2;
    private static final int aYE = 3;
    private static final int aYF = 4;
    private static final int aYG = 5;
    private static final int aYH = 6;
    private static final int aYI = 7;
    private static final char[] aYh = ")]}'\n".toCharArray();
    private static final long aYi = -922337203685477580L;
    private static final int aYj = 0;
    private static final int aYk = 1;
    private static final int aYl = 2;
    private static final int aYm = 3;
    private static final int aYn = 4;
    private static final int aYo = 5;
    private static final int aYp = 6;
    private static final int aYq = 7;
    private static final int aYr = 8;
    private static final int aYs = 9;
    private static final int aYt = 10;
    private static final int aYu = 11;
    private static final int aYv = 12;
    private static final int aYw = 13;
    private static final int aYx = 14;
    private static final int aYy = 15;
    private static final int aYz = 16;
    private int aWk;
    private String[] aWl;
    private int[] aWm;
    private long aYN;
    private int aYO;
    private String aYP;
    private final Reader in;
    private boolean aUG = false;
    private final char[] aYJ = new char[1024];
    private int pos = 0;
    private int limit = 0;
    private int aYK = 0;
    private int aYL = 0;
    int aYM = 0;
    private int[] aYQ = new int[32];

    static {
        com.google.gson.internal.d.aVw = new com.google.gson.internal.d() { // from class: com.google.gson.stream.a.1
            @Override // com.google.gson.internal.d
            public void i(a aVar) throws IOException {
                if (aVar instanceof com.google.gson.internal.bind.c) {
                    ((com.google.gson.internal.bind.c) aVar).Ir();
                    return;
                }
                int i = aVar.aYM;
                if (i == 0) {
                    i = aVar.IB();
                }
                if (i == 13) {
                    aVar.aYM = 9;
                    return;
                }
                if (i == 12) {
                    aVar.aYM = 8;
                    return;
                }
                if (i == 14) {
                    aVar.aYM = 10;
                    return;
                }
                throw new IllegalStateException("Expected a name but was " + aVar.Io() + aVar.Is());
            }
        };
    }

    public a(Reader reader) {
        this.aWk = 0;
        int[] iArr = this.aYQ;
        int i = this.aWk;
        this.aWk = i + 1;
        iArr[i] = 6;
        this.aWl = new String[32];
        this.aWm = new int[32];
        if (reader == null) {
            throw new NullPointerException("in == null");
        }
        this.in = reader;
    }

    public final void setLenient(boolean z) {
        this.aUG = z;
    }

    public final boolean isLenient() {
        return this.aUG;
    }

    public void beginArray() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 3) {
            eJ(1);
            this.aWm[this.aWk - 1] = 0;
            this.aYM = 0;
        } else {
            throw new IllegalStateException("Expected BEGIN_ARRAY but was " + Io() + Is());
        }
    }

    public void endArray() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 4) {
            this.aWk--;
            int[] iArr = this.aWm;
            int i2 = this.aWk - 1;
            iArr[i2] = iArr[i2] + 1;
            this.aYM = 0;
            return;
        }
        throw new IllegalStateException("Expected END_ARRAY but was " + Io() + Is());
    }

    public void beginObject() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 1) {
            eJ(3);
            this.aYM = 0;
        } else {
            throw new IllegalStateException("Expected BEGIN_OBJECT but was " + Io() + Is());
        }
    }

    public void endObject() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 2) {
            this.aWk--;
            this.aWl[this.aWk] = null;
            int[] iArr = this.aWm;
            int i2 = this.aWk - 1;
            iArr[i2] = iArr[i2] + 1;
            this.aYM = 0;
            return;
        }
        throw new IllegalStateException("Expected END_OBJECT but was " + Io() + Is());
    }

    public boolean hasNext() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        return (i == 2 || i == 4) ? false : true;
    }

    public JsonToken Io() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        switch (i) {
            case 1:
                return JsonToken.BEGIN_OBJECT;
            case 2:
                return JsonToken.END_OBJECT;
            case 3:
                return JsonToken.BEGIN_ARRAY;
            case 4:
                return JsonToken.END_ARRAY;
            case 5:
            case 6:
                return JsonToken.BOOLEAN;
            case 7:
                return JsonToken.NULL;
            case 8:
            case 9:
            case 10:
            case 11:
                return JsonToken.STRING;
            case 12:
            case 13:
            case 14:
                return JsonToken.NAME;
            case 15:
            case 16:
                return JsonToken.NUMBER;
            case 17:
                return JsonToken.END_DOCUMENT;
            default:
                throw new AssertionError();
        }
    }

    int IB() throws IOException {
        int bM;
        int i = this.aYQ[this.aWk - 1];
        if (i == 1) {
            this.aYQ[this.aWk - 1] = 2;
        } else if (i == 2) {
            int bM2 = bM(true);
            if (bM2 != 44) {
                if (bM2 != 59) {
                    if (bM2 == 93) {
                        this.aYM = 4;
                        return 4;
                    }
                    throw ct("Unterminated array");
                }
                IG();
            }
        } else {
            if (i == 3 || i == 5) {
                this.aYQ[this.aWk - 1] = 4;
                if (i == 5 && (bM = bM(true)) != 44) {
                    if (bM != 59) {
                        if (bM == 125) {
                            this.aYM = 2;
                            return 2;
                        }
                        throw ct("Unterminated object");
                    }
                    IG();
                }
                int bM3 = bM(true);
                if (bM3 == 34) {
                    this.aYM = 13;
                    return 13;
                }
                if (bM3 == 39) {
                    IG();
                    this.aYM = 12;
                    return 12;
                }
                if (bM3 == 125) {
                    if (i != 5) {
                        this.aYM = 2;
                        return 2;
                    }
                    throw ct("Expected name");
                }
                IG();
                this.pos--;
                if (g((char) bM3)) {
                    this.aYM = 14;
                    return 14;
                }
                throw ct("Expected name");
            }
            if (i == 4) {
                this.aYQ[this.aWk - 1] = 5;
                int bM4 = bM(true);
                if (bM4 != 58) {
                    if (bM4 == 61) {
                        IG();
                        if ((this.pos < this.limit || eK(1)) && this.aYJ[this.pos] == '>') {
                            this.pos++;
                        }
                    } else {
                        throw ct("Expected ':'");
                    }
                }
            } else if (i == 6) {
                if (this.aUG) {
                    IJ();
                }
                this.aYQ[this.aWk - 1] = 7;
            } else if (i == 7) {
                if (bM(false) == -1) {
                    this.aYM = 17;
                    return 17;
                }
                IG();
                this.pos--;
            } else if (i == 8) {
                throw new IllegalStateException("JsonReader is closed");
            }
        }
        int bM5 = bM(true);
        if (bM5 == 34) {
            this.aYM = 9;
            return 9;
        }
        if (bM5 == 39) {
            IG();
            this.aYM = 8;
            return 8;
        }
        if (bM5 != 44 && bM5 != 59) {
            if (bM5 == 91) {
                this.aYM = 3;
                return 3;
            }
            if (bM5 != 93) {
                if (bM5 == 123) {
                    this.aYM = 1;
                    return 1;
                }
                this.pos--;
                int IC = IC();
                if (IC != 0) {
                    return IC;
                }
                int ID = ID();
                if (ID != 0) {
                    return ID;
                }
                if (!g(this.aYJ[this.pos])) {
                    throw ct("Expected value");
                }
                IG();
                this.aYM = 10;
                return 10;
            }
            if (i == 1) {
                this.aYM = 4;
                return 4;
            }
        }
        if (i == 1 || i == 2) {
            IG();
            this.pos--;
            this.aYM = 7;
            return 7;
        }
        throw ct("Unexpected value");
    }

    private int IC() throws IOException {
        String str;
        String str2;
        int i;
        char c = this.aYJ[this.pos];
        if (c == 't' || c == 'T') {
            str = SonicSession.OFFLINE_MODE_TRUE;
            str2 = "TRUE";
            i = 5;
        } else if (c == 'f' || c == 'F') {
            str = SonicSession.OFFLINE_MODE_FALSE;
            str2 = "FALSE";
            i = 6;
        } else {
            if (c != 'n' && c != 'N') {
                return 0;
            }
            str = "null";
            str2 = "NULL";
            i = 7;
        }
        int length = str.length();
        for (int i2 = 1; i2 < length; i2++) {
            if (this.pos + i2 >= this.limit && !eK(i2 + 1)) {
                return 0;
            }
            char c2 = this.aYJ[this.pos + i2];
            if (c2 != str.charAt(i2) && c2 != str2.charAt(i2)) {
                return 0;
            }
        }
        if ((this.pos + length < this.limit || eK(length + 1)) && g(this.aYJ[this.pos + length])) {
            return 0;
        }
        this.pos += length;
        this.aYM = i;
        return i;
    }

    /* JADX WARN: Code restructure failed: missing block: B:10:0x0097, code lost:
    
        if (r9 != 2) goto L67;
     */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x0099, code lost:
    
        if (r10 == false) goto L67;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x009f, code lost:
    
        if (r11 != Long.MIN_VALUE) goto L59;
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x00a1, code lost:
    
        if (r13 == false) goto L67;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x00a7, code lost:
    
        if (r11 != 0) goto L62;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x00a9, code lost:
    
        if (r13 != false) goto L67;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x00ab, code lost:
    
        if (r13 == false) goto L64;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x00ae, code lost:
    
        r11 = -r11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x00af, code lost:
    
        r18.aYN = r11;
        r18.pos += r3;
        r18.aYM = 15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x00ba, code lost:
    
        return 15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x00bb, code lost:
    
        if (r9 == 2) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x00be, code lost:
    
        if (r9 == 4) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x00c1, code lost:
    
        if (r9 != 7) goto L73;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x00c4, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x00c6, code lost:
    
        r18.aYO = r3;
        r18.aYM = 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00cc, code lost:
    
        return 16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x0095, code lost:
    
        if (g(r14) != false) goto L77;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x00cd, code lost:
    
        return 0;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private int ID() throws IOException {
        char[] cArr = this.aYJ;
        int i = this.pos;
        int i2 = 0;
        int i3 = this.limit;
        int i4 = 0;
        char c = 0;
        boolean z = true;
        long j = 0;
        boolean z2 = false;
        while (true) {
            if (i + i4 == i3) {
                if (i4 == cArr.length) {
                    return i2;
                }
                if (eK(i4 + 1)) {
                    i = this.pos;
                    i3 = this.limit;
                }
            }
            char c2 = cArr[i + i4];
            if (c2 != '+') {
                if (c2 != 'E' && c2 != 'e') {
                    switch (c2) {
                        case '-':
                            i2 = 0;
                            if (c == 0) {
                                c = 1;
                                z2 = true;
                                break;
                            } else if (c != 5) {
                                return 0;
                            }
                            break;
                        case '.':
                            i2 = 0;
                            if (c != 2) {
                                return 0;
                            }
                            c = 3;
                            break;
                        default:
                            if (c2 >= '0' && c2 <= '9') {
                                if (c == 1 || c == 0) {
                                    j = -(c2 - '0');
                                    i2 = 0;
                                    c = 2;
                                } else {
                                    if (c == 2) {
                                        if (j == 0) {
                                            return 0;
                                        }
                                        long j2 = (10 * j) - (c2 - '0');
                                        boolean z3 = j > aYi || (j == aYi && j2 < j);
                                        j = j2;
                                        z = z3 & z;
                                    } else if (c == 3) {
                                        i2 = 0;
                                        c = 4;
                                    } else if (c == 5 || c == 6) {
                                        i2 = 0;
                                        c = 7;
                                    }
                                    i2 = 0;
                                }
                                break;
                            }
                            break;
                    }
                } else {
                    i2 = 0;
                    if (c != 2 && c != 4) {
                        return 0;
                    }
                    c = 5;
                }
                i4++;
            } else {
                i2 = 0;
                if (c != 5) {
                    return 0;
                }
            }
            c = 6;
            i4++;
        }
    }

    private boolean g(char c) throws IOException {
        switch (c) {
            case '\t':
            case '\n':
            case '\f':
            case '\r':
            case ' ':
            case ',':
            case ':':
            case '[':
            case ']':
            case TinkerReport.KEY_APPLIED_DEXOPT_FORMAT /* 123 */:
            case '}':
                return false;
            case '#':
            case '/':
            case ';':
            case '=':
            case '\\':
                IG();
                return false;
            default:
                return true;
        }
    }

    public String nextName() throws IOException {
        String h;
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 14) {
            h = IE();
        } else if (i == 12) {
            h = h('\'');
        } else if (i == 13) {
            h = h(aa.dRP);
        } else {
            throw new IllegalStateException("Expected a name but was " + Io() + Is());
        }
        this.aYM = 0;
        this.aWl[this.aWk - 1] = h;
        return h;
    }

    public String nextString() throws IOException {
        String str;
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 10) {
            str = IE();
        } else if (i == 8) {
            str = h('\'');
        } else if (i == 9) {
            str = h(aa.dRP);
        } else if (i == 11) {
            str = this.aYP;
            this.aYP = null;
        } else if (i == 15) {
            str = Long.toString(this.aYN);
        } else if (i == 16) {
            str = new String(this.aYJ, this.pos, this.aYO);
            this.pos += this.aYO;
        } else {
            throw new IllegalStateException("Expected a string but was " + Io() + Is());
        }
        this.aYM = 0;
        int[] iArr = this.aWm;
        int i2 = this.aWk - 1;
        iArr[i2] = iArr[i2] + 1;
        return str;
    }

    public boolean nextBoolean() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 5) {
            this.aYM = 0;
            int[] iArr = this.aWm;
            int i2 = this.aWk - 1;
            iArr[i2] = iArr[i2] + 1;
            return true;
        }
        if (i == 6) {
            this.aYM = 0;
            int[] iArr2 = this.aWm;
            int i3 = this.aWk - 1;
            iArr2[i3] = iArr2[i3] + 1;
            return false;
        }
        throw new IllegalStateException("Expected a boolean but was " + Io() + Is());
    }

    public void nextNull() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 7) {
            this.aYM = 0;
            int[] iArr = this.aWm;
            int i2 = this.aWk - 1;
            iArr[i2] = iArr[i2] + 1;
            return;
        }
        throw new IllegalStateException("Expected null but was " + Io() + Is());
    }

    public double nextDouble() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 15) {
            this.aYM = 0;
            int[] iArr = this.aWm;
            int i2 = this.aWk - 1;
            iArr[i2] = iArr[i2] + 1;
            return this.aYN;
        }
        if (i == 16) {
            this.aYP = new String(this.aYJ, this.pos, this.aYO);
            this.pos += this.aYO;
        } else if (i == 8 || i == 9) {
            this.aYP = h(i == 8 ? '\'' : aa.dRP);
        } else if (i == 10) {
            this.aYP = IE();
        } else if (i != 11) {
            throw new IllegalStateException("Expected a double but was " + Io() + Is());
        }
        this.aYM = 11;
        double parseDouble = Double.parseDouble(this.aYP);
        if (!this.aUG && (Double.isNaN(parseDouble) || Double.isInfinite(parseDouble))) {
            throw new d("JSON forbids NaN and infinities: " + parseDouble + Is());
        }
        this.aYP = null;
        this.aYM = 0;
        int[] iArr2 = this.aWm;
        int i3 = this.aWk - 1;
        iArr2[i3] = iArr2[i3] + 1;
        return parseDouble;
    }

    public long nextLong() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 15) {
            this.aYM = 0;
            int[] iArr = this.aWm;
            int i2 = this.aWk - 1;
            iArr[i2] = iArr[i2] + 1;
            return this.aYN;
        }
        if (i == 16) {
            this.aYP = new String(this.aYJ, this.pos, this.aYO);
            this.pos += this.aYO;
        } else if (i == 8 || i == 9 || i == 10) {
            if (i == 10) {
                this.aYP = IE();
            } else {
                this.aYP = h(i == 8 ? '\'' : aa.dRP);
            }
            try {
                long parseLong = Long.parseLong(this.aYP);
                this.aYM = 0;
                int[] iArr2 = this.aWm;
                int i3 = this.aWk - 1;
                iArr2[i3] = iArr2[i3] + 1;
                return parseLong;
            } catch (NumberFormatException unused) {
            }
        } else {
            throw new IllegalStateException("Expected a long but was " + Io() + Is());
        }
        this.aYM = 11;
        double parseDouble = Double.parseDouble(this.aYP);
        long j = (long) parseDouble;
        if (j != parseDouble) {
            throw new NumberFormatException("Expected a long but was " + this.aYP + Is());
        }
        this.aYP = null;
        this.aYM = 0;
        int[] iArr3 = this.aWm;
        int i4 = this.aWk - 1;
        iArr3[i4] = iArr3[i4] + 1;
        return j;
    }

    /* JADX WARN: Code restructure failed: missing block: B:32:0x005b, code lost:
    
        if (r1 != null) goto L27;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x005d, code lost:
    
        r1 = new java.lang.StringBuilder(java.lang.Math.max((r2 - r4) * 2, 16));
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x006b, code lost:
    
        r1.append(r0, r4, r2 - r4);
        r9.pos = r2;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private String h(char c) throws IOException {
        char[] cArr = this.aYJ;
        StringBuilder sb = null;
        do {
            int i = this.pos;
            int i2 = this.limit;
            while (true) {
                int i3 = i;
                while (i < i2) {
                    int i4 = i + 1;
                    char c2 = cArr[i];
                    if (c2 == c) {
                        this.pos = i4;
                        int i5 = (i4 - i3) - 1;
                        if (sb == null) {
                            return new String(cArr, i3, i5);
                        }
                        sb.append(cArr, i3, i5);
                        return sb.toString();
                    }
                    if (c2 == '\\') {
                        this.pos = i4;
                        int i6 = (i4 - i3) - 1;
                        if (sb == null) {
                            sb = new StringBuilder(Math.max((i6 + 1) * 2, 16));
                        }
                        sb.append(cArr, i3, i6);
                        sb.append(II());
                        i = this.pos;
                        i2 = this.limit;
                    } else {
                        if (c2 == '\n') {
                            this.aYK++;
                            this.aYL = i4;
                        }
                        i = i4;
                    }
                }
                break;
            }
        } while (eK(1));
        throw ct("Unterminated string");
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x002a, code lost:
    
        r0 = r1;
     */
    /* JADX WARN: Failed to find 'out' block for switch in B:29:0x0012. Please report as an issue. */
    /* JADX WARN: Removed duplicated region for block: B:13:0x004e  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0058  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private String IE() throws IOException {
        String sb;
        int i = 0;
        StringBuilder sb2 = null;
        do {
            int i2 = 0;
            while (true) {
                if (this.pos + i2 < this.limit) {
                    switch (this.aYJ[this.pos + i2]) {
                        case '\t':
                        case '\n':
                        case '\f':
                        case '\r':
                        case ' ':
                        case ',':
                        case ':':
                        case '[':
                        case ']':
                        case TinkerReport.KEY_APPLIED_DEXOPT_FORMAT /* 123 */:
                        case '}':
                            break;
                        case '#':
                        case '/':
                        case ';':
                        case '=':
                        case '\\':
                            IG();
                            break;
                        default:
                            i2++;
                    }
                } else if (i2 < this.aYJ.length) {
                    if (eK(i2 + 1)) {
                    }
                } else {
                    if (sb2 == null) {
                        sb2 = new StringBuilder(Math.max(i2, 16));
                    }
                    sb2.append(this.aYJ, this.pos, i2);
                    this.pos += i2;
                }
            }
            if (sb2 != null) {
                sb = new String(this.aYJ, this.pos, i);
            } else {
                sb2.append(this.aYJ, this.pos, i);
                sb = sb2.toString();
            }
            this.pos += i;
            return sb;
        } while (eK(1));
        if (sb2 != null) {
        }
        this.pos += i;
        return sb;
    }

    private void i(char c) throws IOException {
        char[] cArr = this.aYJ;
        do {
            int i = this.pos;
            int i2 = this.limit;
            while (i < i2) {
                int i3 = i + 1;
                char c2 = cArr[i];
                if (c2 == c) {
                    this.pos = i3;
                    return;
                }
                if (c2 == '\\') {
                    this.pos = i3;
                    II();
                    i = this.pos;
                    i2 = this.limit;
                } else {
                    if (c2 == '\n') {
                        this.aYK++;
                        this.aYL = i3;
                    }
                    i = i3;
                }
            }
            this.pos = i;
        } while (eK(1));
        throw ct("Unterminated string");
    }

    private void IF() throws IOException {
        do {
            int i = 0;
            while (this.pos + i < this.limit) {
                switch (this.aYJ[this.pos + i]) {
                    case '\t':
                    case '\n':
                    case '\f':
                    case '\r':
                    case ' ':
                    case ',':
                    case ':':
                    case '[':
                    case ']':
                    case TinkerReport.KEY_APPLIED_DEXOPT_FORMAT /* 123 */:
                    case '}':
                        break;
                    case '#':
                    case '/':
                    case ';':
                    case '=':
                    case '\\':
                        IG();
                        break;
                    default:
                        i++;
                }
                this.pos += i;
                return;
            }
            this.pos += i;
        } while (eK(1));
    }

    public int nextInt() throws IOException {
        int i = this.aYM;
        if (i == 0) {
            i = IB();
        }
        if (i == 15) {
            int i2 = (int) this.aYN;
            if (this.aYN != i2) {
                throw new NumberFormatException("Expected an int but was " + this.aYN + Is());
            }
            this.aYM = 0;
            int[] iArr = this.aWm;
            int i3 = this.aWk - 1;
            iArr[i3] = iArr[i3] + 1;
            return i2;
        }
        if (i == 16) {
            this.aYP = new String(this.aYJ, this.pos, this.aYO);
            this.pos += this.aYO;
        } else if (i == 8 || i == 9 || i == 10) {
            if (i == 10) {
                this.aYP = IE();
            } else {
                this.aYP = h(i == 8 ? '\'' : aa.dRP);
            }
            try {
                int parseInt = Integer.parseInt(this.aYP);
                this.aYM = 0;
                int[] iArr2 = this.aWm;
                int i4 = this.aWk - 1;
                iArr2[i4] = iArr2[i4] + 1;
                return parseInt;
            } catch (NumberFormatException unused) {
            }
        } else {
            throw new IllegalStateException("Expected an int but was " + Io() + Is());
        }
        this.aYM = 11;
        double parseDouble = Double.parseDouble(this.aYP);
        int i5 = (int) parseDouble;
        if (i5 != parseDouble) {
            throw new NumberFormatException("Expected an int but was " + this.aYP + Is());
        }
        this.aYP = null;
        this.aYM = 0;
        int[] iArr3 = this.aWm;
        int i6 = this.aWk - 1;
        iArr3[i6] = iArr3[i6] + 1;
        return i5;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aYM = 0;
        this.aYQ[0] = 8;
        this.aWk = 1;
        this.in.close();
    }

    public void skipValue() throws IOException {
        int i = 0;
        do {
            int i2 = this.aYM;
            if (i2 == 0) {
                i2 = IB();
            }
            if (i2 == 3) {
                eJ(1);
                i++;
            } else if (i2 == 1) {
                eJ(3);
                i++;
            } else if (i2 == 4) {
                this.aWk--;
                i--;
            } else if (i2 == 2) {
                this.aWk--;
                i--;
            } else if (i2 == 14 || i2 == 10) {
                IF();
            } else if (i2 == 8 || i2 == 12) {
                i('\'');
            } else if (i2 == 9 || i2 == 13) {
                i(aa.dRP);
            } else if (i2 == 16) {
                this.pos += this.aYO;
            }
            this.aYM = 0;
        } while (i != 0);
        int[] iArr = this.aWm;
        int i3 = this.aWk - 1;
        iArr[i3] = iArr[i3] + 1;
        this.aWl[this.aWk - 1] = "null";
    }

    private void eJ(int i) {
        if (this.aWk == this.aYQ.length) {
            int[] iArr = new int[this.aWk * 2];
            int[] iArr2 = new int[this.aWk * 2];
            String[] strArr = new String[this.aWk * 2];
            System.arraycopy(this.aYQ, 0, iArr, 0, this.aWk);
            System.arraycopy(this.aWm, 0, iArr2, 0, this.aWk);
            System.arraycopy(this.aWl, 0, strArr, 0, this.aWk);
            this.aYQ = iArr;
            this.aWm = iArr2;
            this.aWl = strArr;
        }
        int[] iArr3 = this.aYQ;
        int i2 = this.aWk;
        this.aWk = i2 + 1;
        iArr3[i2] = i;
    }

    private boolean eK(int i) throws IOException {
        char[] cArr = this.aYJ;
        this.aYL -= this.pos;
        if (this.limit != this.pos) {
            this.limit -= this.pos;
            System.arraycopy(cArr, this.pos, cArr, 0, this.limit);
        } else {
            this.limit = 0;
        }
        this.pos = 0;
        do {
            int read = this.in.read(cArr, this.limit, cArr.length - this.limit);
            if (read == -1) {
                return false;
            }
            this.limit += read;
            if (this.aYK == 0 && this.aYL == 0 && this.limit > 0 && cArr[0] == 65279) {
                this.pos++;
                this.aYL++;
                i++;
            }
        } while (this.limit < i);
        return true;
    }

    private int bM(boolean z) throws IOException {
        char[] cArr = this.aYJ;
        int i = this.pos;
        int i2 = this.limit;
        while (true) {
            if (i == i2) {
                this.pos = i;
                if (!eK(1)) {
                    if (!z) {
                        return -1;
                    }
                    throw new EOFException("End of input" + Is());
                }
                i = this.pos;
                i2 = this.limit;
            }
            int i3 = i + 1;
            char c = cArr[i];
            if (c == '\n') {
                this.aYK++;
                this.aYL = i3;
            } else if (c != ' ' && c != '\r' && c != '\t') {
                if (c == '/') {
                    this.pos = i3;
                    if (i3 == i2) {
                        this.pos--;
                        boolean eK = eK(2);
                        this.pos++;
                        if (!eK) {
                            return c;
                        }
                    }
                    IG();
                    char c2 = cArr[this.pos];
                    if (c2 == '*') {
                        this.pos++;
                        if (!cs("*/")) {
                            throw ct("Unterminated comment");
                        }
                        i = this.pos + 2;
                        i2 = this.limit;
                    } else {
                        if (c2 != '/') {
                            return c;
                        }
                        this.pos++;
                        IH();
                        i = this.pos;
                        i2 = this.limit;
                    }
                } else if (c == '#') {
                    this.pos = i3;
                    IG();
                    IH();
                    i = this.pos;
                    i2 = this.limit;
                } else {
                    this.pos = i3;
                    return c;
                }
            }
            i = i3;
        }
    }

    private void IG() throws IOException {
        if (!this.aUG) {
            throw ct("Use JsonReader.setLenient(true) to accept malformed JSON");
        }
    }

    private void IH() throws IOException {
        char c;
        do {
            if (this.pos >= this.limit && !eK(1)) {
                return;
            }
            char[] cArr = this.aYJ;
            int i = this.pos;
            this.pos = i + 1;
            c = cArr[i];
            if (c == '\n') {
                this.aYK++;
                this.aYL = this.pos;
                return;
            }
        } while (c != '\r');
    }

    private boolean cs(String str) throws IOException {
        int length = str.length();
        while (true) {
            if (this.pos + length > this.limit && !eK(length)) {
                return false;
            }
            if (this.aYJ[this.pos] != '\n') {
                for (int i = 0; i < length; i++) {
                    if (this.aYJ[this.pos + i] != str.charAt(i)) {
                        break;
                    }
                }
                return true;
            }
            this.aYK++;
            this.aYL = this.pos + 1;
            this.pos++;
        }
    }

    public String toString() {
        return getClass().getSimpleName() + Is();
    }

    String Is() {
        return " at line " + (this.aYK + 1) + " column " + ((this.pos - this.aYL) + 1) + " path " + getPath();
    }

    public String getPath() {
        StringBuilder sb = new StringBuilder();
        sb.append(aa.dRQ);
        int i = this.aWk;
        for (int i2 = 0; i2 < i; i2++) {
            switch (this.aYQ[i2]) {
                case 1:
                case 2:
                    sb.append('[');
                    sb.append(this.aWm[i2]);
                    sb.append(']');
                    break;
                case 3:
                case 4:
                case 5:
                    sb.append('.');
                    if (this.aWl[i2] != null) {
                        sb.append(this.aWl[i2]);
                        break;
                    } else {
                        break;
                    }
            }
        }
        return sb.toString();
    }

    private char II() throws IOException {
        int i;
        if (this.pos == this.limit && !eK(1)) {
            throw ct("Unterminated escape sequence");
        }
        char[] cArr = this.aYJ;
        int i2 = this.pos;
        this.pos = i2 + 1;
        char c = cArr[i2];
        if (c == '\n') {
            this.aYK++;
            this.aYL = this.pos;
        } else if (c != '\"' && c != '\'' && c != '/' && c != '\\') {
            if (c == 'b') {
                return '\b';
            }
            if (c == 'f') {
                return '\f';
            }
            if (c == 'n') {
                return '\n';
            }
            if (c == 'r') {
                return '\r';
            }
            switch (c) {
                case 't':
                    return '\t';
                case 'u':
                    if (this.pos + 4 > this.limit && !eK(4)) {
                        throw ct("Unterminated escape sequence");
                    }
                    char c2 = 0;
                    int i3 = this.pos;
                    int i4 = i3 + 4;
                    while (i3 < i4) {
                        char c3 = this.aYJ[i3];
                        char c4 = (char) (c2 << 4);
                        if (c3 >= '0' && c3 <= '9') {
                            i = c3 - '0';
                        } else if (c3 >= 'a' && c3 <= 'f') {
                            i = (c3 - 'a') + 10;
                        } else {
                            if (c3 < 'A' || c3 > 'F') {
                                throw new NumberFormatException("\\u" + new String(this.aYJ, this.pos, 4));
                            }
                            i = (c3 - 'A') + 10;
                        }
                        c2 = (char) (c4 + i);
                        i3++;
                    }
                    this.pos += 4;
                    return c2;
                default:
                    throw ct("Invalid escape sequence");
            }
        }
        return c;
    }

    private IOException ct(String str) throws IOException {
        throw new d(str + Is());
    }

    private void IJ() throws IOException {
        bM(true);
        this.pos--;
        if (this.pos + aYh.length <= this.limit || eK(aYh.length)) {
            for (int i = 0; i < aYh.length; i++) {
                if (this.aYJ[this.pos + i] != aYh[i]) {
                    return;
                }
            }
            this.pos += aYh.length;
        }
    }
}
