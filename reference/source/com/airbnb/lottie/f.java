package com.airbnb.lottie;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.support.annotation.Nullable;
import android.support.annotation.RawRes;
import android.support.annotation.RestrictTo;
import android.support.annotation.WorkerThread;
import android.support.v4.util.LongSparseArray;
import android.support.v4.util.SparseArrayCompat;
import android.util.JsonReader;
import android.util.Log;
import com.airbnb.lottie.model.layer.Layer;
import def.bc;
import def.bd;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* compiled from: LottieComposition.java */
/* loaded from: classes.dex */
public class f {
    private Rect bounds;
    private final p eG = new p();
    private final HashSet<String> eH = new HashSet<>();
    private Map<String, List<Layer>> eI;
    private Map<String, i> eJ;
    private Map<String, bc> eK;
    private SparseArrayCompat<bd> eL;
    private LongSparseArray<Layer> eM;
    private List<Layer> eN;
    private float eO;
    private float eP;
    private float eQ;

    public void a(Rect rect, float f, float f2, float f3, List<Layer> list, LongSparseArray<Layer> longSparseArray, Map<String, List<Layer>> map, Map<String, i> map2, SparseArrayCompat<bd> sparseArrayCompat, Map<String, bc> map3) {
        this.bounds = rect;
        this.eO = f;
        this.eP = f2;
        this.eQ = f3;
        this.eN = list;
        this.eM = longSparseArray;
        this.eI = map;
        this.eJ = map2;
        this.eL = sparseArrayCompat;
        this.eK = map3;
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public void o(String str) {
        Log.w(e.TAG, str);
        this.eH.add(str);
    }

    public ArrayList<String> bm() {
        return new ArrayList<>(Arrays.asList(this.eH.toArray(new String[this.eH.size()])));
    }

    public void setPerformanceTrackingEnabled(boolean z) {
        this.eG.setEnabled(z);
    }

    public p getPerformanceTracker() {
        return this.eG;
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public Layer k(long j) {
        return this.eM.get(j);
    }

    public Rect getBounds() {
        return this.bounds;
    }

    public float bn() {
        return (long) ((bv() / this.eQ) * 1000.0f);
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public float bo() {
        return this.eO;
    }

    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public float bp() {
        return this.eP;
    }

    public float getFrameRate() {
        return this.eQ;
    }

    public List<Layer> bq() {
        return this.eN;
    }

    @Nullable
    @RestrictTo({RestrictTo.Scope.LIBRARY})
    public List<Layer> p(String str) {
        return this.eI.get(str);
    }

    public SparseArrayCompat<bd> br() {
        return this.eL;
    }

    public Map<String, bc> bs() {
        return this.eK;
    }

    public boolean bt() {
        return !this.eJ.isEmpty();
    }

    public Map<String, i> bu() {
        return this.eJ;
    }

    public float bv() {
        return this.eP - this.eO;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("LottieComposition:\n");
        Iterator<Layer> it = this.eN.iterator();
        while (it.hasNext()) {
            sb.append(it.next().toString("\t"));
        }
        return sb.toString();
    }

    /* compiled from: LottieComposition.java */
    @Deprecated
    public static class a {
        private a() {
        }

        @Deprecated
        public static b a(Context context, String str, o oVar) {
            C0006a c0006a = new C0006a(oVar);
            g.l(context, str).a(c0006a);
            return c0006a;
        }

        @Deprecated
        public static b a(Context context, @RawRes int i, o oVar) {
            C0006a c0006a = new C0006a(oVar);
            g.b(context, i).a(c0006a);
            return c0006a;
        }

        @Deprecated
        public static b a(InputStream inputStream, o oVar) {
            C0006a c0006a = new C0006a(oVar);
            g.a(inputStream, (String) null).a(c0006a);
            return c0006a;
        }

        @Deprecated
        public static b a(String str, o oVar) {
            C0006a c0006a = new C0006a(oVar);
            g.g(str, null).a(c0006a);
            return c0006a;
        }

        @Deprecated
        public static b a(JsonReader jsonReader, o oVar) {
            C0006a c0006a = new C0006a(oVar);
            g.a(jsonReader, (String) null).a(c0006a);
            return c0006a;
        }

        @WorkerThread
        @Nullable
        @Deprecated
        public static f i(Context context, String str) {
            return g.m(context, str).getValue();
        }

        @WorkerThread
        @Nullable
        @Deprecated
        public static f d(InputStream inputStream) {
            return g.b(inputStream, (String) null).getValue();
        }

        @WorkerThread
        @Nullable
        @Deprecated
        public static f a(InputStream inputStream, boolean z) {
            if (z) {
                Log.w(e.TAG, "Lottie now auto-closes input stream!");
            }
            return g.b(inputStream, (String) null).getValue();
        }

        @WorkerThread
        @Nullable
        @Deprecated
        public static f a(Resources resources, JSONObject jSONObject) {
            return g.d(jSONObject, null).getValue();
        }

        @WorkerThread
        @Nullable
        @Deprecated
        public static f q(String str) {
            return g.h(str, null).getValue();
        }

        @WorkerThread
        @Nullable
        @Deprecated
        public static f a(JsonReader jsonReader) throws IOException {
            return g.b(jsonReader, (String) null).getValue();
        }

        /* compiled from: LottieComposition.java */
        /* renamed from: com.airbnb.lottie.f$a$a, reason: collision with other inner class name */
        private static final class C0006a implements b, j<f> {
            private boolean cancelled;
            private final o eR;

            private C0006a(o oVar) {
                this.cancelled = false;
                this.eR = oVar;
            }

            @Override // com.airbnb.lottie.j
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onResult(f fVar) {
                if (this.cancelled) {
                    return;
                }
                this.eR.d(fVar);
            }

            @Override // com.airbnb.lottie.b
            public void cancel() {
                this.cancelled = true;
            }
        }
    }
}
