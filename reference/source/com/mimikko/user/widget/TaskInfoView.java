package com.mimikko.user.widget;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.mimikko.user.b;

/* loaded from: classes2.dex */
public class TaskInfoView extends FrameLayout {
    TextView dvR;
    TextView dvS;
    TextView dvT;

    public TaskInfoView(@NonNull Context context) {
        this(context, null);
    }

    public TaskInfoView(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public TaskInfoView(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        cB(context);
    }

    private void cB(Context context) {
        View inflate = LayoutInflater.from(context).inflate(b.l.layout_task_info, (ViewGroup) this, false);
        this.dvR = (TextView) inflate.findViewById(b.i.tv_align_top);
        this.dvS = (TextView) inflate.findViewById(b.i.tv_align_center);
        this.dvT = (TextView) inflate.findViewById(b.i.tv_align_bottom);
        addView(inflate);
    }

    public void setTopText(String str) {
        this.dvR.setText(str);
    }

    public void setCenterText(String str) {
        this.dvS.setText(str);
    }

    public void setBottomText(String str) {
        this.dvT.setText(str);
    }
}
