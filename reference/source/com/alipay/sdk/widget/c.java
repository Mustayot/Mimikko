package com.alipay.sdk.widget;

import android.os.Handler;
import com.alipay.sdk.widget.a;

/* loaded from: classes.dex */
class c implements Runnable {
    final /* synthetic */ a a;

    c(a aVar) {
        this.a = aVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        a.AlertDialogC0011a alertDialogC0011a;
        a.AlertDialogC0011a alertDialogC0011a2;
        Handler handler;
        a.AlertDialogC0011a alertDialogC0011a3;
        alertDialogC0011a = this.a.e;
        if (alertDialogC0011a != null) {
            alertDialogC0011a2 = this.a.e;
            if (alertDialogC0011a2.isShowing()) {
                try {
                    handler = this.a.l;
                    handler.removeMessages(1);
                    alertDialogC0011a3 = this.a.e;
                    alertDialogC0011a3.dismiss();
                } catch (Exception e) {
                    com.alipay.sdk.util.c.a(e);
                }
            }
        }
    }
}
