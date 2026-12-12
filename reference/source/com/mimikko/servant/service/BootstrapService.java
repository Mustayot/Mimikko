package com.mimikko.servant.service;

import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import android.text.TextUtils;
import com.mimikko.servant.service.filesystem.FileManagerService;
import def.ble;
import def.ib;
import def.ij;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* loaded from: classes2.dex */
public class BootstrapService extends Service {
    private ConcurrentHashMap<String, com.mimikko.servant.service.a> diB = new ConcurrentHashMap<>();
    private a diC = new a();

    public BootstrapService() {
        a(new ble(this));
        a(new FileManagerService(this));
    }

    public void a(com.mimikko.servant.service.a aVar) {
        this.diB.put(aVar.ayt(), aVar);
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        ib.i(this.diB).f(new ij() { // from class: com.mimikko.servant.service.-$$Lambda$BootstrapService$A1REeelD2r3cL9vH-BWJq44ZXR0
            @Override // def.ij
            public final void accept(Object obj) {
                BootstrapService.c((Map.Entry) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void c(Map.Entry entry) {
        ((com.mimikko.servant.service.a) entry.getValue()).onCreate();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (intent == null) {
            return super.onStartCommand(intent, i, i2);
        }
        String action = intent.getAction();
        String stringExtra = intent.getStringExtra(com.mimikko.servant.service.a.diE);
        if (TextUtils.isEmpty(action) || TextUtils.isEmpty(stringExtra) || !this.diB.containsKey(action)) {
            return 1;
        }
        this.diB.get(action).b(stringExtra, intent);
        return 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void b(Map.Entry entry) {
        ((com.mimikko.servant.service.a) entry.getValue()).onDestroy();
    }

    @Override // android.app.Service
    public void onDestroy() {
        ib.i(this.diB).f(new ij() { // from class: com.mimikko.servant.service.-$$Lambda$BootstrapService$UAlL5tWpY8q8abtFY4KJkRdzUWY
            @Override // def.ij
            public final void accept(Object obj) {
                BootstrapService.b((Map.Entry) obj);
            }
        });
        this.diB.clear();
        super.onDestroy();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.diC;
    }

    public class a extends Binder {
        public a() {
        }

        public <T extends com.mimikko.servant.service.a> T af(Class<T> cls) {
            for (T t : BootstrapService.this.diB.values()) {
                if (cls.isAssignableFrom(t.getClass())) {
                    return t;
                }
            }
            return null;
        }
    }
}
