package com.mimikko.mimikkoui.feature_store.ui;

import com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity;
import def.ath;
import def.atr;
import def.axp;
import def.axq;
import def.fc;
import def.ff;

@ff(path = "/store/commodityRecommendation")
/* loaded from: classes.dex */
public class CommodityRecommendationActivity extends BaseWebViewActivity {

    @fc(name = axp.ceR)
    String ceS = null;

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    protected int agA() {
        return axq.l.include_loading_failed;
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    public void abY() {
        atr.XL().inject(this);
        super.abY();
        eP(true);
        loadUrl(h(this.ceS, false));
    }

    private String h(String str, boolean z) {
        return ath.bJs + "?commodityBannerId=" + str + "&isShare=" + z;
    }
}
