package com.mimikko.mimikkoui.city_picker;

import android.content.Intent;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.v7.app.AppCompatActivity;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClientOption;
import com.mimikko.mimikkoui.city_picker.b;
import com.zaaach.citypicker.view.SideLetterBar;
import def.bgl;
import def.bhf;
import def.bhm;
import def.bht;
import def.boh;
import def.boj;
import def.bok;
import def.bol;
import def.bom;
import def.boo;
import java.lang.ref.WeakReference;
import java.util.List;

/* loaded from: classes.dex */
public class CityPickerActivity extends AppCompatActivity {
    private static final String TAG = "CityPickerActivity";
    public static final String bRJ = "picked_city";
    private static String[] bRK = {"android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"};
    public static final int bRL = 111;
    private ListView bRM;
    private SideLetterBar bRN;
    private EditText bRO;
    private ImageView bRP;
    private ViewGroup bRQ;
    private CityPickerToolbar bRR;
    private boh bRS;
    private boj bRT;
    private List<bol> bRU;
    private bok bRV;
    private com.amap.api.location.a bRW;
    private ListView mListView;

    private static class a implements com.amap.api.location.b {
        private WeakReference<CityPickerActivity> bRY;

        public a(CityPickerActivity cityPickerActivity) {
            this.bRY = new WeakReference<>(cityPickerActivity);
        }

        @Override // com.amap.api.location.b
        public void a(AMapLocation aMapLocation) {
            CityPickerActivity cityPickerActivity = this.bRY != null ? this.bRY.get() : null;
            if (cityPickerActivity != null) {
                cityPickerActivity.e(aMapLocation);
            }
        }
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        bhm.ac(this);
        setContentView(b.j.activity_city_picker);
        ZQ();
        Qz();
        ZR();
        ZP();
    }

    private void ZP() {
        if (this.bRU == null) {
            return;
        }
        this.bRW = new com.amap.api.location.a(this);
        AMapLocationClientOption aMapLocationClientOption = new AMapLocationClientOption();
        aMapLocationClientOption.a(AMapLocationClientOption.AMapLocationMode.Hight_Accuracy);
        aMapLocationClientOption.C(true);
        this.bRW.a(aMapLocationClientOption);
        this.bRW.a(new a(this));
        if (bhf.a(this, 111, bRK)) {
            gi();
        }
    }

    void gi() {
        bgl.d(TAG, "startLocation: ");
        if (this.bRW == null || isDestroyed()) {
            return;
        }
        this.bRW.gi();
    }

    void e(AMapLocation aMapLocation) {
        bgl.d(TAG, "locationChanged: " + aMapLocation);
        if (aMapLocation == null || this.bRS == null) {
            return;
        }
        if (aMapLocation.getErrorCode() == 0) {
            this.bRS.B(bom.SUCCESS, boo.aw(aMapLocation.getCity(), aMapLocation.fW()));
        } else {
            this.bRS.B(bom.FAILED, null);
        }
    }

    private void ZQ() {
        this.bRV = new bok(this);
        this.bRV.aFw();
        this.bRU = ZS();
        if (this.bRU == null) {
            bht.ad(this, getResources().getString(b.l.city_pick_db_error));
            finish();
        } else {
            this.bRS = new boh(this, this.bRU);
            this.bRT = new boj(this, null);
        }
    }

    private void Qz() {
        if (this.bRU == null) {
            return;
        }
        this.mListView = (ListView) findViewById(b.h.lv_city_picker_all_city);
        this.mListView.setAdapter((ListAdapter) this.bRS);
        TextView textView = (TextView) findViewById(b.h.tv_city_picker_letter_overlay);
        this.bRN = (SideLetterBar) findViewById(b.h.layout_city_picker_side_bar);
        this.bRN.setOverlay(textView);
        this.bRO = (EditText) findViewById(b.h.et_search);
        this.bRQ = (ViewGroup) findViewById(b.h.empty_view);
        this.bRM = (ListView) findViewById(b.h.lv_city_picker_search_city);
        this.bRM.setAdapter((ListAdapter) this.bRT);
        this.bRP = (ImageView) findViewById(b.h.iv_search_clear);
        this.bRR = (CityPickerToolbar) findViewById(b.h.layout_city_picker_toolbar);
    }

    private void ZR() {
        this.bRR.setNavigationOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.city_picker.-$$Lambda$CityPickerActivity$qbpRDb7FHoMleKHiCDnJ0NCTiI8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CityPickerActivity.this.aG(view);
            }
        });
        this.bRM.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.mimikko.mimikkoui.city_picker.-$$Lambda$CityPickerActivity$sYKypyKGz8-FpjRX6vjeQSMBWuA
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i, long j) {
                CityPickerActivity.this.d(adapterView, view, i, j);
            }
        });
        this.bRP.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.city_picker.-$$Lambda$CityPickerActivity$GhoZ84rviREt-iE5V0hPh0IoIvM
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CityPickerActivity.this.aF(view);
            }
        });
        this.bRN.setOnLetterChangedListener(new SideLetterBar.a() { // from class: com.mimikko.mimikkoui.city_picker.-$$Lambda$CityPickerActivity$ByySk-tGk9ScPNq3xFyAuOcToGY
            @Override // com.zaaach.citypicker.view.SideLetterBar.a
            public final void onLetterChanged(String str) {
                CityPickerActivity.this.fb(str);
            }
        });
        this.bRS.a(new boh.b() { // from class: com.mimikko.mimikkoui.city_picker.CityPickerActivity.1
            @Override // def.boh.b
            public void fc(String str) {
                CityPickerActivity.this.fa(str);
            }

            @Override // def.boh.b
            public void ZT() {
                CityPickerActivity.this.bRS.B(111, null);
                CityPickerActivity.this.gi();
            }
        });
        this.bRO.addTextChangedListener(new TextWatcher() { // from class: com.mimikko.mimikkoui.city_picker.CityPickerActivity.2
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                String obj = editable.toString();
                if (TextUtils.isEmpty(obj)) {
                    CityPickerActivity.this.bRP.setVisibility(8);
                    CityPickerActivity.this.bRQ.setVisibility(8);
                    CityPickerActivity.this.bRM.setVisibility(8);
                    return;
                }
                CityPickerActivity.this.bRP.setVisibility(0);
                CityPickerActivity.this.bRM.setVisibility(0);
                List<bol> mi = CityPickerActivity.this.bRV.mi(obj);
                if (mi == null || mi.size() == 0) {
                    CityPickerActivity.this.bRQ.setVisibility(0);
                } else {
                    CityPickerActivity.this.bRQ.setVisibility(8);
                    CityPickerActivity.this.bRT.bN(mi);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aG(View view) {
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(AdapterView adapterView, View view, int i, long j) {
        fa(this.bRT.getItem(i).getName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aF(View view) {
        this.bRO.setText("");
        this.bRP.setVisibility(8);
        this.bRQ.setVisibility(8);
        this.bRM.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void fb(String str) {
        this.mListView.setSelection(this.bRS.mh(str));
    }

    private List<bol> ZS() {
        try {
            return this.bRV.ZS();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fa(String str) {
        Intent intent = getIntent();
        intent.putExtra("picked_city", str);
        setResult(-1, intent);
        finish();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        try {
            if (this.bRW != null) {
                this.bRW.gj();
                this.bRW.onDestroy();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        super.onDestroy();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 111 && bhf.o(iArr)) {
            gi();
        }
    }
}
