package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.graphics.Color;
import android.os.Bundle;
import android.support.annotation.ColorInt;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.providers.IFloatBallProvider;
import com.mimikko.mimikkoui.toolkit.widget.SwitchButton;
import com.mimikko.mimikkoui.ui_toolkit_library.view.ThemeCircleView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.bgt;
import def.bhk;
import def.bhs;
import def.bja;
import def.ec;
import def.ff;

@ff(path = "/launcher_settings/float_ball")
/* loaded from: classes.dex */
public class FloatBallSettingActivity extends BaseSkinActivity {
    private static final String TAG = "FloatBallSettingActivit";
    private IFloatBallProvider cbf;
    private SwitchButton cbg;
    private LinearLayout cbh;

    @ColorInt
    private int cbi;
    private View cbj;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_float_ball_setting;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        super.o(bundle);
        eP(true);
        this.cbf = (IFloatBallProvider) ec.k(IFloatBallProvider.class);
        this.cbg = (SwitchButton) findViewById(b.i.switch_button);
        findViewById(b.i.switch_float_ball).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.-$$Lambda$FloatBallSettingActivity$NvZT0LOd3F9Hig0MOKF2TcOkVQ8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                FloatBallSettingActivity.this.aK(view);
            }
        });
        if (this.cbf != null) {
            this.cbg.setChecked(this.cbf.dO(this));
            this.cbi = this.cbf.dQ(this);
        }
        bhs.a(this.cbg, bja.auY().getSkinThemeColor(), !bja.auY().avd());
        this.cbh = (LinearLayout) findViewById(b.i.theme_colors_container);
        for (String str : getResources().getStringArray(b.c.float_ball_theme_colors)) {
            ThemeCircleView themeCircleView = new ThemeCircleView(this);
            int parseColor = Color.parseColor(str);
            themeCircleView.setPaintColor(parseColor);
            themeCircleView.setIsShowOut(parseColor == this.cbi);
            themeCircleView.setOnClickListener(this);
            this.cbh.addView(themeCircleView);
        }
        FrameLayout frameLayout = (FrameLayout) findViewById(b.i.preview_container);
        if (this.cbf != null) {
            this.cbj = this.cbf.b(this, frameLayout);
            if (this.cbj != null) {
                int gl = (int) (bhk.gl(this) * 0.15f);
                frameLayout.setPadding(gl, bgt.dip2px(this, 20.0f), gl, bgt.dip2px(this, 20.0f));
                this.cbf.p(this.cbj, this.cbi);
                frameLayout.addView(this.cbj);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        if (this.cbf == null || !this.cbf.dP(this)) {
            return;
        }
        this.cbg.setChecked(!this.cbg.isChecked());
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, android.view.View.OnClickListener
    public void onClick(View view) {
        int paintColor;
        if (!(view instanceof ThemeCircleView) || this.cbi == (paintColor = ((ThemeCircleView) view).getPaintColor())) {
            return;
        }
        this.cbi = paintColor;
        aep();
        if (this.cbf != null) {
            this.cbf.v(this, paintColor);
            if (this.cbj != null) {
                this.cbf.p(this.cbj, this.cbi);
            }
        }
    }

    private void aep() {
        int childCount = this.cbh.getChildCount();
        for (int i = 0; i < childCount; i++) {
            ThemeCircleView themeCircleView = (ThemeCircleView) this.cbh.getChildAt(i);
            themeCircleView.setIsShowOut(themeCircleView.getPaintColor() == this.cbi);
        }
    }
}
