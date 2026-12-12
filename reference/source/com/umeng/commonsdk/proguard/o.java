package com.umeng.commonsdk.proguard;

import com.umeng.commonsdk.proguard.ae;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;

/* compiled from: TDeserializer.java */
/* loaded from: classes2.dex */
public class o {
    private final ak a;
    private final ax b;

    public o() {
        this(new ae.a());
    }

    public o(am amVar) {
        this.b = new ax();
        this.a = amVar.a(this.b);
    }

    public void a(l lVar, byte[] bArr) throws r {
        try {
            this.b.a(bArr);
            lVar.read(this.a);
        } finally {
            this.b.e();
            this.a.B();
        }
    }

    public void a(l lVar, String str, String str2) throws r {
        try {
            try {
                a(lVar, str.getBytes(str2));
            } catch (UnsupportedEncodingException unused) {
                throw new r("JVM DOES NOT SUPPORT ENCODING: " + str2);
            }
        } finally {
            this.a.B();
        }
    }

    public void a(l lVar, byte[] bArr, s sVar, s... sVarArr) throws r {
        try {
            try {
                if (j(bArr, sVar, sVarArr) != null) {
                    lVar.read(this.a);
                }
            } catch (Exception e) {
                throw new r(e);
            }
        } finally {
            this.b.e();
            this.a.B();
        }
    }

    public Boolean a(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (Boolean) a((byte) 2, bArr, sVar, sVarArr);
    }

    public Byte b(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (Byte) a((byte) 3, bArr, sVar, sVarArr);
    }

    public Double c(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (Double) a((byte) 4, bArr, sVar, sVarArr);
    }

    public Short d(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (Short) a((byte) 6, bArr, sVar, sVarArr);
    }

    public Integer e(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (Integer) a((byte) 8, bArr, sVar, sVarArr);
    }

    public Long f(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (Long) a((byte) 10, bArr, sVar, sVarArr);
    }

    public String g(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (String) a((byte) 11, bArr, sVar, sVarArr);
    }

    public ByteBuffer h(byte[] bArr, s sVar, s... sVarArr) throws r {
        return (ByteBuffer) a((byte) 100, bArr, sVar, sVarArr);
    }

    public Short i(byte[] bArr, s sVar, s... sVarArr) throws r {
        Short sh;
        try {
            try {
                if (j(bArr, sVar, sVarArr) != null) {
                    this.a.j();
                    sh = Short.valueOf(this.a.l().c);
                } else {
                    sh = null;
                }
                return sh;
            } catch (Exception e) {
                throw new r(e);
            }
        } finally {
            this.b.e();
            this.a.B();
        }
    }

    private Object a(byte b, byte[] bArr, s sVar, s... sVarArr) throws r {
        Object obj;
        try {
            try {
                af j = j(bArr, sVar, sVarArr);
                if (j != null) {
                    if (b != 6) {
                        if (b != 8) {
                            if (b != 100) {
                                switch (b) {
                                    case 2:
                                        if (j.b == 2) {
                                            obj = Boolean.valueOf(this.a.t());
                                            break;
                                        }
                                        break;
                                    case 3:
                                        if (j.b == 3) {
                                            obj = Byte.valueOf(this.a.u());
                                            break;
                                        }
                                        break;
                                    case 4:
                                        if (j.b == 4) {
                                            obj = Double.valueOf(this.a.y());
                                            break;
                                        }
                                        break;
                                    default:
                                        switch (b) {
                                            case 10:
                                                if (j.b == 10) {
                                                    obj = Long.valueOf(this.a.x());
                                                    break;
                                                }
                                                break;
                                            case 11:
                                                if (j.b == 11) {
                                                    obj = this.a.z();
                                                    break;
                                                }
                                                break;
                                        }
                                }
                            } else if (j.b == 11) {
                                obj = this.a.A();
                            }
                        } else if (j.b == 8) {
                            obj = Integer.valueOf(this.a.w());
                        }
                    } else if (j.b == 6) {
                        obj = Short.valueOf(this.a.v());
                    }
                    return obj;
                }
                obj = null;
                return obj;
            } catch (Exception e) {
                throw new r(e);
            }
        } finally {
            this.b.e();
            this.a.B();
        }
    }

    private af j(byte[] bArr, s sVar, s... sVarArr) throws r {
        this.b.a(bArr);
        s[] sVarArr2 = new s[sVarArr.length + 1];
        int i = 0;
        sVarArr2[0] = sVar;
        int i2 = 0;
        while (i2 < sVarArr.length) {
            int i3 = i2 + 1;
            sVarArr2[i3] = sVarArr[i2];
            i2 = i3;
        }
        this.a.j();
        af afVar = null;
        while (i < sVarArr2.length) {
            afVar = this.a.l();
            if (afVar.b == 0 || afVar.c > sVarArr2[i].a()) {
                return null;
            }
            if (afVar.c != sVarArr2[i].a()) {
                an.a(this.a, afVar.b);
                this.a.m();
            } else {
                i++;
                if (i < sVarArr2.length) {
                    this.a.j();
                }
            }
        }
        return afVar;
    }

    public void a(l lVar, String str) throws r {
        a(lVar, str.getBytes());
    }
}
