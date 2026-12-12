package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.view.View;
import android.widget.AdapterView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import com.mimikko.mimikkoui.feature_launcher_settings.adapters.d;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HomeWifiBean;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import def.awx;
import def.axb;
import def.ff;
import java.util.List;

@ff(path = "/launcher_settings/homewifi")
/* loaded from: classes.dex */
public class HomeWifiActivity extends MvpActivity<axb> implements awx.b {
    private BroadcastReceiver AJ;
    private final int bRL = 1100;
    private TextView bWv;
    private ListView cbu;
    private LinearLayout cbv;
    private View cbw;
    private d cby;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_home_wifi;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return b.l.common_toolbar_white;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        this.cbv.setBackgroundResource(i3);
        this.cbw.setBackgroundColor(i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.cbu = (ListView) kf(b.i.home_wifi_list);
        this.cbv = (LinearLayout) kf(b.i.ll_container);
        View kf = kf(b.i.home_wifi_header_container);
        this.cbw = kf.findViewById(b.i.iv_header_line);
        this.bWv = (TextView) kf.findViewById(b.i.tv_header_label);
        eP(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bc(View view) {
        aew();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        b(b.m.save, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HomeWifiActivity$uqPf-gkQjX2DJ6CJSJ2-OIWRC7A
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HomeWifiActivity.this.bc(view);
            }
        });
        this.bWv.setText(getString(b.m.wifi_specific));
        ((axb) this.cYO).adV();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e(AdapterView adapterView, View view, int i, long j) {
        ((axb) this.cYO).kp(i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        this.cbu.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$HomeWifiActivity$3Yq9lmar4LP56IzE3e3ysAbC2qQ
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                HomeWifiActivity.this.e(adapterView, view, i, j);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aev, reason: merged with bridge method [inline-methods] */
    public axb acj() {
        return new axb();
    }

    public void aew() {
        if (this.cbu.getAdapter() == null || !(this.cbu.getAdapter() instanceof d)) {
            return;
        }
        ((axb) this.cYO).adW();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        if (this.AJ != null) {
            try {
                getApplicationContext().unregisterReceiver(this.AJ);
                this.AJ = null;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // def.awx.b
    public void adX() {
        if (this.AJ == null) {
            this.AJ = new BroadcastReceiver() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.HomeWifiActivity.1
                @Override // android.content.BroadcastReceiver
                public void onReceive(Context context, Intent intent) {
                    HomeWifiActivity.this.getApplicationContext().unregisterReceiver(this);
                    if (HomeWifiActivity.this.cYO != null) {
                        ((axb) HomeWifiActivity.this.cYO).adU();
                    }
                }
            };
        }
    }

    @Override // def.awx.b
    public void adY() {
        if (this.AJ != null) {
            try {
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction("android.net.wifi.SCAN_RESULTS");
                getApplicationContext().registerReceiver(this.AJ, intentFilter);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // def.awx.b
    public void am(List<HomeWifiBean> list) {
        if (this.cby == null) {
            this.cby = new d(list, this);
            this.cbu.setAdapter((ListAdapter) this.cby);
        }
        adZ();
    }

    @Override // def.awx.b
    public void adZ() {
        if (this.cby == null) {
            return;
        }
        this.cby.notifyDataSetChanged();
    }

    @Override // def.awx.b
    public void aea() {
        try {
            Intent intent = new Intent();
            intent.setAction("android.settings.LOCATION_SOURCE_SETTINGS");
            startActivityForResult(intent, 1100);
        } catch (Exception e) {
            e.printStackTrace();
            fB("阁下,定位服务未开启~");
        }
    }

    @Override // def.awx.b
    public void aeb() {
        finish();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (this.cYO != 0) {
            ((axb) this.cYO).adU();
        }
    }
}
