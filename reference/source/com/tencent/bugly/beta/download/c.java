package com.tencent.bugly.beta.download;

import com.tencent.bugly.beta.global.e;
import com.tencent.bugly.beta.ui.f;
import com.tencent.bugly.beta.ui.g;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.p;
import com.tencent.bugly.proguard.x;
import java.util.ArrayList;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class c {
    final int a;
    final Object[] b;

    public c(int i, Object... objArr) {
        this.a = i;
        this.b = objArr;
    }

    public synchronized void a(int i, int i2) {
        try {
            switch (this.a) {
                case 1:
                    if (i2 != 1) {
                        switch (i2) {
                        }
                    }
                    ArrayList arrayList = (ArrayList) p.a.a();
                    if (arrayList != null && !arrayList.isEmpty()) {
                        com.tencent.bugly.beta.upgrade.b.a.a(new x(arrayList), true);
                        break;
                    }
                    return;
                case 2:
                    DownloadTask downloadTask = (DownloadTask) this.b[0];
                    f fVar = (f) this.b[2];
                    if (i2 == 1) {
                        downloadTask.download();
                        an.c("continue download", new Object[0]);
                        this.b[1] = false;
                        fVar.a();
                        break;
                    } else if ((i == 1 || ((Boolean) this.b[1]).booleanValue()) && !e.E.S && !e.E.T) {
                        downloadTask.stop();
                        an.c("wifi network change to mobile network, stop download", new Object[0]);
                        this.b[1] = true;
                        if (com.tencent.bugly.crashreport.common.info.b.f(e.E.s) != null) {
                            g.a(fVar, true);
                            this.b[1] = false;
                            break;
                        }
                    }
                    break;
            }
        } catch (Exception e) {
            if (!an.b(e)) {
                e.printStackTrace();
            }
        }
    }
}
