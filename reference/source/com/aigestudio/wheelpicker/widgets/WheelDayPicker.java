package com.aigestudio.wheelpicker.widgets;

import android.content.Context;
import android.util.AttributeSet;
import com.aigestudio.wheelpicker.WheelPicker;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class WheelDayPicker extends WheelPicker implements b {
    private static final Map<Integer, List<Integer>> ec = new HashMap();
    private int dZ;
    private int ea;
    private Calendar ed;
    private int ee;

    public WheelDayPicker(Context context) {
        this(context, null);
    }

    public WheelDayPicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.ed = Calendar.getInstance();
        this.dZ = this.ed.get(1);
        this.ea = this.ed.get(2);
        aS();
        this.ee = this.ed.get(5);
        aT();
    }

    private void aS() {
        this.ed.set(1, this.dZ);
        this.ed.set(2, this.ea);
        int actualMaximum = this.ed.getActualMaximum(5);
        List<Integer> list = ec.get(Integer.valueOf(actualMaximum));
        if (list == null) {
            list = new ArrayList<>();
            for (int i = 1; i <= actualMaximum; i++) {
                list.add(Integer.valueOf(i));
            }
            ec.put(Integer.valueOf(actualMaximum), list);
        }
        super.setData(list);
    }

    private void aT() {
        setSelectedItemPosition(this.ee - 1);
    }

    @Override // com.aigestudio.wheelpicker.WheelPicker, com.aigestudio.wheelpicker.c
    public void setData(List list) {
        throw new UnsupportedOperationException("You can not invoke setData in WheelDayPicker");
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getSelectedDay() {
        return this.ee;
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setSelectedDay(int i) {
        this.ee = i;
        aT();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getCurrentDay() {
        return Integer.valueOf(String.valueOf(getData().get(getCurrentItemPosition()))).intValue();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setYearAndMonth(int i, int i2) {
        this.dZ = i;
        this.ea = i2 - 1;
        aS();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getYear() {
        return this.dZ;
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setYear(int i) {
        this.dZ = i;
        aS();
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public int getMonth() {
        return this.ea;
    }

    @Override // com.aigestudio.wheelpicker.widgets.b
    public void setMonth(int i) {
        this.ea = i - 1;
        aS();
    }
}
