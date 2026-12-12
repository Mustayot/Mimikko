/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkc
 * 原始类名 : StationBoardWeatherTimePlugin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Resources;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import android.text.SpannableStringBuilder;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.airbnb.lottie.LottieAnimationView;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.FadeTextView;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import com.mimikko.mimikkoui.weather_widget_feature.provider.WeatherPluginProvider;
import def.PromptDialog;
import def.TextExtUtils;
import def.StationBoardWeatherTimePluginContract;
import DoubleSupplier.reactivex.Observable;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Predicate;
import java.util.Random;

/* compiled from: StationBoardWeatherTimePlugin.java */
/* loaded from: classes3.dex */
public class StationBoardWeatherTimePlugin extends com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b<bki> implements StationBoardWeatherTimePluginContract.a {
    private static final String TAG = "StationBoardWeatherTime";
    private static final long cLm = 1000;
    private TextView dac;
    private TextView dad;
    private TextView dae;
    private TextView daf;
    private View dag;
    private View dah;
    private ImageView dai;
    private FadeTextView daj;
    private LottieAnimationView dak;
    private LottieAnimationView dal;
    private View dam;
    private Drawable dan;
    private int dao;
    private boolean dap;
    Runnable daq;
    private int mColor;
    private Dialog mDialog;
    private Resources mResources;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean b(WeatherPluginProvider weatherPluginProvider) throws Exception {
        return weatherPluginProvider != null;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public int avC() {
        return 4;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public void setCity(String str) {
    }

    public bkc(Context context) {
        super(context);
        this.daq = new Runnable() { // from class: def.-$$Lambda$bkc$Uud13edllQYvChMKqjaZD_RtqEA
            @Override // java.lang.Runnable
            public final void run() {
                bkc.this.avI();
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    /* renamed from: avG, reason: merged with bridge method [inline-methods] */
    public bki avD() {
        return new StationBoardWeatherTimePluginPresenter();
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    protected int getLayoutId() {
        return b.l.widget_weather_time_station_board;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    protected void bG(View view) {
        this.dac = (TextView) view.findViewById(b.i.tv_weather_widget_today);
        this.dad = (TextView) view.findViewById(b.i.tv_weather_widget_twm);
        this.dae = (TextView) view.findViewById(b.i.tv_weather_widget_after_twm);
        this.dag = view.findViewById(b.i.layout_after_weather);
        this.daf = (TextView) view.findViewById(b.i.tv_weather_widget_date);
        this.dai = (ImageView) view.findViewById(b.i.iv_weather_voice_switch);
        this.daj = (FadeTextView) view.findViewById(b.i.tv_weather_servant_voice);
        this.dak = (LottieAnimationView) view.findViewById(b.i.iv_weather_servant_animate);
        this.dal = (LottieAnimationView) view.findViewById(b.i.iv_weather_servant_birthday_star);
        this.dam = view.findViewById(b.i.iv_weather_birthday_wishes);
        this.dah = view.findViewById(b.i.widget_station_board);
    }

    @Override // def.bij
    public void aca() {
        this.mResources = getContext().getResources();
        if (this.daw.getColor() == 0) {
            String[] stringArray = this.mResources.getStringArray(b.c.Weather_Colors);
            this.mColor = Color.parseColor(stringArray[new Random().nextInt(stringArray.length)]);
            this.daw.setColor(this.mColor);
            bkl.awr().d(this.daw);
        } else {
            this.mColor = this.daw.getColor();
        }
        this.dag.setBackgroundColor(this.mColor);
        this.dan = this.mResources.getDrawable(b.h.space_circle);
        this.dan.setBounds(0, 0, bgt.dip2px(this.context, 3.0f), bgt.dip2px(this.context, 3.0f));
        this.dao = bgt.dip2px(this.context, 15.0f);
        bhs.x(this.dai, this.mColor);
        bhs.x(this.dam, this.mColor);
        eS(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        ((bki) this.daN).awe();
    }

    @Override // def.bij
    public void acf() {
        this.dai.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bkc$WCuYIsnRettl6Rl9Gsu7wTFwr7I
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bkc.this.bI(view);
            }
        });
        this.dak.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bkc$kklBMh-RTkVQPd162owlqDqxY7w
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bkc.this.aL(view);
            }
        });
        this.dal.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bkc$wzzpUhXzZxpwmYLVoTBoEYjHhA8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bkc.this.aU(view);
            }
        });
        this.dam.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bkc$i4pEcHEUmG7aE7cdc8e-txP8Vdk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bkc.this.aT(view);
            }
        });
        this.dah.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$bkc$AfQ3cKWleSHXBVyj5bO_QJtm9cg
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                bkc.this.aP(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        if (!((bki) this.daN).awj()) {
            acg();
        } else {
            ((bki) this.daN).awf();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        ((bki) this.daN).awg();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aT(View view) {
        ((bki) this.daN).awg();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aP(View view) {
        if (!((bki) this.daN).awj()) {
            acg();
        } else if (((bki) this.daN).awi()) {
            refresh();
        } else {
            Observable.just(this.daM).filter(new Predicate() { // from class: def.-$$Lambda$bkc$xso4kFqUk5YvdNocYSXNb-UYwd4
                @Override // io.reactivex.functions.Predicate
                public final boolean test(Object obj) {
                    boolean b;
                    b = bkc.b((WeatherPluginProvider) obj);
                    return b;
                }
            }).subscribe(new Consumer() { // from class: def.-$$Lambda$bkc$g2kDwxV5v5ejOOoevIeF9QM0LB4
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    bkc.this.a((WeatherPluginProvider) obj);
                }
            }, new Consumer() { // from class: def.-$$Lambda$bkc$7UgtVHRxtmSDpfjA80U8lxKVrSo
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((Throwable) obj).printStackTrace();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(WeatherPluginProvider weatherPluginProvider) throws Exception {
        weatherPluginProvider.a((Activity) getContext(), this, awd());
    }

    private void acg() {
        atr.XL().eA("/store/shopcenter").Q("WhichPage", "Vip").cn(getContext());
    }

    @Override // def.bkf.a
    public void d(String str, String str2, String str3) {
        if (this.daf != null) {
            this.daf.setText(this.mResources.getString(b.n.weather_format_date_weekday, str, str3));
        }
    }

    @Override // def.bkf.a
    public void a(String str, String str2, String str3, int i) {
        String string;
        if (i != 0) {
            Resources resources = this.mResources;
            int i2 = b.n.weather_format_station_board_today_error;
            Object[] objArr = new Object[2];
            objArr[0] = str;
            objArr[1] = this.mResources.getString(i != 2 ? b.n.weather_request_error : b.n.weather_request_disable);
            string = resources.getString(i2, objArr);
        } else {
            string = this.mResources.getString(b.n.weather_format_station_board_today, str, str2, str3);
        }
        SpannableStringBuilder a = bho.a(string, new TextExtUtils.a() { // from class: def.-$$Lambda$bkc$Dv95BTPc7cenGJ3eykAhNc1epAY
            @Override // def.bho.a
            public final Object createSpan(CharSequence charSequence) {
                Object u;
                u = bkc.this.u(charSequence);
                return u;
            }
        });
        if (this.dac != null) {
            this.dac.setText(a);
        }
        if (!this.dap && this.itemView != null) {
            this.itemView.post(new Runnable() { // from class: def.-$$Lambda$bkc$XCfiSEuhL4C2pgmvjOSYYgtijq4
                @Override // java.lang.Runnable
                public final void run() {
                    bkc.this.avJ();
                }
            });
        }
        this.dap = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Object u(CharSequence charSequence) {
        return new CenterAlignImageSpan(this.dan);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void avJ() {
        bkk.cm(this.itemView);
    }

    @Override // def.bkf.a
    public void D(String str, int i) {
        if (this.dad != null) {
            this.dad.setText(a(b.n.tomorrow, str, i));
        }
    }

    @Override // def.bkf.a
    public void E(String str, int i) {
        if (this.dae != null) {
            this.dae.setText(a(b.n.after_tomorrow, str, i));
        }
    }

    private CharSequence a(int i, String str, int i2) {
        final Drawable c = bhs.c(bgo.getDrawable(getContext(), i2), this.mResources.getColor(b.f.white));
        c.setBounds(0, 0, this.dao, this.dao);
        return bho.a(this.mResources.getString(b.n.weather_format_station_board_after_today, this.mResources.getString(i), str), new TextExtUtils.a() { // from class: def.-$$Lambda$bkc$Nh0J5wvPnV_e4kwW3DEpPteW-Cw
            @Override // def.bho.a
            public final Object createSpan(CharSequence charSequence) {
                Object a;
                a = bkc.a(c, charSequence);
                return a;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Object a(Drawable drawable, CharSequence charSequence) {
        return new CenterAlignImageSpan(drawable);
    }

    @Override // def.bkf.a
    public void eQ(boolean z) {
        if (this.dai != null) {
            this.dai.setImageResource(z ? b.h.ic_voice_off : b.h.ic_voice_on);
        }
    }

    @Override // def.bkf.a
    public void e(long j, String str) {
        if (this.daj == null) {
            bgl.d(TAG, " showServantVoiceWrite mFadeyTextView is null");
            return;
        }
        if (this.daj.isAnimating()) {
            this.daj.setForceToShow(true);
        }
        eV(true);
        this.daj.setText(str);
        this.daj.removeCallbacks(this.daq);
        this.daj.postDelayed(this.daq, j + 1000);
    }

    @Override // def.bkf.a
    public void avH() {
        if (this.dak == null) {
            return;
        }
        if (this.dak.isAnimating()) {
            this.dak.bh();
            this.dak.setImageDrawable(null);
        }
        this.dak.setImageResource(b.h.i_mimikkoui_push);
    }

    @Override // def.bkf.a
    public void g(com.airbnb.lottie.f fVar) {
        if (this.dak == null) {
            return;
        }
        this.dak.setRepeatCount(-1);
        this.dak.o(true);
        this.dak.setComposition(fVar);
        this.dak.bd();
    }

    @Override // def.bkf.a
    public void H(@Nullable Drawable drawable) {
        if (this.dak == null) {
            return;
        }
        this.dak.setBackgroundDrawable(drawable);
    }

    @Override // def.bkf.a
    public void h(com.airbnb.lottie.f fVar) {
        if (this.dal == null) {
            return;
        }
        eT(true);
        this.dal.setRepeatCount(-1);
        this.dal.o(true);
        this.dal.setComposition(fVar);
        this.dal.bd();
    }

    @Override // def.bkf.a
    public void eR(boolean z) {
        this.dag.setVisibility(z ? 0 : 8);
    }

    @Override // def.bkf.a
    public void iG(String str) {
        this.mDialog = new PromptDialog.a(getContext()).nR(b.h.weather_birthday_wishes).n(str).a(b.n.confirm, (DialogInterface.OnClickListener) null).eJ(true).a(new DialogInterface.OnDismissListener() { // from class: def.-$$Lambda$bkc$EqRyyZegaqFe2pidkavqaT5CBFM
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                bkc.this.d(dialogInterface);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d(DialogInterface dialogInterface) {
        eT(false);
        eU(true);
        this.mDialog = null;
    }

    @Override // def.bkf.a
    public void eS(boolean z) {
        eT(z);
        eU(z);
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b, android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(View view) {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
            this.mDialog = null;
        }
        super.onViewDetachedFromWindow(view);
    }

    private void eT(boolean z) {
        if (this.dal == null) {
            return;
        }
        this.dal.setVisibility(z ? 0 : 8);
        if (z || !this.dal.isAnimating()) {
            return;
        }
        this.dal.bh();
        this.dal.setImageDrawable(null);
    }

    private void eU(boolean z) {
        if (this.dam == null) {
            return;
        }
        this.dam.setVisibility(z ? 0 : 8);
    }

    public void eV(boolean z) {
        this.daj.setVisibility(z ? 0 : 8);
        this.dac.setVisibility(z ? 8 : 0);
        this.daf.setVisibility(z ? 8 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void avI() {
        eV(false);
        ((bki) this.daN).awh();
    }
}
