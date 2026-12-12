package com.mimikko.mimikkoui.feature_launcher_settings.adapters;

import android.content.Context;
import android.support.graphics.drawable.VectorDrawableCompat;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.RadioButton;
import android.widget.TextView;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HomeWifiBean;
import def.bgu;
import def.bja;
import java.util.List;

/* compiled from: HomeWifiListAdapter.java */
/* loaded from: classes.dex */
public class d extends BaseAdapter {
    private List<HomeWifiBean> caC;
    private Context context;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return 0L;
    }

    public d(List<HomeWifiBean> list, Context context) {
        this.caC = list;
        this.context = context;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        if (this.caC == null) {
            return 0;
        }
        return this.caC.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return this.caC.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        a aVar;
        if (view == null) {
            view = LayoutInflater.from(this.context).inflate(b.l.item_home_wifi, (ViewGroup) null, false);
            aVar = new a();
            aVar.caD = (TextView) view.findViewById(b.i.item_home_wifi_name);
            aVar.caE = (ImageView) view.findViewById(b.i.item_home_wifi_signal_1);
            aVar.caF = (ImageView) view.findViewById(b.i.item_home_wifi_signal_2);
            aVar.caG = (ImageView) view.findViewById(b.i.item_home_wifi_signal_3);
            aVar.caH = (RadioButton) view.findViewById(b.i.item_home_wifi_radio);
            view.setTag(aVar);
        } else {
            aVar = (a) view.getTag();
        }
        a(aVar.caH);
        HomeWifiBean homeWifiBean = this.caC.get(i);
        aVar.caD.setText(homeWifiBean.getWifiSSID());
        aVar.caH.setChecked(homeWifiBean.isSeleted());
        aVar.caE.setVisibility(8);
        aVar.caF.setVisibility(8);
        aVar.caG.setVisibility(8);
        int wifiRssi = homeWifiBean.getWifiRssi();
        if (wifiRssi == 100) {
            aVar.caG.setVisibility(0);
        } else if (wifiRssi == 200) {
            aVar.caF.setVisibility(0);
        } else if (wifiRssi == 300) {
            aVar.caE.setVisibility(0);
        }
        return view;
    }

    private void a(RadioButton radioButton) {
        if (bja.auY().avd()) {
            VectorDrawableCompat create = VectorDrawableCompat.create(this.context.getResources(), b.h.ic_rbtn_state_unselected, this.context.getTheme());
            VectorDrawableCompat create2 = VectorDrawableCompat.create(this.context.getResources(), b.h.ic_rbtn_state_selected, this.context.getTheme());
            create.setTint(this.context.getResources().getColor(b.f.colorBlueTint_custom));
            create2.setTint(bja.auY().getSkinThemeColor());
            radioButton.setBackground(bgu.a(create, create2));
        }
    }

    /* compiled from: HomeWifiListAdapter.java */
    class a {
        TextView caD;
        ImageView caE;
        ImageView caF;
        ImageView caG;
        RadioButton caH;

        a() {
        }
    }
}
