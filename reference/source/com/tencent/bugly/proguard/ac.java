package com.tencent.bugly.proguard;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class ac {
    public static final long a = System.currentTimeMillis();
    private static ac b;
    private Context c;
    private SharedPreferences f;
    private Map<Integer, Map<String, ab>> e = new HashMap();
    private String d = com.tencent.bugly.crashreport.common.info.a.b().e;

    public ac(Context context) {
        this.c = context;
        this.f = context.getSharedPreferences("crashrecord", 0);
    }

    public static synchronized ac a(Context context) {
        ac acVar;
        synchronized (ac.class) {
            if (b == null) {
                b = new ac(context);
            }
            acVar = b;
        }
        return acVar;
    }

    public static synchronized ac a() {
        ac acVar;
        synchronized (ac.class) {
            acVar = b;
        }
        return acVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized boolean b(int i) {
        try {
            List<ab> c = c(i);
            if (c == null) {
                return false;
            }
            long currentTimeMillis = System.currentTimeMillis();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            for (ab abVar : c) {
                if (abVar.b != null && abVar.b.equalsIgnoreCase(this.d) && abVar.d > 0) {
                    arrayList.add(abVar);
                }
                if (abVar.c + 86400000 < currentTimeMillis) {
                    arrayList2.add(abVar);
                }
            }
            Collections.sort(arrayList);
            if (arrayList.size() >= 2) {
                if (arrayList.size() <= 0 || ((ab) arrayList.get(arrayList.size() - 1)).c + 86400000 >= currentTimeMillis) {
                    return true;
                }
                c.clear();
                a(i, (int) c);
                return false;
            }
            c.removeAll(arrayList2);
            a(i, (int) c);
            return false;
        } catch (Exception unused) {
            an.e("isFrequentCrash failed", new Object[0]);
            return false;
        }
    }

    public void a(final int i, final int i2) {
        am.a().a(new Runnable() { // from class: com.tencent.bugly.proguard.ac.1
            @Override // java.lang.Runnable
            public void run() {
                ab abVar;
                try {
                    if (TextUtils.isEmpty(ac.this.d)) {
                        return;
                    }
                    List<ab> c = ac.this.c(i);
                    if (c == null) {
                        c = new ArrayList();
                    }
                    if (ac.this.e.get(Integer.valueOf(i)) == null) {
                        ac.this.e.put(Integer.valueOf(i), new HashMap());
                    }
                    if (((Map) ac.this.e.get(Integer.valueOf(i))).get(ac.this.d) != null) {
                        abVar = (ab) ((Map) ac.this.e.get(Integer.valueOf(i))).get(ac.this.d);
                        abVar.d = i2;
                    } else {
                        abVar = new ab();
                        abVar.a = i;
                        abVar.g = ac.a;
                        abVar.b = ac.this.d;
                        abVar.f = com.tencent.bugly.crashreport.common.info.a.b().o;
                        com.tencent.bugly.crashreport.common.info.a.b().getClass();
                        abVar.e = "2.6.5";
                        abVar.c = System.currentTimeMillis();
                        abVar.d = i2;
                        ((Map) ac.this.e.get(Integer.valueOf(i))).put(ac.this.d, abVar);
                    }
                    ArrayList arrayList = new ArrayList();
                    boolean z = false;
                    for (ab abVar2 : c) {
                        if (abVar2.g == abVar.g && abVar2.b != null && abVar2.b.equalsIgnoreCase(abVar.b)) {
                            z = true;
                            abVar2.d = abVar.d;
                        }
                        if ((abVar2.e != null && !abVar2.e.equalsIgnoreCase(abVar.e)) || ((abVar2.f != null && !abVar2.f.equalsIgnoreCase(abVar.f)) || abVar2.d <= 0)) {
                            arrayList.add(abVar2);
                        }
                    }
                    c.removeAll(arrayList);
                    if (!z) {
                        c.add(abVar);
                    }
                    ac.this.a(i, (int) c);
                } catch (Exception unused) {
                    an.e("saveCrashRecord failed", new Object[0]);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0057, code lost:
    
        if (r6 == null) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x004b, code lost:
    
        r6.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0049, code lost:
    
        if (r6 == null) goto L31;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v5, types: [boolean] */
    /* JADX WARN: Type inference failed for: r6v6, types: [java.io.ObjectInputStream] */
    /* JADX WARN: Type inference failed for: r6v7 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public synchronized <T extends List<?>> T c(int i) {
        ObjectInputStream objectInputStream;
        try {
            File file = new File(this.c.getDir("crashrecord", 0), i + "");
            ?? exists = file.exists();
            try {
                if (exists == 0) {
                    return null;
                }
                try {
                    objectInputStream = new ObjectInputStream(new FileInputStream(file));
                    try {
                        T t = (T) objectInputStream.readObject();
                        objectInputStream.close();
                        return t;
                    } catch (IOException unused) {
                        an.a("open record file error", new Object[0]);
                    } catch (ClassNotFoundException unused2) {
                        an.a("get object error", new Object[0]);
                    }
                } catch (IOException unused3) {
                    objectInputStream = null;
                } catch (ClassNotFoundException unused4) {
                    objectInputStream = null;
                } catch (Throwable th) {
                    th = th;
                    exists = 0;
                    if (exists != 0) {
                        exists.close();
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Exception unused5) {
            an.e("readCrashRecord error", new Object[0]);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized <T extends List<?>> void a(int i, T t) {
        ObjectOutputStream objectOutputStream;
        ObjectOutputStream objectOutputStream2;
        if (t == null) {
            return;
        }
        try {
            objectOutputStream = null;
            try {
                try {
                    objectOutputStream2 = new ObjectOutputStream(new FileOutputStream(new File(this.c.getDir("crashrecord", 0), i + "")));
                } catch (IOException e) {
                    e = e;
                }
            } catch (Throwable th) {
                th = th;
            }
        } catch (Exception unused) {
            an.e("writeCrashRecord error", new Object[0]);
        }
        try {
            objectOutputStream2.writeObject(t);
            objectOutputStream2.close();
        } catch (IOException e2) {
            e = e2;
            objectOutputStream = objectOutputStream2;
            e.printStackTrace();
            an.a("open record file error", new Object[0]);
            if (objectOutputStream != null) {
                objectOutputStream.close();
            }
        } catch (Throwable th2) {
            th = th2;
            objectOutputStream = objectOutputStream2;
            if (objectOutputStream != null) {
                objectOutputStream.close();
            }
            throw th;
        }
    }

    public synchronized boolean a(final int i) {
        boolean z;
        boolean z2 = true;
        try {
            z = this.f.getBoolean(i + "_" + this.d, true);
        } catch (Exception unused) {
        }
        try {
            am.a().a(new Runnable() { // from class: com.tencent.bugly.proguard.ac.2
                @Override // java.lang.Runnable
                public void run() {
                    boolean b2 = ac.this.b(i);
                    ac.this.f.edit().putBoolean(i + "_" + ac.this.d, !b2).commit();
                }
            });
            return z;
        } catch (Exception unused2) {
            z2 = z;
            an.e("canInit error", new Object[0]);
            return z2;
        }
    }
}
