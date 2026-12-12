package com.mimikko.servant.utils;

import android.content.Context;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import com.mimikko.common.App;
import com.mimikko.common.config.enums.Language;
import com.mimikko.servant.beans.ServantLocalInfo;
import def.bep;
import def.yt;
import def.yw;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* compiled from: ServantStatusMaster.java */
/* loaded from: classes2.dex */
public class f {
    private static volatile f dkt;
    private yw bZg;
    private yt<Boolean> dkA;
    private yt<Boolean> dkB;
    private yt<Boolean> dkC;
    private yt<Boolean> dkD;
    private yt<Boolean> dkE;
    private yt<Boolean> dkF;
    private yt<Boolean> dkG;
    private yt<Boolean> dkH;
    private yt<Integer> dkI;
    private yt<Integer> dkJ;
    private yt<Language> dkK;
    private yt<String> dkL;
    private yt<String> dkM;
    private yt<String> dkN;
    private yt<String> dkO;
    private yt<String> dkP;
    private yt<String> dkQ;
    private yt<Set<String>> dkR;
    private yt<String> dkS;
    private yt<Float> dkT;
    private yt<Boolean> dku;
    private yt<Boolean> dkv;
    private yt<Boolean> dkw;
    private yt<Boolean> dkx;
    private yt<Boolean> dky;
    private yt<Boolean> dkz;

    public static f ayX() {
        if (dkt == null) {
            synchronized (f.class) {
                if (dkt == null) {
                    dkt = new f(App.WY());
                }
            }
        }
        return dkt;
    }

    private f(Context context) {
        this.bZg = yw.b(com.mimikko.mimikkoui.servant_library.utils.b.fw(context));
        b(this.bZg);
        c(this.bZg);
    }

    private void b(yw ywVar) {
        this.dkA = ywVar.a(bep.cNP, Boolean.valueOf(jS(bep.cNP)));
        Boolean bool = ywVar.a(bep.cNV, (Boolean) false).get();
        this.dkv = ywVar.bZ(bep.cND);
        if (!this.dkv.GI()) {
            this.dkv.set(Boolean.valueOf(bool == null || !bool.booleanValue()));
        }
        Boolean bool2 = ywVar.a(bep.cNW, (Boolean) false).get();
        this.dkw = ywVar.bZ(bep.cNE);
        if (!this.dkw.GI()) {
            this.dkw.set(Boolean.valueOf(bool2 == null || !bool2.booleanValue()));
        }
        Boolean bool3 = ywVar.a(bep.cNX, (Boolean) false).get();
        this.dkx = ywVar.a(bep.cNF, Boolean.valueOf(jS(bep.cNF)));
        if (!this.dkx.GI()) {
            this.dkx.set(Boolean.valueOf(bool3 == null || !bool3.booleanValue()));
        }
        this.dky = ywVar.a(bep.cNG, Boolean.valueOf(jS(bep.cNG)));
        if (!this.dky.GI()) {
            this.dky.set(false);
        }
        Boolean bool4 = ywVar.a(bep.cNZ, (Boolean) false).get();
        this.dkz = ywVar.a(bep.cNM, Boolean.valueOf(jS(bep.cNM)));
        if (!this.dkz.GI()) {
            this.dkz.set(Boolean.valueOf(bool4 == null || !bool4.booleanValue()));
        }
        this.dkD = ywVar.a(bep.cNH, Boolean.valueOf(jS(bep.cNH)));
        this.dkE = ywVar.a(bep.cNI, Boolean.valueOf(jS(bep.cNI)));
        this.dkF = ywVar.a(bep.cNJ, Boolean.valueOf(jS(bep.cNJ)));
        this.dkG = ywVar.a(bep.cNK, Boolean.valueOf(jS(bep.cNK)));
        this.dkH = ywVar.a(bep.cNL, Boolean.valueOf(jS(bep.cNL)));
        this.dkI = ywVar.b(bep.cNT, (Integer) 59);
        this.dkR = ywVar.ce(bep.cNN);
    }

    private void c(yw ywVar) {
        this.dku = ywVar.a(bep.cNO, Boolean.valueOf(jS(bep.cNO)));
        this.dkB = ywVar.a(bep.cNQ, Boolean.valueOf(jS(bep.cNQ)));
        this.dkC = ywVar.a(bep.cNR, Boolean.valueOf(jS(bep.cNR)));
        this.dkL = ywVar.B(bep.cNu, g.dkV);
        this.dkM = ywVar.B(bep.cNv, g.dkX);
        this.dkN = ywVar.B(bep.cNw, g.dkW);
        this.dkO = ywVar.B(bep.cNx, g.dkY);
        this.dkJ = ywVar.b("key_servant_level", (Integer) 1);
        this.dkK = ywVar.a(bep.cNt, (String) Language.CHINESE, (Class<String>) Language.class);
        this.dkP = ywVar.B(bep.cNe, bep.cNf);
        this.dkQ = ywVar.B("key_servant_all_inited", "");
        this.dkS = ywVar.B(bep.cNy, g.dkU);
        this.dkT = ywVar.a(bep.cNS, Float.valueOf(1.5f));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static boolean jS(@NonNull String str) {
        char c;
        switch (str.hashCode()) {
            case -1877111433:
                if (str.equals(bep.cNJ)) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 198184587:
                if (str.equals(bep.cNQ)) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case 212012485:
                if (str.equals(bep.cNT)) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case 286162820:
                if (str.equals(bep.cNM)) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 506352567:
                if (str.equals(bep.cNH)) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 904094055:
                if (str.equals(bep.cNP)) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 948621271:
                if (str.equals(bep.cNL)) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 1014929745:
                if (str.equals(bep.cNO)) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case 1216325336:
                if (str.equals(bep.cNR)) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 1289564952:
                if (str.equals(bep.cNK)) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 1357232755:
                if (str.equals(bep.cNG)) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 1411450915:
                if (str.equals(bep.cNV)) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 1542628934:
                if (str.equals(bep.cNF)) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 2145510869:
                if (str.equals(bep.cNI)) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                return false;
            case 1:
                return false;
            case 2:
                return true;
            case 3:
                return false;
            case 4:
                return true;
            case 5:
                return true;
            case 6:
                return true;
            case 7:
                return true;
            case '\b':
                return true;
            case '\t':
                return true;
            case '\n':
                return true;
            case 11:
                return true;
            case '\f':
                return true;
            case '\r':
                return false;
            default:
                throw new IllegalArgumentException("ServantStatusMaster getDefaultBooleanValue, key=" + str);
        }
    }

    public boolean isEnable() {
        Boolean bool = this.dku.get();
        if (bool == null) {
            return true;
        }
        return bool.booleanValue();
    }

    public void setEnable(boolean z) {
        this.dku.set(Boolean.valueOf(z));
    }

    public boolean ayY() {
        Boolean bool = this.dkv.get();
        return (bool == null || bool.booleanValue()) ? false : true;
    }

    public boolean ayZ() {
        Boolean bool = this.dkw.get();
        return ayY() || !(bool == null || bool.booleanValue());
    }

    public boolean aza() {
        Boolean bool = this.dkE.get();
        return ayY() || !(bool == null || bool.booleanValue());
    }

    public boolean azb() {
        Boolean bool = this.dky.get();
        return ayY() || !(bool == null || bool.booleanValue());
    }

    public boolean isAppSilent() {
        Boolean bool = this.dkz.get();
        return ayY() || !(bool == null || bool.booleanValue());
    }

    public boolean isMute() {
        Boolean bool = this.dkA.get();
        if (bool == null) {
            return false;
        }
        return bool.booleanValue();
    }

    public void setMute(boolean z) {
        this.dkA.set(Boolean.valueOf(z));
    }

    public boolean isTouchable() {
        Boolean bool = this.dkB.get();
        if (bool == null) {
            return true;
        }
        return bool.booleanValue();
    }

    public void setTouchable(boolean z) {
        this.dkB.set(Boolean.valueOf(z));
    }

    public boolean isLocked() {
        Boolean bool = this.dkC.get();
        if (bool == null) {
            return false;
        }
        return bool.booleanValue();
    }

    public void setLocked(boolean z) {
        this.dkC.set(Boolean.valueOf(z));
    }

    public int getServantLevel() {
        Integer num = this.dkJ.get();
        if (num == null) {
            return 1;
        }
        return num.intValue();
    }

    public void setServantLevel(int i) {
        this.dkJ.set(Integer.valueOf(i));
    }

    public Language azc() {
        return this.dkK.get();
    }

    public void b(Language language) {
        this.dkK.set(language);
    }

    public String getAppearanceId() {
        return this.dkL.get();
    }

    public void setAppearanceId(String str) {
        this.dkL.set(str);
    }

    public String getColorId() {
        return this.dkN.get();
    }

    public void setColorId(String str) {
        this.dkN.set(str);
    }

    public String getAppearanceName() {
        return this.dkM.get();
    }

    public void setAppearanceName(String str) {
        this.dkM.set(str);
    }

    public String getColorName() {
        return this.dkO.get();
    }

    public void setColorName(String str) {
        this.dkO.set(str);
    }

    public String getServantId() {
        return this.dkP.get();
    }

    public void setServantId(String str) {
        this.dkP.set(str);
    }

    public void jT(String str) {
        this.dkS.set(str);
    }

    public String azd() {
        return this.dkS.get();
    }

    public List<String> aze() {
        String str = this.dkQ.get();
        List<String> k = TextUtils.isEmpty(str) ? null : com.mimikko.common.utils.g.k(str, String.class);
        if (k == null) {
            k = new ArrayList<>();
        }
        if (!k.contains(bep.cNf)) {
            k.add(bep.cNf);
        }
        return k;
    }

    public void jU(String str) {
        List<String> aze = aze();
        if (aze == null) {
            aze = new ArrayList<>();
        }
        if (aze.contains(str)) {
            return;
        }
        aze.add(str);
        this.dkQ.set(com.mimikko.common.utils.g.W(aze));
    }

    public void fh(boolean z) {
        this.dkG.set(Boolean.valueOf(z));
    }

    public boolean azf() {
        return this.dkG.get().booleanValue();
    }

    public void fi(boolean z) {
        this.dkH.set(Boolean.valueOf(z));
    }

    public boolean azg() {
        return this.dkH.get().booleanValue();
    }

    public void bt(float f) {
        this.dkT.set(Float.valueOf(f));
    }

    public float azh() {
        return this.dkT.get().floatValue();
    }

    public boolean azi() {
        return this.dky.get().booleanValue();
    }

    public boolean azj() {
        return this.dkx.get().booleanValue();
    }

    public void fj(boolean z) {
        this.dkx.set(Boolean.valueOf(z));
    }

    public boolean azk() {
        return this.dkz.get().booleanValue();
    }

    public yw azl() {
        return this.bZg;
    }

    public ServantLocalInfo jV(@NonNull String str) {
        Set<String> set = this.dkR.get();
        if (set == null) {
            return null;
        }
        for (String str2 : set) {
            if (!TextUtils.isEmpty(str2)) {
                ServantLocalInfo servantLocalInfo = (ServantLocalInfo) new com.google.gson.e().e(str2, ServantLocalInfo.class);
                if (TextUtils.equals(servantLocalInfo.getId(), str)) {
                    return servantLocalInfo;
                }
            }
        }
        return null;
    }

    public boolean jW(@NonNull String str) {
        Set<String> set = this.dkR.get();
        if (set == null) {
            return false;
        }
        Iterator<String> it = set.iterator();
        while (it.hasNext()) {
            String next = it.next();
            if (!TextUtils.isEmpty(next) && TextUtils.equals(((ServantLocalInfo) new com.google.gson.e().e(next, ServantLocalInfo.class)).getId(), str)) {
                it.remove();
                return true;
            }
        }
        return false;
    }

    public void a(@NonNull ServantLocalInfo servantLocalInfo) {
        HashSet hashSet;
        Set<String> set = this.dkR.get();
        if (set == null) {
            hashSet = new HashSet();
        } else {
            hashSet = new HashSet(set);
        }
        Iterator it = hashSet.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            if (!TextUtils.isEmpty(str)) {
                if (TextUtils.equals(servantLocalInfo.getId(), ((ServantLocalInfo) new com.google.gson.e().e(str, ServantLocalInfo.class)).getId())) {
                    it.remove();
                }
            }
        }
        hashSet.add(new com.google.gson.e().W(servantLocalInfo));
        this.dkR.set(hashSet);
    }

    public void azm() {
        this.dkR.delete();
    }

    private int azn() {
        Integer num = this.dkI.get();
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public boolean oO(int i) {
        return (i & azn()) != 0;
    }

    public void u(int i, boolean z) {
        int azn = azn();
        this.dkI.set(Integer.valueOf(z ? i | azn : (i ^ (-1)) & azn));
    }
}
