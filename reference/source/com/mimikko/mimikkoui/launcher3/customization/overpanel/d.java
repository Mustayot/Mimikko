package com.mimikko.mimikkoui.launcher3.customization.overpanel;

import android.util.Log;
import android.util.Pair;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* compiled from: RecyclerItemManager.java */
/* loaded from: classes2.dex */
public class d {
    static final boolean DEBUG = true;
    static final String TAG = "RecyclerItemManager";
    int crs = 10;
    int crt = 2;
    LinkedList<ViewGroup> cru = new LinkedList<>();
    LinkedList<ViewGroup> crv = new LinkedList<>();
    Map<View, Boolean> crw = new HashMap();
    Map<View, Boolean> crx = new HashMap();
    a cry = null;

    /* compiled from: RecyclerItemManager.java */
    public interface a {
        View ajl();

        ViewGroup ajm();
    }

    public void lK(int i) {
        this.crs = i;
    }

    public void lL(int i) {
        this.crt = i;
    }

    public int alJ() {
        return this.cru.size();
    }

    public int alK() {
        return this.crw.size();
    }

    public int alL() {
        return this.crv.size() + alJ();
    }

    public int alM() {
        return this.crx.size() + alK();
    }

    public void a(a aVar) {
        this.cry = aVar;
    }

    public void p(ViewGroup viewGroup) {
        if (viewGroup == null) {
            Log.e(TAG, "recycle viewgroup is null");
            return;
        }
        int childCount = viewGroup.getChildCount();
        if (childCount == 0) {
            return;
        }
        ArrayList<View> arrayList = new ArrayList(childCount);
        for (int i = 0; i < childCount; i++) {
            arrayList.add(viewGroup.getChildAt(i));
        }
        if (this.crv.contains(viewGroup)) {
            this.crv.remove(viewGroup);
        }
        if (!this.cru.contains(viewGroup)) {
            this.cru.add(viewGroup);
        }
        for (View view : arrayList) {
            bp(view);
            viewGroup.removeView(view);
        }
    }

    public void bp(View view) {
        if (view == null) {
            Log.e(TAG, "recycle viewgroup is null");
            return;
        }
        if (this.crx.containsKey(view)) {
            this.crx.remove(view);
        }
        if (this.crw.containsKey(view)) {
            return;
        }
        this.crw.put(view, false);
    }

    public ViewGroup alN() {
        if (this.cry == null) {
            Log.e(TAG, "RecyclerItemManager does't have more free container");
            throw new IllegalArgumentException("RecyclerItemManager does't have more free container");
        }
        if (alL() <= this.crt) {
            ViewGroup ajm = this.cry.ajm();
            this.crv.add(ajm);
            return ajm;
        }
        ViewGroup pollFirst = this.cru.pollFirst();
        if (pollFirst != null) {
            return pollFirst;
        }
        ViewGroup ajm2 = this.cry.ajm();
        this.crv.add(ajm2);
        return ajm2;
    }

    public View alO() {
        if (this.cry == null) {
            Log.e(TAG, "RecyclerItemManager does't have more free items");
            throw new IllegalArgumentException("RecyclerItemManager does't have more free items");
        }
        if (alM() <= this.crs) {
            View ajl = this.cry.ajl();
            this.crx.put(ajl, false);
            return ajl;
        }
        Iterator<Map.Entry<View, Boolean>> it = this.crw.entrySet().iterator();
        if (it.hasNext()) {
            View key = it.next().getKey();
            it.remove();
            this.crx.put(key, false);
            return key;
        }
        View ajl2 = this.cry.ajl();
        this.crx.put(ajl2, false);
        return ajl2;
    }

    public void aM(List<ViewGroup> list) {
        clear();
        for (ViewGroup viewGroup : list) {
            this.crv.add(viewGroup);
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                this.crx.put(viewGroup.getChildAt(i), false);
            }
        }
    }

    public Pair<ViewGroup, List<View>> lM(int i) {
        ViewGroup alN = alN();
        if (alN == null) {
            Log.e(TAG, "Can't get available container");
            throw new IllegalArgumentException("Can't get available container");
        }
        ArrayList arrayList = new ArrayList(i);
        for (int i2 = 0; i2 < i; i2++) {
            View alO = alO();
            if (alO == null) {
                Log.e(TAG, "Can't get enough item!");
                throw new IllegalArgumentException("Can't get available container");
            }
            arrayList.add(alO);
        }
        return new Pair<>(alN, arrayList);
    }

    public void clear() {
        this.crw.clear();
        this.crx.clear();
        this.cru.clear();
        this.crv.clear();
    }
}
