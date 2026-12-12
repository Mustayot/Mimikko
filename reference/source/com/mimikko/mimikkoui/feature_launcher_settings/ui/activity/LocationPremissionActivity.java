package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.content.Intent;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.support.v4.app.ActivityCompat;
import android.widget.TextView;
import com.mimikko.common.utils.e;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.atr;
import def.bjn;
import def.bjo;
import def.ff;
import def.hs;
import def.jb;
import def.yt;
import io.reactivex.functions.Consumer;

@ff(path = "/launcher_settings/locationpermission")
/* loaded from: classes.dex */
public class LocationPremissionActivity extends BaseSkinActivity {
    private static final String TAG = "LocationPremissionActivity";
    private static final int bRL = 50;
    private TextView cbA;
    private String[] cbB = {"android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"};
    private yt<Boolean> cbC;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean ks(int i) {
        return i == 0;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        atr.XL().inject(this);
        this.cbA = (TextView) kf(b.i.tv_desc);
        eP(true);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        this.cbC = bjo.gH(this).a(bjn.cYA, (Boolean) false);
        if (this.cbC.get().booleanValue()) {
            this.cbA.setText(getString(b.m.text_location_request_premission_again));
        } else {
            this.cbA.setText(getString(b.m.text_location_request_premission));
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        kg(b.i.btn_open).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$LocationPremissionActivity$EWv819yKoSO517rNCNy_IEY7H08
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                LocationPremissionActivity.this.ay(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ay(Object obj) throws Exception {
        if (this.cbC.get().booleanValue()) {
            aey();
        } else {
            ActivityCompat.requestPermissions(this, this.cbB, 50);
        }
    }

    private boolean aex() {
        if (e.ct(this)) {
            return false;
        }
        for (int i = 0; i < this.cbB.length; i++) {
            if (!ActivityCompat.shouldShowRequestPermissionRationale(this, this.cbB[i])) {
                return true;
            }
        }
        return false;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        if (e.ct(this)) {
            adk();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_request_premission;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        kf(b.i.btn_open).setBackgroundColor(i);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 50 && iArr.length > 0 && hs.e(iArr).g(new jb() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$LocationPremissionActivity$5Ft5nRgH5CmW3muSi6gucZyp7YM
            @Override // def.jb
            public final boolean test(int i2) {
                boolean ks;
                ks = LocationPremissionActivity.ks(i2);
                return ks;
            }
        })) {
            adk();
        } else if (aex()) {
            this.cbC.set(true);
            this.cbA.setText(getString(b.m.text_location_request_premission_again));
        }
    }

    private void adk() {
        this.cbC.set(false);
        atr.XL().eA("/launcher_settings/homewifi").cn(this);
        finish();
    }

    private void aey() {
        try {
            Intent data = new Intent().setAction("android.settings.APPLICATION_DETAILS_SETTINGS").setData(Uri.fromParts("package", getPackageName(), null));
            data.setFlags(32768);
            data.setFlags(CommonNetImpl.FLAG_AUTH);
            startActivity(data);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
