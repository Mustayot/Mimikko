package com.android.launcher3.testing;

import android.app.ActivityManager;
import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.Debug;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.SystemClock;
import android.util.Log;
import android.util.LongSparseArray;
import com.android.launcher3.util.ab;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class MemoryTracker extends Service {
    private static final int MSG_STOP = 2;
    public static final String TAG = "MemoryTracker";
    private static final long ajB = 5000;
    private static final int ajC = 1;
    private static final int ajD = 3;
    ActivityManager ajH;
    public final LongSparseArray<b> ajE = new LongSparseArray<>();
    public final ArrayList<Long> ajF = new ArrayList<>();
    private int[] ajG = new int[0];
    private final Object mLock = new Object();
    Handler mHandler = new Handler() { // from class: com.android.launcher3.testing.MemoryTracker.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            switch (message.what) {
                case 1:
                    MemoryTracker.this.mHandler.removeMessages(3);
                    MemoryTracker.this.mHandler.sendEmptyMessage(3);
                    break;
                case 2:
                    MemoryTracker.this.mHandler.removeMessages(3);
                    break;
                case 3:
                    MemoryTracker.this.update();
                    MemoryTracker.this.mHandler.removeMessages(3);
                    MemoryTracker.this.mHandler.sendEmptyMessageDelayed(3, 5000L);
                    break;
            }
        }
    };
    private final IBinder ajI = new a();

    public static class b {
        public long ajK;
        public long ajL;
        public long[] ajM = new long[256];
        public long[] ajN = new long[256];
        public long ajO = 1;
        public int ajP = 0;
        public String name;
        public int pid;
        public long startTime;

        public b(int i, String str, long j) {
            this.pid = i;
            this.name = str;
            this.startTime = j;
        }

        public long sv() {
            return System.currentTimeMillis() - this.startTime;
        }
    }

    public b bz(int i) {
        return this.ajE.get(i);
    }

    public int[] ss() {
        return this.ajG;
    }

    public void a(int i, String str, long j) {
        synchronized (this.mLock) {
            long j2 = i;
            Long valueOf = Long.valueOf(j2);
            if (this.ajF.contains(valueOf)) {
                return;
            }
            this.ajF.add(valueOf);
            st();
            this.ajE.put(j2, new b(i, str, j));
        }
    }

    void st() {
        int size = this.ajF.size();
        this.ajG = new int[size];
        StringBuffer stringBuffer = new StringBuffer("Now tracking processes: ");
        for (int i = 0; i < size; i++) {
            int intValue = this.ajF.get(i).intValue();
            this.ajG[i] = intValue;
            stringBuffer.append(intValue);
            stringBuffer.append(" ");
        }
        Log.v(TAG, stringBuffer.toString());
    }

    void update() {
        synchronized (this.mLock) {
            Debug.MemoryInfo[] processMemoryInfo = this.ajH.getProcessMemoryInfo(this.ajG);
            int i = 0;
            while (true) {
                if (i >= processMemoryInfo.length) {
                    break;
                }
                Debug.MemoryInfo memoryInfo = processMemoryInfo[i];
                if (i > this.ajF.size()) {
                    Log.e(TAG, "update: unknown process info received: " + memoryInfo);
                    break;
                }
                long intValue = this.ajF.get(i).intValue();
                b bVar = this.ajE.get(intValue);
                bVar.ajP = (bVar.ajP + 1) % bVar.ajM.length;
                long[] jArr = bVar.ajM;
                int i2 = bVar.ajP;
                long totalPss = memoryInfo.getTotalPss();
                bVar.ajK = totalPss;
                jArr[i2] = totalPss;
                long[] jArr2 = bVar.ajN;
                int i3 = bVar.ajP;
                long totalPrivateDirty = memoryInfo.getTotalPrivateDirty();
                bVar.ajL = totalPrivateDirty;
                jArr2[i3] = totalPrivateDirty;
                if (bVar.ajK > bVar.ajO) {
                    bVar.ajO = bVar.ajK;
                }
                if (bVar.ajL > bVar.ajO) {
                    bVar.ajO = bVar.ajL;
                }
                if (bVar.ajK == 0) {
                    Log.v(TAG, "update: pid " + intValue + " has pss=0, it probably died");
                    this.ajE.remove(intValue);
                }
                i++;
            }
            for (int size = this.ajF.size() - 1; size >= 0; size--) {
                if (this.ajE.get(this.ajF.get(size).intValue()) == null) {
                    this.ajF.remove(size);
                    st();
                }
            }
        }
    }

    @Override // android.app.Service
    public void onCreate() {
        this.ajH = (ActivityManager) getSystemService("activity");
        for (ActivityManager.RunningServiceInfo runningServiceInfo : this.ajH.getRunningServices(256)) {
            if (runningServiceInfo.service.getPackageName().equals(getPackageName())) {
                Log.v(TAG, "discovered running service: " + runningServiceInfo.process + " (" + runningServiceInfo.pid + ")");
                a(runningServiceInfo.pid, runningServiceInfo.process, System.currentTimeMillis() - (SystemClock.elapsedRealtime() - runningServiceInfo.activeSince));
            }
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : this.ajH.getRunningAppProcesses()) {
            String str = runningAppProcessInfo.processName;
            if (str.startsWith(getPackageName())) {
                Log.v(TAG, "discovered other running process: " + str + " (" + runningAppProcessInfo.pid + ")");
                a(runningAppProcessInfo.pid, str, System.currentTimeMillis());
            }
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.mHandler.sendEmptyMessage(2);
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        Log.v(TAG, "Received start id " + i2 + ": " + intent);
        if (intent != null && ab.ans.equals(intent.getAction())) {
            a(intent.getIntExtra("pid", -1), intent.getStringExtra("name"), intent.getLongExtra("start", System.currentTimeMillis()));
        }
        this.mHandler.sendEmptyMessage(1);
        return 1;
    }

    public class a extends Binder {
        public a() {
        }

        MemoryTracker su() {
            return MemoryTracker.this;
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        this.mHandler.sendEmptyMessage(1);
        return this.ajI;
    }
}
