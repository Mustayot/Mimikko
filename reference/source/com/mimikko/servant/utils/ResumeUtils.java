package com.mimikko.servant.utils;

import android.content.Context;
import android.os.SystemClock;
import android.support.annotation.NonNull;
import com.mimikko.mimikkoui.servant_service.IAppResumeService;
import def.beo;
import def.bep;
import def.bgl;
import def.bgp;
import def.yt;
import def.yw;
import java.util.Calendar;
import java.util.List;
import java.util.Locale;
import java.util.Random;

/* loaded from: classes2.dex */
public class ResumeUtils implements IAppResumeService {
    private static final String TAG = "ResumeUtils";
    public static final int djV = 1;
    public static final int djW = 2;
    public static final int djX = 99999;
    private static final int djY = 1000;
    public static final float djZ = 0.25f;
    public static final long dka = 10000;
    public static final long dkb = 150;
    private long ckU;
    private yt<Long> dkc;
    private yt<Long> dkd;
    private yt<Boolean> dke;
    private yt<Boolean> dkf;
    private long dkg;
    private Context mContext;
    private Random mRandom = new Random();

    @Override // com.mimikko.mimikkoui.servant_service.IAppResumeService
    public void init(@NonNull Context context) {
        this.mContext = context.getApplicationContext();
        yw azl = f.ayX().azl();
        this.dkc = azl.b(bep.cNz, (Long) 0L);
        this.dkd = azl.b(bep.cNA, (Long) 0L);
        this.dke = azl.a(bep.cNP, (Boolean) false);
        this.dkf = azl.a(bep.cNF, (Boolean) true);
    }

    @Override // com.mimikko.mimikkoui.servant_service.IAppResumeService
    public void onResume() {
        resume();
    }

    @Override // com.mimikko.mimikkoui.servant_service.IAppResumeService
    public void onPause() {
        pause();
    }

    private boolean a(yt<Boolean> ytVar) {
        Boolean bool = ytVar.get();
        if (bool == null) {
            return true;
        }
        return bool.booleanValue();
    }

    public void pause() {
        bgl.d(TAG, "pause...");
        try {
            this.dkc.GK().accept(Long.valueOf(Calendar.getInstance(Locale.getDefault()).getTimeInMillis()));
        } catch (Exception e) {
            e.printStackTrace();
        }
        this.ckU = SystemClock.elapsedRealtime();
    }

    public void resume() {
        bgl.d(TAG, "resume...");
        if (Math.abs(SystemClock.elapsedRealtime() - this.ckU) < 150) {
            bgl.d(TAG, "resume...pause time is too short, return");
            return;
        }
        if (a(this.dke)) {
            return;
        }
        Calendar calendar = Calendar.getInstance(Locale.getDefault());
        float a = a(this.dkc.get(), Long.valueOf(calendar.getTimeInMillis()), 1);
        Calendar calendar2 = Calendar.getInstance();
        Long l = this.dkd.get();
        if (l != null) {
            calendar2.setTimeInMillis(l.longValue());
        }
        if (com.mimikko.mimikkoui.servant_library.utils.d.asF()) {
            bgl.i("SERVANT", beo.cNb);
        } else if (calendar2.get(6) != calendar.get(6) || calendar2.get(11) < 6) {
            if (com.mimikko.mimikkoui.servant_library.utils.d.fI(this.mContext)) {
                com.mimikko.mimikkoui.servant_library.utils.b.Q(this.mContext, beo.cLL);
            } else {
                com.mimikko.mimikkoui.servant_library.utils.b.Q(this.mContext, beo.cMz);
            }
        } else if (a > 1.0f && a <= 3.0f) {
            com.mimikko.mimikkoui.servant_library.utils.b.Q(this.mContext, beo.cMv);
        } else if (a > 5.0f) {
            com.mimikko.mimikkoui.servant_library.utils.b.Q(this.mContext, beo.cMw);
        } else if (a(this.dkf)) {
            List<String> fG = com.mimikko.mimikkoui.servant_library.utils.d.fG(this.mContext);
            if (fG.size() > 0) {
                int nextInt = this.mRandom.nextInt(1000);
                float elapsedRealtime = SystemClock.elapsedRealtime() - this.dkg;
                boolean z = bgp.cST;
                long j = dka;
                float f = 0.25f;
                if (z) {
                    f = com.mimikko.common.utils.h.a(this.mContext, com.mimikko.common.settings.b.bLu, 0.25f);
                    j = com.mimikko.common.utils.h.b(this.mContext, com.mimikko.common.settings.b.bLv, dka);
                }
                bgl.d(TAG, "resume...randomInt=" + nextInt + ", MAX_RANGE=1000, randomProbability=" + f + ", minTriggerMillis=" + j);
                if (elapsedRealtime > j && nextInt >= 0 && nextInt < f * 1000.0f) {
                    com.mimikko.mimikkoui.servant_library.utils.b.Q(this.mContext, fG.get(nextInt % fG.size()));
                    this.dkg = SystemClock.elapsedRealtime();
                }
            }
        }
        try {
            this.dkd.GK().accept(Long.valueOf(calendar.getTimeInMillis()));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private float a(Long l, Long l2, int i) {
        if (l == null || l2 == null) {
            return 0.0f;
        }
        long longValue = l2.longValue() - l.longValue();
        if (i == 1) {
            return (((longValue * 1.0f) / 60.0f) / 60.0f) / 1000.0f;
        }
        if (i == 2) {
            return ((longValue * 1.0f) / 60.0f) / 1000.0f;
        }
        return 0.0f;
    }
}
