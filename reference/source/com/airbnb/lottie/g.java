package com.airbnb.lottie;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.support.annotation.Nullable;
import android.support.annotation.RawRes;
import android.support.annotation.WorkerThread;
import android.util.JsonReader;
import android.util.Log;
import def.atp;
import def.bg;
import def.cq;
import def.dn;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import org.json.JSONObject;

/* compiled from: LottieCompositionFactory.java */
/* loaded from: classes.dex */
public class g {
    private static final Map<String, n<f>> eS = new HashMap();

    private g() {
    }

    public static n<f> j(Context context, String str) {
        return com.airbnb.lottie.network.b.n(context, str);
    }

    @WorkerThread
    public static m<f> k(Context context, String str) {
        return com.airbnb.lottie.network.b.o(context, str);
    }

    public static n<f> l(Context context, final String str) {
        final Context applicationContext = context.getApplicationContext();
        return a(str, new Callable<m<f>>() { // from class: com.airbnb.lottie.g.1
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() {
                return g.m(applicationContext, str);
            }
        });
    }

    @WorkerThread
    public static m<f> m(Context context, String str) {
        try {
            String str2 = "asset_" + str;
            if (str.endsWith(com.mimikko.servant.function.debug.a.dgs)) {
                return b(new ZipInputStream(context.getAssets().open(str)), str2);
            }
            return b(context.getAssets().open(str), str2);
        } catch (IOException e) {
            return new m<>((Throwable) e);
        }
    }

    public static n<f> b(Context context, @RawRes final int i) {
        final Context applicationContext = context.getApplicationContext();
        return a(t(i), new Callable<m<f>>() { // from class: com.airbnb.lottie.g.3
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() {
                return g.c(applicationContext, i);
            }
        });
    }

    @WorkerThread
    public static m<f> c(Context context, @RawRes int i) {
        try {
            return b(context.getResources().openRawResource(i), t(i));
        } catch (Resources.NotFoundException e) {
            return new m<>((Throwable) e);
        }
    }

    private static String t(@RawRes int i) {
        return "rawRes_" + i;
    }

    public static n<f> a(final InputStream inputStream, @Nullable final String str) {
        return a(str, new Callable<m<f>>() { // from class: com.airbnb.lottie.g.4
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() {
                return g.b(inputStream, str);
            }
        });
    }

    @WorkerThread
    public static m<f> b(InputStream inputStream, @Nullable String str) {
        return a(inputStream, str, true);
    }

    @WorkerThread
    private static m<f> a(InputStream inputStream, @Nullable String str, boolean z) {
        try {
            return b(new JsonReader(new InputStreamReader(inputStream)), str);
        } finally {
            if (z) {
                dn.closeQuietly(inputStream);
            }
        }
    }

    @Deprecated
    public static n<f> c(final JSONObject jSONObject, @Nullable final String str) {
        return a(str, new Callable<m<f>>() { // from class: com.airbnb.lottie.g.5
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() {
                return g.d(jSONObject, str);
            }
        });
    }

    @WorkerThread
    @Deprecated
    public static m<f> d(JSONObject jSONObject, @Nullable String str) {
        return h(jSONObject.toString(), str);
    }

    public static n<f> g(final String str, @Nullable final String str2) {
        return a(str2, new Callable<m<f>>() { // from class: com.airbnb.lottie.g.6
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() {
                return g.h(str, str2);
            }
        });
    }

    @WorkerThread
    public static m<f> h(String str, @Nullable String str2) {
        return b(new JsonReader(new StringReader(str)), str2);
    }

    public static n<f> a(final JsonReader jsonReader, @Nullable final String str) {
        return a(str, new Callable<m<f>>() { // from class: com.airbnb.lottie.g.7
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() {
                return g.b(jsonReader, str);
            }
        });
    }

    @WorkerThread
    public static m<f> b(JsonReader jsonReader, @Nullable String str) {
        try {
            f e = cq.e(jsonReader);
            bg.cA().a(str, e);
            return new m<>(e);
        } catch (Exception e2) {
            return new m<>((Throwable) e2);
        }
    }

    public static n<f> a(final ZipInputStream zipInputStream, @Nullable final String str) {
        return a(str, new Callable<m<f>>() { // from class: com.airbnb.lottie.g.8
            @Override // java.util.concurrent.Callable
            /* renamed from: bx, reason: merged with bridge method [inline-methods] */
            public m<f> call() {
                return g.b(zipInputStream, str);
            }
        });
    }

    @WorkerThread
    public static m<f> b(ZipInputStream zipInputStream, @Nullable String str) {
        try {
            return c(zipInputStream, str);
        } finally {
            dn.closeQuietly(zipInputStream);
        }
    }

    @WorkerThread
    private static m<f> c(ZipInputStream zipInputStream, @Nullable String str) {
        HashMap hashMap = new HashMap();
        try {
            ZipEntry nextEntry = zipInputStream.getNextEntry();
            f fVar = null;
            while (nextEntry != null) {
                if (nextEntry.getName().contains("__MACOSX")) {
                    zipInputStream.closeEntry();
                } else if (nextEntry.getName().contains(".json")) {
                    fVar = a(zipInputStream, str, false).getValue();
                } else if (nextEntry.getName().contains(".png")) {
                    hashMap.put(nextEntry.getName().split(atp.bKk)[r1.length - 1], BitmapFactory.decodeStream(zipInputStream));
                } else {
                    zipInputStream.closeEntry();
                }
                nextEntry = zipInputStream.getNextEntry();
            }
            if (fVar == null) {
                return new m<>((Throwable) new IllegalArgumentException("Unable to parse composition"));
            }
            for (Map.Entry entry : hashMap.entrySet()) {
                i a = a(fVar, (String) entry.getKey());
                if (a != null) {
                    a.setBitmap((Bitmap) entry.getValue());
                }
            }
            for (Map.Entry<String, i> entry2 : fVar.bu().entrySet()) {
                if (entry2.getValue().getBitmap() == null) {
                    return new m<>((Throwable) new IllegalStateException("There is no image for " + entry2.getValue().getFileName()));
                }
            }
            bg.cA().a(str, fVar);
            return new m<>(fVar);
        } catch (IOException e) {
            return new m<>((Throwable) e);
        }
    }

    @Nullable
    private static i a(f fVar, String str) {
        for (i iVar : fVar.bu().values()) {
            if (iVar.getFileName().equals(str)) {
                return iVar;
            }
        }
        return null;
    }

    private static n<f> a(@Nullable final String str, Callable<m<f>> callable) {
        final f D = bg.cA().D(str);
        if (D != null) {
            return new n<>(new Callable<m<f>>() { // from class: com.airbnb.lottie.g.9
                @Override // java.util.concurrent.Callable
                /* renamed from: bx, reason: merged with bridge method [inline-methods] */
                public m<f> call() {
                    Log.d("Gabe", "call\treturning from cache");
                    return new m<>(f.this);
                }
            });
        }
        if (eS.containsKey(str)) {
            return eS.get(str);
        }
        n<f> nVar = new n<>(callable);
        nVar.a(new j<f>() { // from class: com.airbnb.lottie.g.10
            @Override // com.airbnb.lottie.j
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onResult(f fVar) {
                if (str != null) {
                    bg.cA().a(str, fVar);
                }
                g.eS.remove(str);
            }
        });
        nVar.c(new j<Throwable>() { // from class: com.airbnb.lottie.g.2
            @Override // com.airbnb.lottie.j
            /* renamed from: g, reason: merged with bridge method [inline-methods] */
            public void onResult(Throwable th) {
                g.eS.remove(str);
            }
        });
        eS.put(str, nVar);
        return nVar;
    }
}
