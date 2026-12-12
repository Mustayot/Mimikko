package com.tencent.bugly.beta.upgrade;

import android.support.v4.app.NotificationCompat;
import com.tencent.bugly.beta.Beta;
import com.tencent.bugly.beta.global.d;
import com.tencent.bugly.beta.global.e;
import com.tencent.bugly.proguard.aa;
import com.tencent.bugly.proguard.ah;
import com.tencent.bugly.proguard.aj;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.be;
import com.tencent.bugly.proguard.bg;
import com.tencent.bugly.proguard.p;
import com.tencent.bugly.proguard.q;
import com.tencent.bugly.proguard.y;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class a implements aj {
    public final int a;
    public final int b;
    public final Object[] c;
    public boolean d = false;

    @Override // com.tencent.bugly.proguard.aj
    public void a(int i) {
    }

    public a(int i, int i2, Object... objArr) {
        this.a = i;
        this.b = i2;
        this.c = objArr;
    }

    @Override // com.tencent.bugly.proguard.aj
    public synchronized void a(int i, be beVar, long j, long j2, boolean z, String str) {
        y yVar;
        bg bgVar;
        aa aaVar;
        aa aaVar2;
        try {
            if (!this.d && i == this.b) {
                Object[] objArr = new Object[4];
                int i2 = 0;
                objArr[0] = z ? "succ" : NotificationCompat.CATEGORY_ERROR;
                objArr[1] = Integer.valueOf(i);
                objArr[2] = Long.valueOf(j);
                objArr[3] = Long.valueOf(j2);
                an.a("upload %s:[%d] [sended %d] [recevied %d]", objArr);
                switch (this.a) {
                    case 1:
                        boolean booleanValue = ((Boolean) this.c[0]).booleanValue();
                        boolean booleanValue2 = ((Boolean) this.c[1]).booleanValue();
                        if (this.b == 804) {
                            y yVar2 = null;
                            if (!z || beVar == null || (aaVar = (aa) ah.a(beVar.c, aa.class)) == null) {
                                yVar = null;
                                bgVar = null;
                            } else {
                                bgVar = aaVar.a;
                                yVar = aaVar.b;
                            }
                            c.a.a(bgVar);
                            BetaGrayStrategy betaGrayStrategy = (BetaGrayStrategy) this.c[2];
                            if (yVar != null) {
                                yVar2 = yVar;
                            } else if (betaGrayStrategy != null) {
                                yVar2 = betaGrayStrategy.a;
                            }
                            if (yVar2 != null) {
                                switch (yVar2.p) {
                                    case 1:
                                        c cVar = c.a;
                                        if (!z) {
                                            i2 = -1;
                                        }
                                        cVar.a(booleanValue, booleanValue2, i2, yVar, str);
                                        e.E.ae = 1;
                                        break;
                                    case 2:
                                        break;
                                    case 3:
                                        e.E.ae = 3;
                                        q.a.a(z ? 0 : -1, yVar, false);
                                        if (c.a.f == null) {
                                            if (booleanValue && !booleanValue2) {
                                                com.tencent.bugly.beta.utils.e.a(new d(5, Beta.strToastYourAreTheLatestVersion));
                                                break;
                                            }
                                        } else {
                                            com.tencent.bugly.beta.utils.e.a(new d(18, c.a.f, 1, Boolean.valueOf(booleanValue)));
                                            break;
                                        }
                                        break;
                                    default:
                                        an.a("unexpected updatetype", new Object[0]);
                                        break;
                                }
                            } else {
                                c cVar2 = c.a;
                                if (!z) {
                                    i2 = -1;
                                }
                                cVar2.a(booleanValue, booleanValue2, i2, null, str);
                                break;
                            }
                        } else {
                            return;
                        }
                    case 2:
                        if (this.b == 803) {
                            if (z) {
                                if (beVar != null && (aaVar2 = (aa) ah.a(beVar.c, aa.class)) != null) {
                                    c.a.a(aaVar2.a);
                                }
                                p.a.b();
                                break;
                            }
                        } else {
                            return;
                        }
                        break;
                }
                this.d = true;
            }
        } catch (Exception e) {
            if (!an.b(e)) {
                e.printStackTrace();
            }
        }
    }
}
