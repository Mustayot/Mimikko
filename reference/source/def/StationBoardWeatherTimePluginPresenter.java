/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bki
 * 原始类名 : StationBoardWeatherTimePluginPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/bki.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.R;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.servant_library.enums.StreamType;
import com.mimikko.mimikkoui.servant_service.IServantService;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import com.mimikko.mimikkoui.weather_widget_feature.beans.Weather;
import com.mimikko.mimikkoui.weather_widget_feature.beans.WeatherItem;
import def.PromptDialog;
import def.StationBoardWeatherTimePluginContract;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.util.List;

/* compiled from: StationBoardWeatherTimePluginPresenter.java */
/* loaded from: classes.dex */
public class StationBoardWeatherTimePluginPresenter extends com.mimikko.mimikkoui.weather_widget_feature.plugins.base.c<bkf.a> implements SharedPreferences.OnSharedPreferenceChangeListener, bkf.b {
    private static final String TAG = "StationBoardWeatherTime";
    private static final String chk = "mmn_";
    private static final String chl = "nml_";
    private static final boolean chm = true;
    private static final boolean daS = true;
    private static final String daT = "other";
    private static final String daU = "ic_weather_servant.png";
    private static final String daV = "ic_weather_servant_night.png";
    private static final String daW = "lottie/weather_birthday_wish.json";
    private static final String daX = "lottie/";
    private static final String daY = "ll_";
    private static final String daZ = "stop.json";
    private static final String dba = "play.json";
    private static final String dbb = "sleep.json";
    private static final long dbc = 3000;
    private String cLr;
    private String chq;
    private boolean dbf;
    private List<Weather> dbg;
    private boolean dbh;
    private String dbi;
    private boolean dbd = false;
    private WeatherItem dbe = null;
    IServantService cgI = (IServantService) ec.k(IServantService.class);

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected String avZ() {
        return com.mimikko.mimikkoui.servant_library.utils.d.DATE_FORMAT;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter, def.bih
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void ar(bkf.a aVar) {
        super.ar((bki) aVar);
        com.mimikko.mimikkoui.servant_library.utils.b.fw(aVar.getContext()).registerOnSharedPreferenceChangeListener(this);
        bjo.gI(aVar.getContext()).registerOnSharedPreferenceChangeListener(this);
        if (!this.dbd) {
            this.dbd = true;
            com.mimikko.common.utils.eventbus.a.XT().ap(this);
        }
        iN(com.mimikko.mimikkoui.servant_library.utils.b.fy(((bkf.a) this.dar).getContext()));
        aVar.eQ(isMute());
        eW(true);
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected void c(@Nullable String str, @Nullable String str2, @Nullable String str3) {
        bgl.d(TAG, " onUpdateWidgetDateTime time = " + str + " date =  week= " + str3);
        if (this.dar == 0 || ((bkf.a) this.dar).getContext() == null) {
            return;
        }
        ((bkf.a) this.dar).d(str2, str, ((bkf.a) this.dar).getContext().getResources().getString(b.n.dateformat_date_week_day, str3));
        awl();
        awm();
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected void a(@Nullable WeatherItem weatherItem, @NonNull Weather weather) {
        if (this.dar == 0 || weatherItem == null || !this.dbh) {
            return;
        }
        int id = weatherItem.getId();
        this.dbe = weatherItem;
        if (id == 100001 || id == 100000) {
            ((bkf.a) this.dar).a(bkm.ai(((bkf.a) this.dar).getContext(), this.daB), null, null, 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.c, com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    /* renamed from: bj */
    public void aV(List<Weather> list) {
        if (list == null || list.size() == 0) {
            return;
        }
        this.dbg = list;
        if (this.dbh) {
            for (int i = 0; i < list.size(); i++) {
                Weather weather = list.get(i);
                String string = ((bkf.a) this.dar).getContext().getResources().getString(b.n.weather_temperature, Integer.valueOf(weather.getTemp()));
                String weather2 = weather.getWeather();
                WeatherItem op = op(weather.getImg());
                if (i == 0) {
                    this.dbe = op;
                    ((bkf.a) this.dar).a(bkm.ai(((bkf.a) this.dar).getContext(), this.daB), string, weather2, 0);
                } else if (i == 1) {
                    ((bkf.a) this.dar).D(string, op != null ? op.getIcon() : -1);
                } else if (i == 2) {
                    ((bkf.a) this.dar).E(string, op != null ? op.getIcon() : -1);
                }
            }
        }
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected int awa() {
        return b.q.weather_station;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter, def.bih
    public void onDestroy() {
        com.mimikko.mimikkoui.servant_library.utils.b.fw(((bkf.a) this.dar).getContext()).unregisterOnSharedPreferenceChangeListener(this);
        bjo.gI(((bkf.a) this.dar).getContext()).unregisterOnSharedPreferenceChangeListener(this);
        super.onDestroy();
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        this.dbd = false;
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        bgl.d(TAG, " onSharedPreferenceChanged key = " + str);
        if (this.dar == 0) {
            return;
        }
        if (TextUtils.equals(str, bep.cNP)) {
            ((bkf.a) this.dar).eQ(isMute());
        } else {
            if (!TextUtils.equals(str, "key_birthday") || this.daw == null) {
                return;
            }
            this.daw.setCheckedTime(0L);
            bkl.awr().d(this.daw);
            awm();
        }
    }

    @Override // def.bkf.b
    public void awe() {
        if (this.cgI != null) {
            this.cgI.setMute(!isMute());
        }
    }

    @Override // def.bkf.b
    public void awf() {
        if (this.dbe == null || this.dar == 0) {
            bgl.d(TAG, "doPlaySound mWeatherItem == null || mView == null");
        } else if (this.dbf) {
            ((bkf.a) this.dar).e(dbc, ((bkf.a) this.dar).getContext().getResources().getString(b.n.weather_servant_sleep_voice));
        } else {
            iM(bkm.O(((bkf.a) this.dar).getContext(), this.dbe.getId()));
        }
    }

    @Override // def.bkf.b
    public void awg() {
        iM(beo.cLL);
    }

    @Override // def.bkf.b
    public void iM(String str) {
        bgl.d(TAG, " doPlaySound action = " + str);
        if (this.dar == 0 || TextUtils.isEmpty(str) || !hO(str) || this.dbf) {
            return;
        }
        com.mimikko.mimikkoui.servant_library.utils.b.doOrder(((bkf.a) this.dar).getContext(), str, StreamType.STREAM_MUSIC.getType(), true, ((bkf.a) this.dar).getTag());
    }

    @Override // def.bkf.b
    public void awh() {
        eX(true);
    }

    @Override // def.bkf.b
    public boolean awi() {
        return this.daA || (this.dbe != null && (this.dbe.getId() == 100001 || this.dbe.getId() == 100000));
    }

    @Override // def.bkf.b
    public boolean awj() {
        return this.dbh;
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIr, XW = EventThread.MAIN_THREAD)
    public void d(ServantOrder servantOrder) {
        if (servantOrder == null || TextUtils.isEmpty(servantOrder.getActionName()) || !TextUtils.equals(servantOrder.getSrc(), ((bkf.a) this.dar).getTag()) || !hO(servantOrder.getActionName())) {
            return;
        }
        String soundStr = servantOrder.getSoundStr();
        if (TextUtils.isEmpty(soundStr) || !servantOrder.isSoundExist()) {
            bjm.d("notifyServantTease invalide sound " + soundStr);
            return;
        }
        c(servantOrder);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIs, XW = EventThread.MAIN_THREAD)
    public void iN(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        this.cLr = com.mimikko.mimikkoui.servant_library.utils.b.fy(((bkf.a) this.dar).getContext());
        this.dbi = bgw.e(com.mimikko.mimikkoui.servant_library.utils.b.hS(this.cLr), daT);
        this.chq = "lottie/" + awp();
        awk();
        eX(true);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIw, XW = EventThread.MAIN_THREAD)
    public void iO(String str) {
        if (TextUtils.equals(str, ((bkf.a) this.dar).getTag())) {
            bgl.d(TAG, "onNoWeatherItems: ");
            new PromptDialog.a(((bkf.a) this.dar).getContext()).nR(b.h.ic_prompt_download_100dp).nO(b.n.weather_tip_upgrade_servant_voice_data).b(R.string.cancel, (DialogInterface.OnClickListener) null).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: def.bki.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    atr.XL().eA("/servant/my").cn(((bkf.a) bki.this.dar).getContext());
                }
            }).atN();
        }
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bId, XW = EventThread.MAIN_THREAD)
    public void eW(boolean z) {
        this.dbh = com.mimikko.common.b.Xo();
        bgl.d(TAG, "onVipStatusChanged: isVip=" + com.mimikko.common.b.Xo());
        ((bkf.a) this.dar).eR(this.dbh);
        if (!this.dbh) {
            ((bkf.a) this.dar).a(bkm.ai(((bkf.a) this.dar).getContext(), this.daw.getData()), null, null, 2);
        } else {
            aV(this.dbg);
        }
    }

    private void c(ServantOrder servantOrder) {
        String soundStr = servantOrder.getSoundStr();
        String actionName = servantOrder.getActionName();
        bjm.d(TAG, " onTease action name = " + actionName + " soundStr = " + soundStr);
        if (this.dar == 0 || TextUtils.isEmpty(soundStr)) {
            return;
        }
        ((bkf.a) this.dar).e(servantOrder.getDurMsec(), soundStr);
        eX(false);
        if (beo.hQ(actionName)) {
            ((bkf.a) this.dar).iG(soundStr);
        }
    }

    private void eX(boolean z) {
        String eZ = eZ(!z);
        if (this.dbf) {
            eZ = awo();
        }
        bgl.d(TAG, " changePlayAnimate filePath = " + eZ);
        if (eZ.contains("lottie/")) {
            bgl.d(TAG, " changePlayAnimate use lottie animate from asset ");
            com.airbnb.lottie.g.l(((bkf.a) this.dar).getContext(), eZ).a(new com.airbnb.lottie.j() { // from class: def.-$$Lambda$bki$b3XJ3m4hmUbBpsggyFWUeiCQ8dg
                @Override // com.airbnb.lottie.j
                public final void onResult(Object obj) {
                    bki.this.j((com.airbnb.lottie.f) obj);
                }
            });
            return;
        }
        bgl.d(TAG, " changePlayAnimate use lottie animate from url ");
        try {
            final FileInputStream fileInputStream = new FileInputStream(eZ);
            com.airbnb.lottie.g.a(fileInputStream, eZ).a(new com.airbnb.lottie.j() { // from class: def.-$$Lambda$bki$0fUENJD4iCrP6JVJ0V4THkzx_3E
                @Override // com.airbnb.lottie.j
                public final void onResult(Object obj) {
                    bki.this.a(fileInputStream, (com.airbnb.lottie.f) obj);
                }
            });
        } catch (FileNotFoundException e) {
            e.printStackTrace();
            bgl.e(TAG, " doChangeServantAnimate ", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(com.airbnb.lottie.f fVar) {
        ((bkf.a) this.dar).g(fVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(FileInputStream fileInputStream, com.airbnb.lottie.f fVar) {
        ((bkf.a) this.dar).g(fVar);
        bgy.b(fileInputStream);
    }

    private void awk() {
        if (this.dar == 0) {
            return;
        }
        ((bkf.a) this.dar).H(awq());
    }

    private void awl() {
        boolean asF = com.mimikko.mimikkoui.servant_library.utils.d.asF();
        bgl.d(TAG, "doTimeChanged mIsSleepTime = " + this.dbf + " isSleep = " + asF);
        if (this.dbf == asF) {
            return;
        }
        this.dbf = asF;
        eY(asF);
    }

    protected void eY(boolean z) {
        bgl.d(TAG, " onTimeChangedAction isSleep = " + z);
        if (this.dar == 0) {
            return;
        }
        if (z) {
            eX(true);
            awk();
        } else {
            eX(true);
            awk();
        }
    }

    private void awm() {
        if (this.dar == 0) {
            bgl.d(TAG, " mView == null");
            return;
        }
        if (this.dbf) {
            ((bkf.a) this.dar).eS(false);
            return;
        }
        if (this.daw == null) {
            bgl.d(TAG, " not find the weather plugin");
            return;
        }
        if (bkm.cI(this.daw.getCheckedTime())) {
            bgl.d(TAG, " today checked birthday");
            return;
        }
        boolean fI = com.mimikko.mimikkoui.servant_library.utils.d.fI(((bkf.a) this.dar).getContext());
        bgl.d(TAG, " isBirthday = " + fI);
        if (fI) {
            awn();
        } else {
            ((bkf.a) this.dar).eS(false);
        }
        this.daw.setCheckedTime(System.currentTimeMillis());
        bkl.awr().d(this.daw);
    }

    private void awn() {
        com.airbnb.lottie.g.l(((bkf.a) this.dar).getContext(), daW).a(new com.airbnb.lottie.j() { // from class: def.-$$Lambda$bki$r3UOtxU54bjFzTxGliTWu_QHQNw
            @Override // com.airbnb.lottie.j
            public final void onResult(Object obj) {
                bki.this.i((com.airbnb.lottie.f) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void i(com.airbnb.lottie.f fVar) {
        ((bkf.a) this.dar).h(fVar);
    }

    private String eZ(boolean z) {
        String[] strArr = new String[2];
        strArr[0] = this.dbi;
        strArr[1] = z ? dba : daZ;
        String e = bgw.e(strArr);
        if (bgw.ii(e)) {
            bgl.d(TAG, " getServantAnimateFilePath use servant package resource path " + e);
            return e;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(this.chq);
        sb.append(z ? dba : daZ);
        return sb.toString();
    }

    private String awo() {
        String e = bgw.e(this.dbi, "sleep.json");
        if (bgw.ii(e)) {
            bgl.d(TAG, " getServantSleepFilePath use servant package resource path " + e);
            return e;
        }
        return this.chq + "sleep.json";
    }

    private String awp() {
        char c;
        String str = this.cLr;
        int hashCode = str.hashCode();
        if (hashCode != -841058752) {
            if (hashCode == 1262996780 && str.equals(bep.cNh)) {
                c = 1;
            }
            c = 65535;
        } else {
            if (str.equals(bep.cNg)) {
                c = 0;
            }
            c = 65535;
        }
        switch (c) {
            case 0:
                return chl;
            case 1:
                return daY;
            default:
                return chk;
        }
    }

    private Drawable awq() {
        int i;
        String[] strArr = new String[2];
        strArr[0] = this.dbi;
        strArr[1] = this.dbf ? daV : daU;
        String e = bgw.e(strArr);
        if (bgw.ii(e)) {
            Bitmap decodeFile = BitmapFactory.decodeFile(e);
            bgl.d(TAG, " getServantImage use servant package resource path " + e);
            return new BitmapDrawable(((bkf.a) this.dar).getContext().getResources(), decodeFile);
        }
        bgl.d(TAG, " getServantImage use local drawable resource");
        String str = this.cLr;
        char c = 65535;
        int hashCode = str.hashCode();
        if (hashCode != -841058752) {
            if (hashCode == 1262996780 && str.equals(bep.cNh)) {
                c = 1;
            }
        } else if (str.equals(bep.cNg)) {
            c = 0;
        }
        switch (c) {
            case 0:
                if (!this.dbf) {
                    i = b.h.ic_weather_servant_nml;
                    break;
                } else {
                    i = b.h.ic_weather_servant_nml_night;
                    break;
                }
            case 1:
                if (!this.dbf) {
                    i = b.h.ic_weather_servant_ll;
                    break;
                } else {
                    i = b.h.ic_weather_servant_ll_night;
                    break;
                }
            default:
                if (!this.dbf) {
                    i = b.h.ic_weather_servant_mmn;
                    break;
                } else {
                    i = b.h.ic_weather_servant_mmn_night;
                    break;
                }
        }
        return ((bkf.a) this.dar).getContext().getResources().getDrawable(i);
    }

    private boolean isMute() {
        return this.cgI != null && this.cgI.isMute();
    }

    private boolean hO(String str) {
        bgl.d(TAG, "isWeatherAction action = " + str);
        return beo.hO(str) || beo.hP(str) || beo.hQ(str);
    }
}
