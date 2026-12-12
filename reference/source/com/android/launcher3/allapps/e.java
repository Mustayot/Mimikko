package com.android.launcher3.allapps;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.RecyclerView;
import com.android.launcher3.Launcher;
import com.android.launcher3.discovery.AppDiscoveryUpdateState;
import com.android.launcher3.util.l;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;

/* compiled from: AlphabeticalAppsList.java */
/* loaded from: classes.dex */
public class e {
    private static final boolean DEBUG = false;
    private static final boolean PW = false;
    protected static final int PY = 0;
    protected static final int PZ = 1;
    public static final String TAG = "MimikkoSectionAlphabeticalAppsList";
    protected int Od;
    protected int Oe;
    private AppDiscoveryUpdateState Qb;
    private ArrayList<com.android.launcher3.util.b> Qk;
    private com.android.launcher3.compat.a Qm;
    private f Qn;
    protected int Qo;
    protected RecyclerView.Adapter mAdapter;
    private final Launcher pD;
    protected final int Qa = 1;
    protected final List<com.android.launcher3.e> Qc = new ArrayList();
    protected final HashMap<com.android.launcher3.util.b, com.android.launcher3.e> Qd = new HashMap<>();
    protected final List<com.android.launcher3.e> Qe = new ArrayList();
    protected final ArrayList<a> Qf = new ArrayList<>();
    protected final List<b> Qg = new ArrayList();
    protected final List<com.android.launcher3.util.c<com.android.launcher3.e>> Qh = new ArrayList();
    protected final List<com.android.launcher3.e> Qi = new ArrayList();
    protected final List<com.android.launcher3.discovery.a> Qj = new ArrayList();
    private HashMap<CharSequence, String> Ql = new HashMap<>();

    /* compiled from: AlphabeticalAppsList.java */
    public static class b {
        public String Qr;
        public a Qw;
        public float Qx;

        public b(String str) {
            this.Qr = str;
        }
    }

    /* compiled from: AlphabeticalAppsList.java */
    public static class a {
        public int Qq;
        public int Qs;
        public int Qt;
        public int position;
        public String Qr = null;
        public com.android.launcher3.e Qu = null;
        public int Qv = -1;

        public static a a(int i, String str, com.android.launcher3.e eVar, int i2) {
            a b = b(i, str, eVar, i2);
            b.Qq = 4;
            return b;
        }

        public static a b(int i, String str, com.android.launcher3.e eVar, int i2) {
            a aVar = new a();
            aVar.Qq = 2;
            aVar.position = i;
            aVar.Qr = str;
            aVar.Qu = eVar;
            aVar.Qv = i2;
            return aVar;
        }

        public static a c(int i, String str, com.android.launcher3.e eVar, int i2) {
            a aVar = new a();
            aVar.Qq = 256;
            aVar.position = i;
            aVar.Qr = str;
            aVar.Qu = eVar;
            aVar.Qv = i2;
            return aVar;
        }

        public static a aN(int i) {
            a aVar = new a();
            aVar.Qq = 8;
            aVar.position = i;
            return aVar;
        }

        public static a aO(int i) {
            a aVar = new a();
            aVar.Qq = 64;
            aVar.position = i;
            return aVar;
        }

        public static a aP(int i) {
            a aVar = new a();
            aVar.Qq = 32;
            aVar.position = i;
            return aVar;
        }

        public static a aQ(int i) {
            a aVar = new a();
            aVar.Qq = 128;
            aVar.position = i;
            return aVar;
        }

        public static a aR(int i) {
            a aVar = new a();
            aVar.Qq = 16;
            aVar.position = i;
            return aVar;
        }
    }

    public e(Context context) {
        this.pD = Launcher.S(context);
        this.Qm = new com.android.launcher3.compat.a(context);
        this.Qn = new f(context);
    }

    public void A(int i, int i2) {
        this.Od = i;
        this.Oe = i2;
        on();
    }

    public void g(AllAppsGridAdapter allAppsGridAdapter) {
        this.mAdapter = allAppsGridAdapter;
    }

    public List<com.android.launcher3.e> od() {
        return this.Qc;
    }

    public List<com.android.launcher3.e> kW() {
        return this.Qi;
    }

    public List<b> oe() {
        return this.Qg;
    }

    public List<a> of() {
        return this.Qf;
    }

    public int og() {
        return this.Qo;
    }

    public int oh() {
        return this.Qe.size();
    }

    public boolean oi() {
        return this.Qk != null;
    }

    public boolean oj() {
        return this.Qk != null && this.Qe.isEmpty();
    }

    public boolean ok() {
        return oj() && !or() && this.Qj.isEmpty();
    }

    public boolean j(ArrayList<com.android.launcher3.util.b> arrayList) {
        boolean z = false;
        if (this.Qk == arrayList) {
            return false;
        }
        if (this.Qk != null && this.Qk.equals(arrayList)) {
            z = true;
        }
        this.Qk = arrayList;
        on();
        return !z;
    }

    public void a(@Nullable com.android.launcher3.discovery.b bVar, @NonNull AppDiscoveryUpdateState appDiscoveryUpdateState) {
        this.Qb = appDiscoveryUpdateState;
        switch (appDiscoveryUpdateState) {
            case START:
                this.Qj.clear();
                break;
            case UPDATE:
                this.Qj.add(new com.android.launcher3.discovery.a(bVar));
                break;
        }
        on();
    }

    private List<com.android.launcher3.e> m(List<com.android.launcher3.util.c<com.android.launcher3.e>> list) {
        if (this.Qd.isEmpty()) {
            return Collections.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        Iterator<com.android.launcher3.util.c<com.android.launcher3.e>> it = list.iterator();
        while (it.hasNext()) {
            com.android.launcher3.e g = it.next().g(this.Qd);
            if (g != null) {
                arrayList.add(g);
            }
            if (arrayList.size() == this.Oe) {
                break;
            }
        }
        return arrayList;
    }

    public void setPredictedApps(List<com.android.launcher3.util.c<com.android.launcher3.e>> list) {
        this.Qh.clear();
        this.Qh.addAll(list);
        List<com.android.launcher3.e> m = m(list);
        if (m.equals(this.Qi)) {
            return;
        }
        if (m.size() == this.Qi.size()) {
            n(m);
        } else {
            ol();
        }
    }

    private void n(List<com.android.launcher3.e> list) {
        this.Qi.clear();
        this.Qi.addAll(list);
        int size = list.size();
        for (int i = 0; i < size; i++) {
            com.android.launcher3.e eVar = list.get(i);
            a a2 = a.a(i, "", eVar, i);
            a2.Qt = i;
            this.Qf.set(i, a2);
            this.Qe.set(i, eVar);
            this.mAdapter.notifyItemChanged(i);
        }
    }

    public void setApps(List<com.android.launcher3.e> list) {
        this.Qd.clear();
        k(list);
    }

    public void k(List<com.android.launcher3.e> list) {
        for (com.android.launcher3.e eVar : list) {
            this.Qd.put(eVar.gJ(), eVar);
        }
        ol();
    }

    public void l(List<com.android.launcher3.e> list) {
        Iterator<com.android.launcher3.e> it = list.iterator();
        while (it.hasNext()) {
            this.Qd.remove(it.next().gJ());
        }
        ol();
    }

    protected void ol() {
        this.Qc.clear();
        this.Qc.addAll(this.Qd.values());
        Collections.sort(this.Qc, this.Qn);
        boolean om = om();
        if (om) {
            TreeMap treeMap = new TreeMap(new l());
            for (com.android.launcher3.e eVar : this.Qc) {
                String a2 = a(eVar.title, om);
                ArrayList arrayList = (ArrayList) treeMap.get(a2);
                if (arrayList == null) {
                    arrayList = new ArrayList();
                    treeMap.put(a2, arrayList);
                }
                arrayList.add(eVar);
            }
            this.Qc.clear();
            Iterator it = treeMap.entrySet().iterator();
            while (it.hasNext()) {
                this.Qc.addAll((Collection) ((Map.Entry) it.next()).getValue());
            }
        } else {
            Iterator<com.android.launcher3.e> it2 = this.Qc.iterator();
            while (it2.hasNext()) {
                a(it2.next().title, om);
            }
        }
        on();
    }

    protected boolean om() {
        Locale locale = this.pD.getResources().getConfiguration().locale;
        return locale.equals(Locale.SIMPLIFIED_CHINESE) || locale.getCountry() == Locale.SIMPLIFIED_CHINESE.getCountry() || locale.getCountry().toUpperCase().contains("HK") || locale.getCountry().toUpperCase().contains("TW") || locale.getCountry().toUpperCase().contains("MO");
    }

    protected void on() {
        op();
        oo();
    }

    protected void oo() {
        if (this.mAdapter != null) {
            this.mAdapter.notifyDataSetChanged();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0098  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void op() {
        b bVar;
        int i;
        this.Qe.clear();
        this.Qg.clear();
        this.Qf.clear();
        this.Qi.clear();
        int i2 = 0;
        Object obj = null;
        if (this.Qh != null && !this.Qh.isEmpty() && !oi()) {
            this.Qi.addAll(m(this.Qh));
            if (!this.Qi.isEmpty()) {
                bVar = new b("");
                this.Qg.add(bVar);
                i = 0;
                for (com.android.launcher3.e eVar : this.Qi) {
                    int i3 = i2 + 1;
                    int i4 = i + 1;
                    a a2 = a.a(i2, "", eVar, i);
                    if (bVar.Qw == null) {
                        bVar.Qw = a2;
                    }
                    this.Qf.add(a2);
                    this.Qe.add(eVar);
                    i2 = i3;
                    i = i4;
                }
                this.Qf.add(a.aO(i2));
                i2++;
                boolean om = om();
                for (com.android.launcher3.e eVar2 : os()) {
                    String a3 = a(eVar2.title, om);
                    if (!a3.equals(obj)) {
                        bVar = new b(a3);
                        this.Qg.add(bVar);
                        obj = a3;
                    }
                    int i5 = i2 + 1;
                    int i6 = i + 1;
                    a b2 = a.b(i2, a3, eVar2, i);
                    if (bVar.Qw == null) {
                        bVar.Qw = b2;
                    }
                    this.Qf.add(b2);
                    this.Qe.add(eVar2);
                    i2 = i5;
                    i = i6;
                }
                B(i2, i);
                oq();
            }
        }
        bVar = null;
        i = 0;
        boolean om2 = om();
        while (r5.hasNext()) {
        }
        B(i2, i);
        oq();
    }

    protected void B(int i, int i2) {
        int i3;
        if (oi()) {
            if (or() || this.Qj.size() > 0) {
                int i4 = i + 1;
                this.Qf.add(a.aQ(i));
                for (int i5 = 0; i5 < this.Qj.size(); i5++) {
                    com.android.launcher3.discovery.a aVar = this.Qj.get(i5);
                    if (!aVar.TQ) {
                        int i6 = i2 + 1;
                        this.Qf.add(a.c(i4, "", aVar, i2));
                        i4++;
                        i2 = i6;
                    }
                }
                if (or()) {
                    return;
                }
                this.Qf.add(a.aR(i4));
                return;
            }
            if (oj()) {
                i3 = i + 1;
                this.Qf.add(a.aN(i));
            } else {
                i3 = i + 1;
                this.Qf.add(a.aP(i));
            }
            this.Qf.add(a.aR(i3));
        }
    }

    protected void oq() {
        if (this.Od != 0) {
            int i = -1;
            Iterator<a> it = this.Qf.iterator();
            int i2 = 0;
            int i3 = 0;
            while (it.hasNext()) {
                a next = it.next();
                next.Qs = 0;
                if (AllAppsGridAdapter.aI(next.Qq)) {
                    i2 = 0;
                } else if (AllAppsGridAdapter.aJ(next.Qq)) {
                    if (i2 % this.Od == 0) {
                        i++;
                        i3 = 0;
                    }
                    next.Qs = i;
                    next.Qt = i3;
                    i2++;
                    i3++;
                }
            }
            this.Qo = i + 1;
            switch (1) {
                case 0:
                    float f = 1.0f / this.Qo;
                    for (b bVar : this.Qg) {
                        if (!AllAppsGridAdapter.aJ(bVar.Qw.Qq)) {
                            bVar.Qx = 0.0f;
                        } else {
                            bVar.Qx = (r4.Qs * f) + (r4.Qt * (f / this.Od));
                        }
                    }
                    break;
                case 1:
                    float size = 1.0f / this.Qg.size();
                    float f2 = 0.0f;
                    for (b bVar2 : this.Qg) {
                        if (!AllAppsGridAdapter.aJ(bVar2.Qw.Qq)) {
                            bVar2.Qx = 0.0f;
                        } else {
                            bVar2.Qx = f2;
                            f2 += size;
                        }
                    }
                    break;
            }
        }
    }

    public boolean or() {
        return this.Qb == AppDiscoveryUpdateState.START || this.Qb == AppDiscoveryUpdateState.UPDATE;
    }

    private List<com.android.launcher3.e> os() {
        if (this.Qk == null) {
            return this.Qc;
        }
        ArrayList arrayList = new ArrayList();
        Iterator<com.android.launcher3.util.b> it = this.Qk.iterator();
        while (it.hasNext()) {
            com.android.launcher3.e eVar = this.Qd.get(it.next());
            if (eVar != null) {
                arrayList.add(eVar);
            }
        }
        if (this.Qj.size() > 0) {
            for (int i = 0; i < this.Qj.size(); i++) {
                com.android.launcher3.discovery.a aVar = this.Qj.get(i);
                if (aVar.TQ) {
                    arrayList.add(aVar);
                }
            }
            Collections.sort(arrayList, this.Qn);
        }
        return arrayList;
    }

    public com.android.launcher3.e a(com.android.launcher3.util.c<com.android.launcher3.e> cVar) {
        return cVar.g(this.Qd);
    }

    private String a(CharSequence charSequence, boolean z) {
        String str = this.Ql.get(charSequence);
        if (str != null) {
            return str;
        }
        String b2 = this.Qm.b(charSequence, z);
        this.Ql.put(charSequence, b2);
        return b2;
    }
}
