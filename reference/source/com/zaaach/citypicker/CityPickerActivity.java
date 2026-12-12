package com.zaaach.citypicker;

import android.content.Intent;
import android.os.Bundle;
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
import com.zaaach.citypicker.b;
import com.zaaach.citypicker.view.SideLetterBar;
import def.boh;
import def.boj;
import def.bok;
import def.bol;
import def.bom;
import def.boo;
import java.util.List;

/* loaded from: classes2.dex */
public class CityPickerActivity extends AppCompatActivity implements View.OnClickListener {
    public static final String bRJ = "picked_city";
    private ListView bRM;
    private SideLetterBar bRN;
    private boh bRS;
    private boj bRT;
    private List<bol> bRU;
    private com.amap.api.location.a bRW;
    private EditText dCb;
    private ImageView dCc;
    private ImageView dCd;
    private ViewGroup dCe;
    private bok dCf;
    private ListView mListView;

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(b.i.cp_activity_city_list);
        ZQ();
        Qz();
        ZP();
    }

    private void ZP() {
        this.bRW = new com.amap.api.location.a(this);
        AMapLocationClientOption aMapLocationClientOption = new AMapLocationClientOption();
        aMapLocationClientOption.a(AMapLocationClientOption.AMapLocationMode.Hight_Accuracy);
        aMapLocationClientOption.C(true);
        this.bRW.a(aMapLocationClientOption);
        this.bRW.a(new com.amap.api.location.b() { // from class: com.zaaach.citypicker.CityPickerActivity.1
            @Override // com.amap.api.location.b
            public void a(AMapLocation aMapLocation) {
                if (aMapLocation != null) {
                    if (aMapLocation.getErrorCode() != 0) {
                        CityPickerActivity.this.bRS.B(bom.FAILED, null);
                    } else {
                        CityPickerActivity.this.bRS.B(bom.SUCCESS, boo.aw(aMapLocation.getCity(), aMapLocation.fW()));
                    }
                }
            }
        });
        this.bRW.gi();
    }

    private void ZQ() {
        this.dCf = new bok(this);
        this.dCf.aFw();
        this.bRU = this.dCf.ZS();
        this.bRS = new boh(this, this.bRU);
        this.bRS.a(new boh.b() { // from class: com.zaaach.citypicker.CityPickerActivity.2
            @Override // def.boh.b
            public void fc(String str) {
                CityPickerActivity.this.fa(str);
            }

            @Override // def.boh.b
            public void ZT() {
                CityPickerActivity.this.bRS.B(111, null);
                CityPickerActivity.this.bRW.gi();
            }
        });
        this.bRT = new boj(this, null);
    }

    private void Qz() {
        this.mListView = (ListView) findViewById(b.g.listview_all_city);
        this.mListView.setAdapter((ListAdapter) this.bRS);
        TextView textView = (TextView) findViewById(b.g.tv_letter_overlay);
        this.bRN = (SideLetterBar) findViewById(b.g.side_letter_bar);
        this.bRN.setOverlay(textView);
        this.bRN.setOnLetterChangedListener(new SideLetterBar.a() { // from class: com.zaaach.citypicker.CityPickerActivity.3
            @Override // com.zaaach.citypicker.view.SideLetterBar.a
            public void onLetterChanged(String str) {
                CityPickerActivity.this.mListView.setSelection(CityPickerActivity.this.bRS.mh(str));
            }
        });
        this.dCb = (EditText) findViewById(b.g.et_search);
        this.dCb.addTextChangedListener(new TextWatcher() { // from class: com.zaaach.citypicker.CityPickerActivity.4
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
                    CityPickerActivity.this.dCc.setVisibility(8);
                    CityPickerActivity.this.dCe.setVisibility(8);
                    CityPickerActivity.this.bRM.setVisibility(8);
                    return;
                }
                CityPickerActivity.this.dCc.setVisibility(0);
                CityPickerActivity.this.bRM.setVisibility(0);
                List<bol> mi = CityPickerActivity.this.dCf.mi(obj);
                if (mi == null || mi.size() == 0) {
                    CityPickerActivity.this.dCe.setVisibility(0);
                } else {
                    CityPickerActivity.this.dCe.setVisibility(8);
                    CityPickerActivity.this.bRT.bN(mi);
                }
            }
        });
        this.dCe = (ViewGroup) findViewById(b.g.empty_view);
        this.bRM = (ListView) findViewById(b.g.listview_search_result);
        this.bRM.setAdapter((ListAdapter) this.bRT);
        this.bRM.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.zaaach.citypicker.CityPickerActivity.5
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                CityPickerActivity.this.fa(CityPickerActivity.this.bRT.getItem(i).getName());
            }
        });
        this.dCc = (ImageView) findViewById(b.g.iv_search_clear);
        this.dCd = (ImageView) findViewById(b.g.back);
        this.dCc.setOnClickListener(this);
        this.dCd.setOnClickListener(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fa(String str) {
        Intent intent = new Intent();
        intent.putExtra("picked_city", str);
        setResult(-1, intent);
        finish();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id == b.g.iv_search_clear) {
            this.dCb.setText("");
            this.dCc.setVisibility(8);
            this.dCe.setVisibility(8);
            this.bRM.setVisibility(8);
            return;
        }
        if (id == b.g.back) {
            finish();
        }
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.bRW.gj();
    }
}
