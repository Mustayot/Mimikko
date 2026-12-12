package com.mimikko.mimikkoui.desktopresolver.guide.activity;

import android.app.Activity;
import android.view.View;
import android.view.WindowManager;
import com.mimikko.mimikkoui.desktopresolver.d;
import def.avg;
import def.avh;
import java.util.ArrayList;

/* compiled from: SetDefDskGuideController.java */
/* loaded from: classes.dex */
public class a {
    private Activity bUp;

    protected WindowManager.LayoutParams a(WindowManager.LayoutParams layoutParams) {
        return layoutParams;
    }

    protected int getGravity() {
        return 51;
    }

    public a(Activity activity) {
        this.bUp = activity;
    }

    protected View aaz() {
        ArrayList<avg> arrayList = new ArrayList<>();
        arrayList.add(new avg(d.b.mimikkoui_resolver_guide_step_first, d.e.select, d.b.i_mimikkoui_push, d.e.app_name));
        arrayList.add(new avg(d.b.mimikkoui_resolver_guide_step_second, d.e.mimikko_default_set_select_back));
        avh avhVar = new avh(this.bUp);
        avhVar.s(arrayList);
        return avhVar.aaz();
    }
}
