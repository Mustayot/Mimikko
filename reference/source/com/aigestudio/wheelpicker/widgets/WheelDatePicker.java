package com.aigestudio.wheelpicker.widgets;

import android.content.Context;
import android.graphics.Typeface;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.aigestudio.wheelpicker.WheelPicker;
import com.aigestudio.wheelpicker.d;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
public class WheelDatePicker extends LinearLayout implements WheelPicker.a, com.aigestudio.wheelpicker.b, com.aigestudio.wheelpicker.c, com.aigestudio.wheelpicker.widgets.a, b, c, d {
    private static final SimpleDateFormat dR = new SimpleDateFormat("yyyy-M-d", Locale.getDefault());
    private WheelYearPicker dS;
    private WheelMonthPicker dT;
    private WheelDayPicker dU;
    private a dV;
    private TextView dW;
    private TextView dX;
    private TextView dY;
    private int dZ;
    private int ea;
    private int eb;

    public interface a {
        void onDateSelected(WheelDatePicker wheelDatePicker, Date date);
    }

    public WheelDatePicker(Context context) {
        this(context, null);
    }

    public WheelDatePicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        LayoutInflater.from(context).inflate(d.e.view_wheel_date_picker, this);
        this.dS = (WheelYearPicker) findViewById(d.C0005d.wheel_date_picker_year);
        this.dT = (WheelMonthPicker) findViewById(d.C0005d.wheel_date_picker_month);
        this.dU = (WheelDayPicker) findViewById(d.C0005d.wheel_date_picker_day);
        this.dS.setOnItemSelectedListener(this);
        this.dT.setOnItemSelectedListener(this);
        this.dU.setOnItemSelectedListener(this);
        aR();
        this.dT.setMaximumWidthText("00");
        this.dU.setMaximumWidthText("00");
        this.dW = (TextView) findViewById(d.C0005d.wheel_date_picker_year_tv);
        this.dX = (TextView) findViewById(d.C0005d.wheel_date_picker_month_tv);
        this.dY = (TextView) findViewById(d.C0005d.wheel_date_picker_day_tv);
        this.dZ = this.dS.getCurrentYear();
        this.ea = this.dT.getCurrentMonth();
        this.eb = this.dU.getCurrentDay();
    }

    private void aR() {
        String valueOf = String.valueOf(this.dS.getData().get(r0.size() - 1));
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < valueOf.length(); i++) {
            sb.append("0");
        }
        this.dS.setMaximumWidthText(sb.toString());
    }

    @Override // com.aigestudio.wheelpicker.WheelPicker.a
    public void onItemSelected(WheelPicker wheelPicker, Object obj, int i) {
        if (wheelPicker.getId() == d.C0005d.wheel_date_picker_year) {
            this.dZ = ((Integer) obj).intValue();
            this.dU.setYear(this.dZ);
        } else if (wheelPicker.getId() == d.C0005d.wheel_date_picker_month) {
            this.ea = ((Integer) obj).intValue();
            this.dU.setMonth(this.ea);
        }
        this.eb = this.dU.getCurrentDay();
        String str = this.dZ + "-" + this.ea + "-" + this.eb;
        if (this.dV != null) {
            try {
                this.dV.onDateSelected(this, dR.parse(str));
            } catch (ParseException e) {
                e.printStackTrace();
            }
        }
    }

    @Override // com.aigestudio.wheelpicker.b
    public void setDebug(boolean z) {
        this.dS.setDebug(z);
        this.dT.setDebug(z);
        this.dU.setDebug(z);
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getVisibleItemCount() {
        if (this.dS.getVisibleItemCount() == this.dT.getVisibleItemCount() && this.dT.getVisibleItemCount() == this.dU.getVisibleItemCount()) {
            return this.dS.getVisibleItemCount();
        }
        throw new ArithmeticException("Can not get visible item count correctly fromWheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setVisibleItemCount(int i) {
        this.dS.setVisibleItemCount(i);
        this.dT.setVisibleItemCount(i);
        this.dU.setVisibleItemCount(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aE() {
        return this.dS.aE() && this.dT.aE() && this.dU.aE();
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCyclic(boolean z) {
        this.dS.setCyclic(z);
        this.dT.setCyclic(z);
        this.dU.setCyclic(z);
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setOnItemSelectedListener(WheelPicker.a aVar) {
        throw new UnsupportedOperationException("You can not set OnItemSelectedListener forWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public int getSelectedItemPosition() {
        throw new UnsupportedOperationException("You can not get position of selected item fromWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setSelectedItemPosition(int i) {
        throw new UnsupportedOperationException("You can not set position of selected item forWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public int getCurrentItemPosition() {
        throw new UnsupportedOperationException("You can not get position of current item fromWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public List getData() {
        throw new UnsupportedOperationException("You can not get data source from WheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setData(List list) {
        throw new UnsupportedOperationException("You don't need to set data source forWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setSameWidth(boolean z) {
        throw new UnsupportedOperationException("You don't need to set same width forWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public boolean aF() {
        throw new UnsupportedOperationException("You don't need to set same width forWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setOnWheelChangeListener(WheelPicker.b bVar) {
        throw new UnsupportedOperationException("WheelDatePicker unsupport setOnWheelChangeListener");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public String getMaximumWidthText() {
        throw new UnsupportedOperationException("You can not get maximum width text fromWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setMaximumWidthText(String str) {
        throw new UnsupportedOperationException("You don't need to set maximum width text forWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public int getMaximumWidthTextPosition() {
        throw new UnsupportedOperationException("You can not get maximum width text positionfrom WheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setMaximumWidthTextPosition(int i) {
        throw new UnsupportedOperationException("You don't need to set maximum width textposition for WheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getSelectedItemTextColor() {
        if (this.dS.getSelectedItemTextColor() == this.dT.getSelectedItemTextColor() && this.dT.getSelectedItemTextColor() == this.dU.getSelectedItemTextColor()) {
            return this.dS.getSelectedItemTextColor();
        }
        throw new RuntimeException("Can not get color of selected item text correctly fromWheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setSelectedItemTextColor(int i) {
        this.dS.setSelectedItemTextColor(i);
        this.dT.setSelectedItemTextColor(i);
        this.dU.setSelectedItemTextColor(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getItemTextColor() {
        if (this.dS.getItemTextColor() == this.dT.getItemTextColor() && this.dT.getItemTextColor() == this.dU.getItemTextColor()) {
            return this.dS.getItemTextColor();
        }
        throw new RuntimeException("Can not get color of item text correctly fromWheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setItemTextColor(int i) {
        this.dS.setItemTextColor(i);
        this.dT.setItemTextColor(i);
        this.dU.setItemTextColor(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getItemTextSize() {
        if (this.dS.getItemTextSize() == this.dT.getItemTextSize() && this.dT.getItemTextSize() == this.dU.getItemTextSize()) {
            return this.dS.getItemTextSize();
        }
        throw new RuntimeException("Can not get size of item text correctly fromWheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setItemTextSize(int i) {
        this.dS.setItemTextSize(i);
        this.dT.setItemTextSize(i);
        this.dU.setItemTextSize(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getItemSpace() {
        if (this.dS.getItemSpace() == this.dT.getItemSpace() && this.dT.getItemSpace() == this.dU.getItemSpace()) {
            return this.dS.getItemSpace();
        }
        throw new RuntimeException("Can not get item space correctly from WheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setItemSpace(int i) {
        this.dS.setItemSpace(i);
        this.dT.setItemSpace(i);
        this.dU.setItemSpace(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setIndicator(boolean z) {
        this.dS.setIndicator(z);
        this.dT.setIndicator(z);
        this.dU.setIndicator(z);
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aG() {
        return this.dS.aG() && this.dT.aG() && this.dU.aG();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getIndicatorSize() {
        if (this.dS.getIndicatorSize() == this.dT.getIndicatorSize() && this.dT.getIndicatorSize() == this.dU.getIndicatorSize()) {
            return this.dS.getIndicatorSize();
        }
        throw new RuntimeException("Can not get indicator size correctly from WheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setIndicatorSize(int i) {
        this.dS.setIndicatorSize(i);
        this.dT.setIndicatorSize(i);
        this.dU.setIndicatorSize(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getIndicatorColor() {
        if (this.dS.getCurtainColor() == this.dT.getCurtainColor() && this.dT.getCurtainColor() == this.dU.getCurtainColor()) {
            return this.dS.getCurtainColor();
        }
        throw new RuntimeException("Can not get indicator color correctly from WheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setIndicatorColor(int i) {
        this.dS.setIndicatorColor(i);
        this.dT.setIndicatorColor(i);
        this.dU.setIndicatorColor(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCurtain(boolean z) {
        this.dS.setCurtain(z);
        this.dT.setCurtain(z);
        this.dU.setCurtain(z);
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aH() {
        return this.dS.aH() && this.dT.aH() && this.dU.aH();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getCurtainColor() {
        if (this.dS.getCurtainColor() == this.dT.getCurtainColor() && this.dT.getCurtainColor() == this.dU.getCurtainColor()) {
            return this.dS.getCurtainColor();
        }
        throw new RuntimeException("Can not get curtain color correctly from WheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCurtainColor(int i) {
        this.dS.setCurtainColor(i);
        this.dT.setCurtainColor(i);
        this.dU.setCurtainColor(i);
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setAtmospheric(boolean z) {
        this.dS.setAtmospheric(z);
        this.dT.setAtmospheric(z);
        this.dU.setAtmospheric(z);
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aI() {
        return this.dS.aI() && this.dT.aI() && this.dU.aI();
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aJ() {
        return this.dS.aJ() && this.dT.aJ() && this.dU.aJ();
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCurved(boolean z) {
        this.dS.setCurved(z);
        this.dT.setCurved(z);
        this.dU.setCurved(z);
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public int getItemAlign() {
        throw new UnsupportedOperationException("You can not get item align from WheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    @Deprecated
    public void setItemAlign(int i) {
        throw new UnsupportedOperationException("You don't need to set item align forWheelDatePicker");
    }

    @Override // com.aigestudio.wheelpicker.c
    public Typeface getTypeface() {
        if (this.dS.getTypeface().equals(this.dT.getTypeface()) && this.dT.getTypeface().equals(this.dU.getTypeface())) {
            return this.dS.getTypeface();
        }
        throw new RuntimeException("Can not get typeface correctly from WheelDatePicker!");
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setTypeface(Typeface typeface) {
        this.dS.setTypeface(typeface);
        this.dT.setTypeface(typeface);
        this.dU.setTypeface(typeface);
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public void setOnDateSelectedListener(a aVar) {
        this.dV = aVar;
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public Date getCurrentDate() {
        try {
            return dR.parse(this.dZ + "-" + this.ea + "-" + this.eb);
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public int getItemAlignYear() {
        return this.dS.getItemAlign();
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public void setItemAlignYear(int i) {
        this.dS.setItemAlign(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public int getItemAlignMonth() {
        return this.dT.getItemAlign();
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public void setItemAlignMonth(int i) {
        this.dT.setItemAlign(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public int getItemAlignDay() {
        return this.dU.getItemAlign();
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public void setItemAlignDay(int i) {
        this.dU.setItemAlign(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public WheelYearPicker getWheelYearPicker() {
        return this.dS;
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public WheelMonthPicker getWheelMonthPicker() {
        return this.dT;
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public WheelDayPicker getWheelDayPicker() {
        return this.dU;
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public TextView getTextViewYear() {
        return this.dW;
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public TextView getTextViewMonth() {
        return this.dX;
    }

    @Override // com.aigestudio.wheelpicker.widgets.a
    public TextView getTextViewDay() {
        return this.dY;
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public void setYearFrame(int i, int i2) {
        this.dS.setYearFrame(i, i2);
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public int getYearStart() {
        return this.dS.getYearStart();
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public void setYearStart(int i) {
        this.dS.setYearStart(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public int getYearEnd() {
        return this.dS.getYearEnd();
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public void setYearEnd(int i) {
        this.dS.setYearEnd(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public int getSelectedYear() {
        return this.dS.getSelectedYear();
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public void setSelectedYear(int i) {
        this.dZ = i;
        this.dS.setSelectedYear(i);
        this.dU.setYear(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.d
    public int getCurrentYear() {
        return this.dS.getCurrentYear();
    }

    @Override // com.aigestudio.wheelpicker.widgets.c
    public int getSelectedMonth() {
        return this.dT.getSelectedMonth();
    }

    @Override // com.aigestudio.wheelpicker.widgets.c
    public void setSelectedMonth(int i) {
        this.ea = i;
        this.dT.setSelectedMonth(i);
        this.dU.setMonth(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.c
    public int getCurrentMonth() {
        return this.dT.getCurrentMonth();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getSelectedDay() {
        return this.dU.getSelectedDay();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setSelectedDay(int i) {
        this.eb = i;
        this.dU.setSelectedDay(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getCurrentDay() {
        return this.dU.getCurrentDay();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setYearAndMonth(int i, int i2) {
        this.dZ = i;
        this.ea = i2;
        this.dS.setSelectedYear(i);
        this.dT.setSelectedMonth(i2);
        this.dU.setYearAndMonth(i, i2);
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getYear() {
        return getSelectedYear();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setYear(int i) {
        this.dZ = i;
        this.dS.setSelectedYear(i);
        this.dU.setYear(i);
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getMonth() {
        return getSelectedMonth();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setMonth(int i) {
        this.ea = i;
        this.dT.setSelectedMonth(i);
        this.dU.setMonth(i);
    }
}
