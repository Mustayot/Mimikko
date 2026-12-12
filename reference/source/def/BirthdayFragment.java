/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awj
 * 原始类名 : BirthdayFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Color;
import android.view.View;
import com.aigestudio.wheelpicker.WheelPicker;
import com.aigestudio.wheelpicker.widgets.WheelDatePicker;
import com.mimikko.mimikkoui.feature_launcher_init.activity.GuideActivity;
import def.R;
import DoubleSupplier.reactivex.functions.Consumer;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/* compiled from: BirthdayFragment.java */
/* loaded from: classes3.dex */
public class BirthdayFragment extends BaseFragment {
    awr bYt;
    private final int bYw = 3;
    private final int bYx = 5;
    WheelDatePicker bYy;

    @Override // def.awi
    protected int adg() {
        return awf.l.fragment_new_birthday;
    }

    @Override // def.awi
    protected void aV(View view) {
        super.aV(view);
        this.bYt = ((GuideActivity) getActivity()).adc();
        this.bYy = (WheelDatePicker) view.findViewById(awf.i.picker_birthday);
    }

    @Override // def.awi
    protected void aW(View view) {
        super.aW(view);
        adi();
        ZR();
    }

    private void ZR() {
        kg(awf.i.btn_birthday_next).subscribe(new Consumer() { // from class: def.-$$Lambda$awj$8V1ths-uEgM4ul7KgBFJAERH7rQ
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awj.this.at(obj);
            }
        });
        kg(awf.i.btn_birthday_back).subscribe(new Consumer() { // from class: def.-$$Lambda$awj$zcgJaEq7wVqPm-aazNUtkNvWw_U
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                awj.this.as(obj);
            }
        });
        this.bYy.setOnDateSelectedListener(new WheelDatePicker.a() { // from class: def.-$$Lambda$awj$BpZI2Ahkxy4ndQ4k44_Su_A0HSA
            @Override // com.aigestudio.wheelpicker.widgets.WheelDatePicker.a
            public final void onDateSelected(WheelDatePicker wheelDatePicker, Date date) {
                awj.this.a(wheelDatePicker, date);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void at(Object obj) throws Exception {
        this.bYt.setCurrentItem(4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void as(Object obj) throws Exception {
        this.bYt.setCurrentItem(2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(WheelDatePicker wheelDatePicker, Date date) {
        this.bYt.d(date);
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (z) {
            this.bYt.ki(3);
            Calendar g = bgs.g(getContext(), this.bYt.adv(), awf.m.dateformat_date_with_year_zh);
            this.bYy.setSelectedYear(g.get(1));
            this.bYy.setSelectedMonth(g.get(2) + 1);
            this.bYy.setSelectedDay(g.get(5));
        }
    }

    private void adi() {
        this.bYy.setCurved(true);
        this.bYy.setAtmospheric(true);
        this.bYy.setCyclic(false);
        this.bYy.setYearFrame(1900, Calendar.getInstance(Locale.getDefault()).get(1));
        this.bYy.setItemTextColor(Color.parseColor("#80ffffff"));
        this.bYy.setVisibleItemCount(5);
        this.bYy.setItemTextSize(getResources().getDimensionPixelSize(awf.g.seleted_date_text_size));
        this.bYy.setSelectedItemTextColor(getResources().getColor(awf.f.textColorWhite));
        this.bYy.getTextViewYear().setTextColor(getResources().getColor(awf.f.textColorWhite));
        this.bYy.getTextViewMonth().setTextColor(getResources().getColor(awf.f.textColorWhite));
        this.bYy.getTextViewDay().setTextColor(getResources().getColor(awf.f.textColorWhite));
        a(this.bYy.getWheelYearPicker());
        a(this.bYy.getWheelMonthPicker());
        a(this.bYy.getWheelDayPicker());
    }

    public void a(WheelPicker wheelPicker) {
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(awf.g.common_padding);
        wheelPicker.setPadding(wheelPicker.getPaddingLeft() + dimensionPixelSize, wheelPicker.getPaddingTop(), wheelPicker.getPaddingRight() + dimensionPixelSize, wheelPicker.getPaddingBottom());
    }
}
