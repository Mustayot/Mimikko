package com.mimikko.schedule.view;

import android.content.Context;
import android.graphics.RectF;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.widget.LinearLayout;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.schedule.c;
import def.bja;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
public class WeekRepeatPicker extends LinearLayout implements View.OnTouchListener {
    private static final int DIRECTION_LEFT = 0;
    private static final int DIRECTION_RIGHT = 1;
    private static final int dfd = -1;
    private List<CircleBackgroundButton> dfe;
    private float dff;
    private float dfg;
    private int dfh;
    private int dfi;
    private boolean dfj;
    private int direction;
    private List<a> listeners;
    private int status;

    public interface a {
        void onPicked(int i);
    }

    public WeekRepeatPicker(Context context) {
        super(context);
        this.dfe = new ArrayList();
        this.listeners = new ArrayList();
        this.dff = 0.0f;
        this.dfg = 0.0f;
        this.status = ScheduleUtils.WEEKDAY_EVERY_DAY;
        this.dfh = this.status;
        this.dfi = 0;
        this.dfj = false;
        this.direction = -1;
        init();
    }

    public WeekRepeatPicker(Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        this.dfe = new ArrayList();
        this.listeners = new ArrayList();
        this.dff = 0.0f;
        this.dfg = 0.0f;
        this.status = ScheduleUtils.WEEKDAY_EVERY_DAY;
        this.dfh = this.status;
        this.dfi = 0;
        this.dfj = false;
        this.direction = -1;
        init();
    }

    private void init() {
        inflate(getContext(), c.l.widget_week_repeat_picker, this);
        for (int i = 0; i < getChildCount(); i++) {
            CircleBackgroundButton circleBackgroundButton = (CircleBackgroundButton) getChildAt(i);
            circleBackgroundButton.setOnTouchListener(this);
            this.dfe.add(circleBackgroundButton);
            circleBackgroundButton.setBgColor(ContextCompat.getColor(getContext(), c.f.schedule_circle_button_bg));
            circleBackgroundButton.setTextColor(-1);
        }
    }

    private void e(RectF rectF) {
        int i = this.dfh;
        RectF rectF2 = new RectF();
        for (int i2 = 0; i2 < this.dfe.size(); i2++) {
            CircleBackgroundButton circleBackgroundButton = this.dfe.get(i2);
            ScheduleUtils.WeekDay weekDay = ScheduleUtils.getWeekDay(i2);
            boolean status = ScheduleUtils.getStatus(this.dfh, weekDay);
            if (i2 != this.dfi) {
                rectF2.set(circleBackgroundButton.getLeft(), 0.0f, circleBackgroundButton.getRight(), getMeasuredHeight());
                if ((ScheduleUtils.getStatus(this.status, weekDay) ^ status) ^ rectF2.intersect(rectF)) {
                    this.dfh = ScheduleUtils.changeStatus(this.dfh, weekDay, !status);
                    a(circleBackgroundButton, status);
                }
            } else if (this.dfj) {
                this.dfh = ScheduleUtils.changeStatus(this.dfh, weekDay, !status);
                a(circleBackgroundButton, status);
            }
        }
        if (i != this.dfh) {
            Log.i("Status", Integer.toHexString(this.dfh));
        }
    }

    private void a(CircleBackgroundButton circleBackgroundButton, boolean z) {
        if ((ScheduleUtils.WeekDay.values()[this.dfi].getMask() & this.dfh) > 0) {
            circleBackgroundButton.setBgColor(bja.auY().getSkinThemeColor());
            circleBackgroundButton.setTextColor(-1);
        } else {
            circleBackgroundButton.setBgColor(ContextCompat.getColor(getContext(), c.f.schedule_circle_button_bg));
        }
    }

    public void oE(int i) {
        ScheduleUtils.WeekDay[] values = ScheduleUtils.WeekDay.values();
        this.status = i;
        this.dfh = i;
        int length = values.length;
        for (int i2 = 0; i2 < length; i2++) {
            if ((values[i2].getMask() & i) > 0) {
                CircleBackgroundButton circleBackgroundButton = this.dfe.get(i2);
                circleBackgroundButton.setBgColor(bja.auY().getSkinThemeColor());
                circleBackgroundButton.setTextColor(-1);
            }
        }
    }

    public void a(a aVar) {
        if (this.listeners.contains(aVar)) {
            return;
        }
        this.listeners.add(aVar);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x00ad, code lost:
    
        return true;
     */
    @Override // android.view.View.OnTouchListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouch(View view, MotionEvent motionEvent) {
        this.dfi = this.dfe.indexOf(view);
        int left = view.getLeft();
        int top = view.getTop();
        switch (motionEvent.getAction()) {
            case 0:
                this.dff = left + motionEvent.getX();
                this.dfg = top + motionEvent.getY();
                this.dfj = true;
                this.direction = -1;
                e(new RectF());
                break;
            case 1:
                this.status = this.dfh;
                if (!this.listeners.isEmpty()) {
                    Iterator<a> it = this.listeners.iterator();
                    while (it.hasNext()) {
                        it.next().onPicked(this.status);
                    }
                    break;
                }
                break;
            case 2:
                float x = left + motionEvent.getX();
                float y = top + motionEvent.getY();
                float min = Math.min(x, this.dff);
                float min2 = Math.min(y, this.dfg);
                float max = Math.max(x, this.dff);
                float max2 = Math.max(y, this.dfg);
                boolean z = false;
                int i = x > this.dff ? 1 : x < this.dff ? 0 : -1;
                if (i != this.direction && this.direction != -1) {
                    z = true;
                }
                this.dfj = z;
                this.direction = i;
                e(new RectF(min, min2, max, max2));
                break;
            case 3:
                this.dfh = this.status;
                break;
        }
    }
}
