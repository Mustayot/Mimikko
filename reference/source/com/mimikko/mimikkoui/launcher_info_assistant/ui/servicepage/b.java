package com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.SparseArray;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider;
import def.bgl;
import def.bgz;
import def.bhr;
import def.bjo;
import def.ec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

/* compiled from: ServiceCardManager.java */
/* loaded from: classes2.dex */
public class b {
    private static final String TAG = "ServiceCardManager";
    public static final String cwH = "sp_key_service_cards";
    public static final String cwI = "0-0, 1-0, 2-0, 2-1, 2-2, 2-3";

    @SuppressLint({"StaticFieldLeak"})
    private static volatile b cwJ;
    private boolean cwM;
    private Context mContext;
    private int mSpanCount;
    private final SparseArray<IServiceCardProvider> cwK = new SparseArray<>();
    private final List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> cwL = new ArrayList();
    private final List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> chM = new ArrayList();

    public static b eL(@NonNull Context context) {
        if (cwJ == null) {
            synchronized (b.class) {
                if (cwJ == null) {
                    cwJ = new b(context);
                }
            }
        }
        return cwJ;
    }

    private b(@NonNull Context context) {
        bhr.ix("ServiceCardManager#init");
        this.mContext = context.getApplicationContext();
        List<IServiceCardProvider> l = ec.l(IServiceCardProvider.class);
        this.mSpanCount = 1;
        for (IServiceCardProvider iServiceCardProvider : l) {
            bgl.d(TAG, "load provider=" + iServiceCardProvider);
            this.cwK.put(iServiceCardProvider.getType(), iServiceCardProvider);
            if (iServiceCardProvider.getSpanCount() > this.mSpanCount) {
                this.mSpanCount = iServiceCardProvider.getSpanCount();
            }
        }
        bhr.end("ServiceCardManager#init");
    }

    public void anC() {
        this.chM.clear();
        List<a> anD = anD();
        if (anD.isEmpty()) {
            this.chM.addAll(anF());
            return;
        }
        for (a aVar : anD) {
            com.mimikko.mimikkoui.launcher_info_assistent.providers.b a2 = a(aVar);
            if (a2 != null) {
                this.chM.add(a2);
            } else {
                bgl.e(TAG, "refreshModels: error cardType = " + aVar);
            }
        }
    }

    @Nullable
    private com.mimikko.mimikkoui.launcher_info_assistent.providers.b a(a aVar) {
        anF();
        for (com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar : this.cwL) {
            if (bVar.type == aVar.type && bVar.subType == aVar.subType) {
                return bVar;
            }
        }
        return null;
    }

    private SharedPreferences ZE() {
        return bjo.gI(this.mContext);
    }

    @NonNull
    private List<a> anD() {
        String string = ZE().getString(cwH, cwI);
        if (TextUtils.isEmpty(string)) {
            return Collections.emptyList();
        }
        String[] split = string.split(a.cwO);
        ArrayList arrayList = new ArrayList(split.length);
        for (String str : split) {
            a gJ = a.gJ(str);
            if (gJ != null) {
                arrayList.add(gJ);
            }
        }
        return arrayList;
    }

    private void bb(@NonNull List<a> list) {
        ArrayList arrayList = new ArrayList();
        Iterator<a> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().gh());
        }
        ZE().edit().putString(cwH, TextUtils.join(a.cwO, arrayList)).apply();
    }

    public void bc(@NonNull List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> list) {
        if (bgz.d(list, this.chM)) {
            bgl.d(TAG, "updateCardModels: same card models");
            return;
        }
        ArrayList arrayList = new ArrayList(list.size());
        Iterator<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(new a(it.next()));
        }
        this.cwM = true;
        this.chM.clear();
        this.chM.addAll(list);
        bb(arrayList);
    }

    public IServiceCardProvider lY(int i) {
        IServiceCardProvider iServiceCardProvider = this.cwK.get(i);
        if (iServiceCardProvider != null) {
            return iServiceCardProvider;
        }
        throw new NullPointerException("ICardProvider is null , type=" + i);
    }

    public List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> anE() {
        if (this.chM.isEmpty()) {
            anC();
        }
        return this.chM;
    }

    public List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> anF() {
        if (!this.cwL.isEmpty()) {
            return this.cwL;
        }
        int size = this.cwK.size();
        for (int i = 0; i < size; i++) {
            IServiceCardProvider valueAt = this.cwK.valueAt(i);
            for (com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar : valueAt.eg(this.mContext)) {
                if (bVar.type == valueAt.getType()) {
                    this.cwL.add(bVar);
                } else {
                    throw new IllegalStateException("getAllCardModels CardMode.type=" + bVar.type + " is not equal IServiceCardProvider.getType=" + valueAt.getType());
                }
            }
        }
        final List asList = Arrays.asList(0, 1, 2);
        Collections.sort(this.cwL, new Comparator() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.servicepage.-$$Lambda$b$x9oJZAas0SVfEglmHi5M1W0_feA
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int a2;
                a2 = b.a(asList, (com.mimikko.mimikkoui.launcher_info_assistent.providers.b) obj, (com.mimikko.mimikkoui.launcher_info_assistent.providers.b) obj2);
                return a2;
            }
        });
        bgl.d(TAG, "getAllCardModels: " + this.cwL);
        return this.cwL;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int a(List list, com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar, com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar2) {
        return list.indexOf(Integer.valueOf(bVar.type)) - list.indexOf(Integer.valueOf(bVar2.type));
    }

    public int getSpanCount() {
        return this.mSpanCount;
    }

    public boolean anG() {
        return this.cwM;
    }

    public void anH() {
        this.cwM = false;
    }

    public void ahi() {
        int size = this.cwK.size();
        for (int i = 0; i < size; i++) {
            this.cwK.valueAt(i).ahi();
        }
    }

    public void anI() {
        int size = this.cwK.size();
        for (int i = 0; i < size; i++) {
            this.cwK.valueAt(i).dispatchDestroy();
        }
    }

    /* compiled from: ServiceCardManager.java */
    static class a {
        private static String cwN = "-";
        private static String cwO = ",";
        final int aVL;
        final int subType;
        final int type;

        public a(int i, int i2) {
            this.type = i;
            this.subType = i2;
            this.aVL = Objects.hash(Integer.valueOf(i), Integer.valueOf(i2));
        }

        public a(com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar) {
            this.type = bVar.type;
            this.subType = bVar.subType;
            this.aVL = Objects.hash(Integer.valueOf(this.type), Integer.valueOf(this.subType));
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            a aVar = (a) obj;
            return this.type == aVar.type && this.subType == aVar.subType;
        }

        public int hashCode() {
            return this.aVL;
        }

        public String gh() {
            return this.type + cwN + this.subType;
        }

        public static a gJ(String str) {
            if (TextUtils.isEmpty(str)) {
                return null;
            }
            String[] split = str.split(cwN);
            if (split.length != 2) {
                return null;
            }
            return new a(Integer.parseInt(split[0].trim()), Integer.parseInt(split[1].trim()));
        }

        public String toString() {
            return "CardType{type=" + this.type + ", subType=" + this.subType + ", hash=" + this.aVL + '}';
        }
    }
}
