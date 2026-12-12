package com.mimikko.user.function.skin;

import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.view.View;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.SeekBar;
import com.mimikko.common.utils.e;
import com.mimikko.mimikkoui.ui_toolkit_library.view.DiyImageView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.ThemeCircleView;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity;
import com.mimikko.user.b;
import com.mimikko.user.function.skin.a;
import def.blp;
import def.ff;
import io.reactivex.functions.Consumer;

@ff(path = "/user/skin/custom")
/* loaded from: classes2.dex */
public class CustomSkinActivity extends MvpActivity<b> implements a.b {
    private static final String TAG = "CustomSkinActivity";
    private SeekBar dtd;
    private SeekBar dte;
    private ImageView dtf;
    private DiyImageView dtg;
    private LinearLayout dth;
    private HorizontalScrollView dti;
    private ProgressBar dtj;
    private int themeColor = 0;
    SeekBar.OnSeekBarChangeListener dtk = new SeekBar.OnSeekBarChangeListener() { // from class: com.mimikko.user.function.skin.CustomSkinActivity.1
        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            if (seekBar != CustomSkinActivity.this.dtd) {
                if (seekBar == CustomSkinActivity.this.dte) {
                    CustomSkinActivity.this.pk(i);
                    return;
                }
                return;
            }
            CustomSkinActivity.this.pj(i);
        }
    };

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_custom_skin;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        c(this.dtd, i);
        c(this.dte, i);
    }

    private void c(SeekBar seekBar, int i) {
        LayerDrawable layerDrawable = (LayerDrawable) seekBar.getProgressDrawable();
        layerDrawable.getDrawable(0).setColorFilter(getResources().getColor(b.f.switchBarBackgroundOff_custom), PorterDuff.Mode.SRC);
        layerDrawable.getDrawable(1).setColorFilter(i, PorterDuff.Mode.SRC);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity
    /* renamed from: aBN, reason: merged with bridge method [inline-methods] */
    public b acj() {
        return new b();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        this.dtg = (DiyImageView) kf(b.i.iv_bg);
        this.dtf = (ImageView) kf(b.i.iv_change);
        this.dtd = (SeekBar) kf(b.i.sb_alpha);
        this.dte = (SeekBar) kf(b.i.sb_fuzzy);
        this.dth = (LinearLayout) kf(b.i.ll_theme_container);
        this.dti = (HorizontalScrollView) kf(b.i.hori_scroll);
        this.dtj = (ProgressBar) kf(b.i.pb_loading);
        getWindow().getDecorView().post(new Runnable() { // from class: com.mimikko.user.function.skin.-$$Lambda$CustomSkinActivity$PlZKGrfp88_yy0lhZV0wmmOxyEE
            @Override // java.lang.Runnable
            public final void run() {
                CustomSkinActivity.this.acc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acc() {
        blp.ap(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        ahA();
        eP(true);
        b(b.q.skin_menu_text, new View.OnClickListener() { // from class: com.mimikko.user.function.skin.-$$Lambda$CustomSkinActivity$h3netIJshG7wOjquGXrfyEH_C_A
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CustomSkinActivity.this.cI(view);
            }
        });
        e.g(this, "android.permission.WRITE_EXTERNAL_STORAGE");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cI(View view) {
        aBO();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bh(Object obj) throws Exception {
        ((b) this.cYO).aBV();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        kg(b.i.btn_change_bg).subscribe(new Consumer() { // from class: com.mimikko.user.function.skin.-$$Lambda$CustomSkinActivity$VIiR-VEVvpyEHopeBEAwbSxtmx8
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                CustomSkinActivity.this.bh(obj);
            }
        });
        this.dtd.setOnSeekBarChangeListener(this.dtk);
        this.dte.setOnSeekBarChangeListener(this.dtk);
        ((b) this.cYO).init();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, android.view.View.OnClickListener
    public void onClick(View view) {
        if (view instanceof ThemeCircleView) {
            v(((ThemeCircleView) view).getPaintColor(), false);
        }
    }

    public void aBO() {
        if (e.checkPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE")) {
            BitmapDrawable bitmapDrawable = (BitmapDrawable) this.dtg.getBackground();
            Bitmap bitmap = bitmapDrawable != null ? bitmapDrawable.getBitmap() : null;
            if (bitmap == null) {
                return;
            }
            ((b) this.cYO).a(bitmap, this.dtd.getProgress(), this.dte.getProgress(), this.themeColor, true);
            return;
        }
        fB(getString(b.q.msg_need_premission));
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void ph(int i) {
        this.dtd.setProgress(i);
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void pi(int i) {
        this.dte.setProgress(i);
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void setThemeColor(int i) {
        this.themeColor = i;
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void setBackgroundDrawable(Drawable drawable) {
        this.dtg.setBackground(drawable);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void onFinish() {
        finish();
    }

    @Override // com.mimikko.user.function.skin.a.b
    public int aBP() {
        return this.dtd.getProgress();
    }

    @Override // com.mimikko.user.function.skin.a.b
    public int aBQ() {
        return this.dte.getProgress();
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void pj(int i) {
        this.dtg.setBackgroundAlpha(i + 51);
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void pk(int i) {
        ((b) this.cYO).pl(i);
    }

    private void ahA() {
        for (String str : getResources().getStringArray(b.c.ThemeColors)) {
            ThemeCircleView themeCircleView = new ThemeCircleView(this);
            themeCircleView.setOnClickListener(this);
            themeCircleView.setPaintColor(Color.parseColor(str));
            this.dth.addView(themeCircleView);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            v(this.themeColor, true);
        }
    }

    private void v(int i, boolean z) {
        for (int i2 = 0; i2 < this.dth.getChildCount(); i2++) {
            View childAt = this.dth.getChildAt(i2);
            if (childAt instanceof ThemeCircleView) {
                ThemeCircleView themeCircleView = (ThemeCircleView) childAt;
                if (i == themeCircleView.getPaintColor()) {
                    this.dtf.setColorFilter(i);
                    themeCircleView.setIsShowOut(true);
                    this.themeColor = i;
                    if (z) {
                        this.dti.scrollTo((int) themeCircleView.getX(), 0);
                    }
                } else {
                    themeCircleView.setIsShowOut(false);
                }
            }
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i != 200 || intent == null) {
            return;
        }
        ((b) this.cYO).u(intent);
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void aBR() {
        this.dtg.setBackground(null);
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void aBS() {
        if (this.dtj != null) {
            this.dtj.setVisibility(0);
        }
    }

    @Override // com.mimikko.user.function.skin.a.b
    public boolean aBT() {
        return this.dtj.getVisibility() == 0;
    }

    @Override // com.mimikko.user.function.skin.a.b
    public void aBU() {
        if (this.dtj != null) {
            this.dtj.setVisibility(8);
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.MvpActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        aBU();
    }
}
