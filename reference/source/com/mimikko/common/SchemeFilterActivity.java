package com.mimikko.common;

import android.app.Activity;
import android.net.Uri;
import android.os.Bundle;
import def.atr;
import def.ats;
import def.att;
import def.bjm;

/* loaded from: classes.dex */
public class SchemeFilterActivity extends Activity {
    private static final String TAG = "SchameFilterActivity";

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        final Uri data = getIntent().getData();
        if (data != null) {
            try {
                atr.XL().s(data).a(this, new ats() { // from class: com.mimikko.common.SchemeFilterActivity.1
                    @Override // def.ats
                    public void a(att attVar) {
                        bjm.d(SchemeFilterActivity.TAG, "onFound uri=" + data);
                    }

                    @Override // def.ats
                    public void b(att attVar) {
                        bjm.d(SchemeFilterActivity.TAG, "onLost uri=" + data);
                        SchemeFilterActivity.this.Xr();
                    }

                    @Override // def.ats
                    public void c(att attVar) {
                        bjm.d(SchemeFilterActivity.TAG, "onArrival uri=" + data);
                    }

                    @Override // def.ats
                    public void d(att attVar) {
                        bjm.d(SchemeFilterActivity.TAG, "onInterrupt uri=" + data);
                    }
                });
            } catch (Exception unused) {
                Xr();
            }
        } else {
            Xr();
        }
        finish();
    }

    public void Xr() {
        com.mimikko.common.utils.b.cq(this);
    }
}
