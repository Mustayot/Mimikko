package com.airbnb.lottie;

import android.support.v4.util.ArraySet;
import android.support.v4.util.Pair;
import android.util.Log;
import def.dl;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* compiled from: PerformanceTracker.java */
/* loaded from: classes.dex */
public class p {
    private boolean enabled = false;
    private final Set<a> gk = new ArraySet();
    private final Map<String, dl> gl = new HashMap();
    private final Comparator<Pair<String, Float>> gm = new Comparator<Pair<String, Float>>() { // from class: com.airbnb.lottie.p.1
        @Override // java.util.Comparator
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(Pair<String, Float> pair, Pair<String, Float> pair2) {
            float floatValue = pair.second.floatValue();
            float floatValue2 = pair2.second.floatValue();
            if (floatValue2 > floatValue) {
                return 1;
            }
            return floatValue > floatValue2 ? -1 : 0;
        }
    };

    /* compiled from: PerformanceTracker.java */
    public interface a {
        void b(float f);
    }

    void setEnabled(boolean z) {
        this.enabled = z;
    }

    public void a(String str, float f) {
        if (this.enabled) {
            dl dlVar = this.gl.get(str);
            if (dlVar == null) {
                dlVar = new dl();
                this.gl.put(str, dlVar);
            }
            dlVar.g(f);
            if (str.equals("__container")) {
                Iterator<a> it = this.gk.iterator();
                while (it.hasNext()) {
                    it.next().b(f);
                }
            }
        }
    }

    public void a(a aVar) {
        this.gk.add(aVar);
    }

    public void b(a aVar) {
        this.gk.add(aVar);
    }

    public void bL() {
        this.gl.clear();
    }

    public void bM() {
        if (this.enabled) {
            List<Pair<String, Float>> bN = bN();
            Log.d(e.TAG, "Render times:");
            for (int i = 0; i < bN.size(); i++) {
                Pair<String, Float> pair = bN.get(i);
                Log.d(e.TAG, String.format("\t\t%30s:%.2f", pair.first, pair.second));
            }
        }
    }

    public List<Pair<String, Float>> bN() {
        if (!this.enabled) {
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList(this.gl.size());
        for (Map.Entry<String, dl> entry : this.gl.entrySet()) {
            arrayList.add(new Pair(entry.getKey(), Float.valueOf(entry.getValue().ea())));
        }
        Collections.sort(arrayList, this.gm);
        return arrayList;
    }
}
