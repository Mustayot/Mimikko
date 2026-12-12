/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aep
 * 原始类名 : XtraBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aep.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.JoinPoint;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Date;
import java.util.Iterator;
import java.util.Vector;

/* compiled from: XtraBox.java */
/* loaded from: classes3.dex */
public class XtraBox extends AbstractBox {
    public static final String TYPE = "Xtra";
    private static final /* synthetic */ cfr.b aKA = null;
    private static final /* synthetic */ cfr.b aKB = null;
    private static final /* synthetic */ cfr.b aKH = null;
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;
    private static final /* synthetic */ cfr.b aKs = null;
    private static final /* synthetic */ cfr.b aKt = null;
    private static final /* synthetic */ cfr.b aKu = null;
    private static final /* synthetic */ cfr.b aLf = null;
    public static final int bjp = 8;
    public static final int bjq = 19;
    public static final int bjr = 21;
    public static final int bjs = 72;
    private static final long bjv = 11644473600000L;
    private static final long bjw = 10000;
    ByteBuffer aET;
    private boolean bjt;
    Vector<a> bju;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("XtraBox.java", aep.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "toString", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "", "", "", "java.lang.String"), 88);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "getAllTagNames", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "", "", "", "[Ljava.lang.String;"), TinkerReport.KEY_APPLIED_PACKAGE_CHECK_DEX_META);
        aLf = chfVar.a(cfr.eaL, chfVar.b("1", "setTagValue", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String:long", "name:value", "", "void"), 289);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "getFirstStringValue", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String", "name", "", "java.lang.String"), 166);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "getFirstDateValue", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String", "name", "", "java.util.Date"), TinkerReport.KEY_APPLIED_LIB_EXTRACT);
        aKs = chfVar.a(cfr.eaL, chfVar.b("1", "getFirstLongValue", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String", "name", "", "java.lang.Long"), 200);
        aKt = chfVar.a(cfr.eaL, chfVar.b("1", "getValues", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String", "name", "", "[Ljava.lang.Object;"), 216);
        aKu = chfVar.a(cfr.eaL, chfVar.b("1", "removeTag", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String", "name", "", "void"), 236);
        aKA = chfVar.a(cfr.eaL, chfVar.b("1", "setTagValues", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String:[Ljava.lang.String;", "name:values", "", "void"), 249);
        aKB = chfVar.a(cfr.eaL, chfVar.b("1", "setTagValue", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String:java.lang.String", "name:value", "", "void"), 265);
        aKH = chfVar.a(cfr.eaL, chfVar.b("1", "setTagValue", "com.googlecode.mp4parser.boxes.microsoft.XtraBox", "java.lang.String:java.util.Date", "name:date", "", "void"), 276);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long br(long j) {
        return (j + bjv) * 10000;
    }

    public aep() {
        super(TYPE);
        this.bjt = false;
        this.bju = new Vector<>();
    }

    public aep(String str) {
        super(str);
        this.bjt = false;
        this.bju = new Vector<>();
    }

    @Override // def.aal
    protected long BS() {
        if (this.bjt) {
            return ME();
        }
        return this.aET.limit();
    }

    private int ME() {
        int i = 0;
        for (int i2 = 0; i2 < this.bju.size(); i2++) {
            i += this.bju.elementAt(i2).getContentSize();
        }
        return i;
    }

    public String toString() {
        aau.JG().a(chf.a(aKo, this, this));
        if (!JB()) {
            Jz();
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("XtraBox[");
        Iterator<a> it = this.bju.iterator();
        while (it.hasNext()) {
            a next = it.next();
            Iterator it2 = next.bjz.iterator();
            while (it2.hasNext()) {
                b bVar = (b) it2.next();
                stringBuffer.append(next.bjy);
                stringBuffer.append("=");
                stringBuffer.append(bVar.toString());
                stringBuffer.append(";");
            }
        }
        stringBuffer.append("]");
        return stringBuffer.toString();
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        int ME;
        int remaining = byteBuffer.remaining();
        this.aET = byteBuffer.slice();
        this.bjt = false;
        try {
            try {
                this.bju.clear();
                while (byteBuffer.remaining() > 0) {
                    a aVar = new R((a) null);
                    aVar.H(byteBuffer);
                    this.bju.addElement(aVar);
                }
                ME = ME();
            } catch (Exception e) {
                this.bjt = false;
                System.err.println("Malformed Xtra Tag detected: " + e.toString());
                e.printStackTrace();
                byteBuffer.position(byteBuffer.position() + byteBuffer.remaining());
            }
            if (remaining != ME) {
                throw new RuntimeException("Improperly handled Xtra tag: Calculated sizes don't match ( " + remaining + atp.bKk + ME + ")");
            }
            this.bjt = true;
        } finally {
            byteBuffer.order(ByteOrder.BIG_ENDIAN);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        if (this.bjt) {
            for (int i = 0; i < this.bju.size(); i++) {
                this.bju.elementAt(i).B(byteBuffer);
            }
            return;
        }
        this.aET.rewind();
        byteBuffer.put(this.aET);
    }

    public String[] MF() {
        aau.JG().a(chf.a(aKp, this, this));
        String[] strArr = new String[this.bju.size()];
        for (int i = 0; i < this.bju.size(); i++) {
            strArr[i] = this.bju.elementAt(i).bjy;
        }
        return strArr;
    }

    public String cS(String str) {
        aau.JG().a(chf.a(aKq, this, this, str));
        for (Object obj : cV(str)) {
            if (obj instanceof String) {
                return (String) obj;
            }
        }
        return null;
    }

    public Date cT(String str) {
        aau.JG().a(chf.a(aKr, this, this, str));
        for (Object obj : cV(str)) {
            if (obj instanceof Date) {
                return (Date) obj;
            }
        }
        return null;
    }

    public Long cU(String str) {
        aau.JG().a(chf.a(aKs, this, this, str));
        for (Object obj : cV(str)) {
            if (obj instanceof Long) {
                return (Long) obj;
            }
        }
        return null;
    }

    public Object[] cV(String str) {
        aau.JG().a(chf.a(aKt, this, this, str));
        a cX = cX(str);
        if (cX == null) {
            return new Object[0];
        }
        Object[] objArr = new Object[cX.bjz.size()];
        for (int i = 0; i < cX.bjz.size(); i++) {
            objArr[i] = ((b) cX.bjz.elementAt(i)).MG();
        }
        return objArr;
    }

    public void cW(String str) {
        aau.JG().a(chf.a(aKu, this, this, str));
        a cX = cX(str);
        if (cX != null) {
            this.bju.remove(cX);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void c(String str, String[] strArr) {
        aau.JG().a(chf.a(aKA, this, this, str, strArr));
        cW(str);
        Object[] objArr = 0;
        a aVar = new R(str, null);
        for (String str2 : strArr) {
            aVar.bjz.addElement(new ArchTaskExecutor(str2, (b) (objArr == true ? 1 : 0)));
        }
        this.bju.addElement(aVar);
    }

    public void E(String str, String str2) {
        aau.JG().a(chf.a(aKB, this, this, str, str2));
        c(str, new String[]{str2});
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void a(String str, Date date) {
        aau.JG().a(chf.a(aKH, this, this, str, date));
        cW(str);
        a aVar = new R(str, null);
        aVar.bjz.addElement(new ArchTaskExecutor(date, (b) (0 == true ? 1 : 0)));
        this.bju.addElement(aVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void d(String str, long j) {
        aau.JG().a(chf.a(aLf, this, this, str, cgs.dU(j)));
        cW(str);
        a aVar = new R(str, null);
        aVar.bjz.addElement(new ArchTaskExecutor(j, (b) (0 == true ? 1 : 0)));
        this.bju.addElement(aVar);
    }

    private a cX(String str) {
        Iterator<a> it = this.bju.iterator();
        while (it.hasNext()) {
            a next = it.next();
            if (next.bjy.equals(str)) {
                return next;
            }
        }
        return null;
    }

    /* compiled from: XtraBox.java */
    private static class R {
        private int bjx;
        private String bjy;
        private Vector<b> bjz;

        private a() {
            this.bjz = new Vector<>();
        }

        /* synthetic */ a(a aVar) {
            this();
        }

        /* synthetic */ a(String str, a aVar) {
            this(str);
        }

        private a(String str) {
            this();
            this.bjy = str;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void H(ByteBuffer byteBuffer) {
            this.bjx = byteBuffer.getInt();
            this.bjy = aep.g(byteBuffer, byteBuffer.getInt());
            int i = byteBuffer.getInt();
            for (int i2 = 0; i2 < i; i2++) {
                b bVar = new ArchTaskExecutor((b) null);
                bVar.H(byteBuffer);
                this.bjz.addElement(bVar);
            }
            if (this.bjx == getContentSize()) {
                return;
            }
            throw new RuntimeException("Improperly handled Xtra tag: Sizes don't match ( " + this.bjx + atp.bKk + getContentSize() + ") on " + this.bjy);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void B(ByteBuffer byteBuffer) {
            byteBuffer.putInt(getContentSize());
            byteBuffer.putInt(this.bjy.length());
            aep.e(byteBuffer, this.bjy);
            byteBuffer.putInt(this.bjz.size());
            for (int i = 0; i < this.bjz.size(); i++) {
                this.bjz.elementAt(i).B(byteBuffer);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getContentSize() {
            int length = this.bjy.length() + 12;
            for (int i = 0; i < this.bjz.size(); i++) {
                length += this.bjz.elementAt(i).getContentSize();
            }
            return length;
        }

        public String toString() {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(this.bjy);
            stringBuffer.append(" [");
            stringBuffer.append(this.bjx);
            stringBuffer.append(atp.bKk);
            stringBuffer.append(this.bjz.size());
            stringBuffer.append("]:\n");
            for (int i = 0; i < this.bjz.size(); i++) {
                stringBuffer.append("  ");
                stringBuffer.append(this.bjz.elementAt(i).toString());
                stringBuffer.append("\n");
            }
            return stringBuffer.toString();
        }
    }

    /* compiled from: XtraBox.java */
    private static class ArchTaskExecutor {
        public String bjA;
        public long bjB;
        public byte[] bjC;
        public Date bjD;
        public int type;

        private b() {
        }

        /* synthetic */ b(b bVar) {
            this();
        }

        private b(String str) {
            this.type = 8;
            this.bjA = str;
        }

        /* synthetic */ b(String str, b bVar) {
            this(str);
        }

        private b(long j) {
            this.type = 19;
            this.bjB = j;
        }

        /* synthetic */ b(long j, b bVar) {
            this(j);
        }

        private b(Date date) {
            this.type = 21;
            this.bjD = date;
        }

        /* synthetic */ b(Date date, b bVar) {
            this(date);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Object MG() {
            int i = this.type;
            if (i == 8) {
                return this.bjA;
            }
            if (i == 19) {
                return new Long(this.bjB);
            }
            if (i == 21) {
                return this.bjD;
            }
            return this.bjC;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void H(ByteBuffer byteBuffer) {
            int i = byteBuffer.getInt() - 6;
            this.type = byteBuffer.getShort();
            byteBuffer.order(ByteOrder.LITTLE_ENDIAN);
            int i2 = this.type;
            if (i2 == 8) {
                this.bjA = aep.h(byteBuffer, i);
            } else if (i2 == 19) {
                this.bjB = byteBuffer.getLong();
            } else if (i2 == 21) {
                this.bjD = new Date(aep.bq(byteBuffer.getLong()));
            } else {
                this.bjC = new byte[i];
                byteBuffer.get(this.bjC);
            }
            byteBuffer.order(ByteOrder.BIG_ENDIAN);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void B(ByteBuffer byteBuffer) {
            try {
                byteBuffer.putInt(getContentSize());
                byteBuffer.putShort((short) this.type);
                byteBuffer.order(ByteOrder.LITTLE_ENDIAN);
                int i = this.type;
                if (i == 8) {
                    aep.f(byteBuffer, this.bjA);
                } else if (i == 19) {
                    byteBuffer.putLong(this.bjB);
                } else if (i != 21) {
                    byteBuffer.put(this.bjC);
                } else {
                    byteBuffer.putLong(aep.br(this.bjD.getTime()));
                }
            } finally {
                byteBuffer.order(ByteOrder.BIG_ENDIAN);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getContentSize() {
            int i = this.type;
            if (i == 8) {
                return (this.bjA.length() * 2) + 2 + 6;
            }
            if (i == 19 || i == 21) {
                return 14;
            }
            return this.bjC.length + 6;
        }

        public String toString() {
            int i = this.type;
            if (i == 8) {
                return "[string]" + this.bjA;
            }
            if (i == 19) {
                return "[long]" + String.valueOf(this.bjB);
            }
            if (i != 21) {
                return "[GUID](nonParsed)";
            }
            return "[filetime]" + this.bjD.toString();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long bq(long j) {
        return (j / 10000) - bjv;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void e(ByteBuffer byteBuffer, String str) {
        try {
            byteBuffer.put(str.getBytes("US-ASCII"));
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("Shouldn't happen", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String g(ByteBuffer byteBuffer, int i) {
        byte[] bArr = new byte[i];
        byteBuffer.get(bArr);
        try {
            return new String(bArr, "US-ASCII");
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("Shouldn't happen", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String h(ByteBuffer byteBuffer, int i) {
        int i2 = (i / 2) - 1;
        char[] cArr = new char[i2];
        for (int i3 = 0; i3 < i2; i3++) {
            cArr[i3] = byteBuffer.getChar();
        }
        byteBuffer.getChar();
        return new String(cArr);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void f(ByteBuffer byteBuffer, String str) {
        for (char c : str.toCharArray()) {
            byteBuffer.putChar(c);
        }
        byteBuffer.putChar((char) 0);
    }
}
