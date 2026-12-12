/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axb
 * 原始类名 : HomeWifiPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.ContentObserver;
import android.location.LocationManager;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiConfiguration;
import android.net.wifi.WifiManager;
import android.provider.Settings;
import android.text.TextUtils;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HomeWifiBean;
import com.mimikko.mimikkoui.feature_launcher_settings.service.HomeWifiService;
import def.HomeWifiContract;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/* compiled from: HomeWifiPresenter.java */
/* loaded from: classes3.dex */
public class HomeWifiPresenter extends BasePresenter<awx.b> implements HomeWifiContract.a {
    public static final int caJ = 100;
    public static final int caK = 200;
    public static final int caL = 300;
    public static final int caM = 400;
    private String caN;
    private List<HomeWifiBean> caO = new ArrayList();
    private HomeWifiBean caP;
    private WifiManager caQ;
    private ContentObserver caR;
    private LocationManager mLocationManager;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(ScanResult scanResult) {
        return scanResult == null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(WifiConfiguration wifiConfiguration) {
        return wifiConfiguration == null;
    }

    @Override // def.awx.a
    public void adV() {
        this.caN = HomeWifiService.getCurrentHomeWifi(((awx.b) this.cWJ).getContext());
        aed();
        this.caQ = (WifiManager) ((awx.b) this.cWJ).getContext().getApplicationContext().getSystemService("wifi");
        if (this.caQ == null) {
            return;
        }
        if (!this.caQ.isWifiEnabled()) {
            this.caQ.setWifiEnabled(true);
        }
        ((awx.b) this.cWJ).adX();
        ((awx.b) this.cWJ).adY();
        this.caQ.startScan();
        ((awx.b) this.cWJ).getContext().getContentResolver().registerContentObserver(Settings.Secure.getUriFor("location_providers_allowed"), false, this.caR);
    }

    @Override // def.awx.a
    public void adU() {
        final ArrayList arrayList = new ArrayList();
        ib.d(this.caQ.getConfiguredNetworks()).e(new Predicate() { // from class: def.-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = axb.a((WifiConfiguration) obj);
                return a;
            }
        }).f(new Consumer() { // from class: def.-$$Lambda$axb$YigTyIF4QOF-GE1u0N1_ltqsndg
            @Override // def.ij
            public final void accept(Object obj) {
                axb.a(arrayList, (WifiConfiguration) obj);
            }
        });
        final ArrayList arrayList2 = new ArrayList();
        ib.d(this.caQ.getScanResults()).e(new Predicate() { // from class: def.-$$Lambda$axb$V0i57vW__pyXeRnx9412lA9a_TE
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean a;
                a = axb.a((ScanResult) obj);
                return a;
            }
        }).f(new Consumer() { // from class: def.-$$Lambda$axb$zx0xgzFqB1QT_2heajNsrzQzJwQ
            @Override // def.ij
            public final void accept(Object obj) {
                axb.a(arrayList2, (ScanResult) obj);
            }
        });
        if (arrayList.size() == 0 && arrayList2.size() == 0 && !aef()) {
            ((awx.b) this.cWJ).aea();
        } else {
            c(arrayList, arrayList2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(List list, WifiConfiguration wifiConfiguration) {
        if (wifiConfiguration == null || TextUtils.isEmpty(wifiConfiguration.SSID)) {
            return;
        }
        list.add(new HomeWifiBean(wifiConfiguration.SSID.trim().substring(1, wifiConfiguration.SSID.length() - 1), 400, false));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(List list, ScanResult scanResult) {
        if (scanResult == null || TextUtils.isEmpty(scanResult.SSID)) {
            return;
        }
        list.add(new HomeWifiBean(scanResult.SSID.trim(), scanResult.level, false));
    }

    @Override // def.awx.a
    public void kp(int i) {
        if (this.caO != null || i <= this.caO.size()) {
            for (int i2 = 0; i2 < this.caO.size(); i2++) {
                HomeWifiBean homeWifiBean = this.caO.get(i2);
                if (i == i2) {
                    this.caP = homeWifiBean;
                    this.caP.SetSeleted(true);
                } else {
                    homeWifiBean.SetSeleted(false);
                }
            }
            ((awx.b) this.cWJ).adZ();
        }
    }

    @Override // def.awx.a
    public void adW() {
        HomeWifiService.setCurrentHomeWifi(((awx.b) this.cWJ).getContext(), this.caP == null ? ((awx.b) this.cWJ).getContext().getString(b.m.wifi_not_set) : this.caP.getWifiSSID());
        ((awx.b) this.cWJ).aeb();
    }

    @Override // def.big, def.bih
    public void onDestroy() {
        if (this.cWJ != 0) {
            ((awx.b) this.cWJ).getContext().getContentResolver().unregisterContentObserver(this.caR);
        }
        super.onDestroy();
    }

    private void c(List<HomeWifiBean> list, List<HomeWifiBean> list2) {
        list2.addAll(list);
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        for (HomeWifiBean homeWifiBean : list2) {
            if (hashSet.add(homeWifiBean)) {
                arrayList.add(homeWifiBean);
            }
        }
        an(arrayList);
    }

    private void an(List<HomeWifiBean> list) {
        int i;
        this.caO.clear();
        this.caO.add(new HomeWifiBean(((awx.b) this.cWJ).getContext().getString(b.m.wifi_not_set), 400, true));
        for (HomeWifiBean homeWifiBean : list) {
            if (homeWifiBean.getWifiRssi() <= 0 && homeWifiBean.getWifiRssi() >= -50) {
                i = 100;
            } else if (homeWifiBean.getWifiRssi() >= -50 || homeWifiBean.getWifiRssi() < -70) {
                i = homeWifiBean.getWifiRssi() < -70 ? 300 : 400;
            } else {
                i = 200;
            }
            HomeWifiBean homeWifiBean2 = new HomeWifiBean();
            homeWifiBean2.setWifiRssi(i);
            homeWifiBean2.setWifiSSID(homeWifiBean.getWifiSSID());
            homeWifiBean2.SetSeleted(false);
            if (!TextUtils.isEmpty(this.caN) && homeWifiBean.getWifiSSID().endsWith(this.caN)) {
                homeWifiBean2.SetSeleted(true);
                this.caP = homeWifiBean2;
                this.caO.get(0).SetSeleted(false);
            }
            this.caO.add(homeWifiBean2);
        }
        ((awx.b) this.cWJ).am(this.caO);
    }

    private void aed() {
        this.mLocationManager = (LocationManager) ((awx.b) this.cWJ).getContext().getApplicationContext().getSystemService("location");
        aee();
    }

    private void aee() {
        this.caR = new ContentObserver(null) { // from class: def.axb.1
            @Override // android.database.ContentObserver
            public void onChange(boolean z) {
                super.onChange(z);
                if (axb.this.aef()) {
                    axb.this.adU();
                }
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean aef() {
        if (this.mLocationManager == null) {
            return false;
        }
        return this.mLocationManager.isProviderEnabled("gps");
    }
}
