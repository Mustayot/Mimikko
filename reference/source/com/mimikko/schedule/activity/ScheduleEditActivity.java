package com.mimikko.schedule.activity;

import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.v4.app.ActivityCompat;
import android.support.v4.content.ContextCompat;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.BounceInterpolator;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RadioButton;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.aigestudio.wheelpicker.widgets.WheelDatePicker;
import com.mimikko.common.ui.settinglist.ListItem;
import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import com.mimikko.mimikkoui.schedule_library.enums.RingType;
import com.mimikko.mimikkoui.schedule_library.enums.ScheduleType;
import com.mimikko.mimikkoui.schedule_library.utils.DateUtils;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.mimikkoui.toolkit.widget.SwitchButton;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.schedule.c;
import com.mimikko.schedule.utils.audiopicker.AudioFile;
import com.mimikko.schedule.utils.audiopicker.AudioPickActivity;
import com.mimikko.schedule.utils.audiopicker.d;
import com.mimikko.schedule.view.WeekRepeatPicker;
import com.mimikko.schedule.view.a;
import com.mimikko.schedule.view.shineview.ShineView;
import def.atr;
import def.bfz;
import def.bgs;
import def.bgx;
import def.bhk;
import def.bhm;
import def.bhs;
import def.bht;
import def.bja;
import def.bjm;
import def.bko;
import def.bkp;
import def.bkq;
import def.bkr;
import def.bks;
import def.bra;
import def.fc;
import def.ff;
import io.requery.v;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

@ff(path = "/schedule/edit")
/* loaded from: classes2.dex */
public class ScheduleEditActivity extends BaseSkinActivity {
    private static final String TAG = "ScheduleEditActivity";
    private static final int dcA = 707;
    private static final int dcX = 1;
    private static final int dcY = 2;
    public static final String dcz = "has_showed_birthday_hot_area";

    @ColorInt
    private int cvG;

    @fc
    public ScheduleEntity dcB;

    @fc
    public boolean dcC;
    private ListItem dcF;
    private ListItem dcG;
    private ListItem dcH;
    private WeekRepeatPicker dcI;
    private RelativeLayout dcJ;
    private RelativeLayout dcK;
    private RadioButton dcL;
    private RadioButton dcM;
    private TextView dcN;
    private TextView dcO;
    private EditText dcP;
    private ImageView dcQ;
    private ImageView dcR;
    private TextView dcS;
    private ScrollView dcT;
    private SwitchButton dcU;
    private int dcV;
    private int dcW;
    private boolean dda;
    private int dcD = 0;
    private boolean dcE = true;
    private int dcZ = 1;
    private SimpleDateFormat ddb = new SimpleDateFormat(bgs.cSX, Locale.CHINA);

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void bY(int i, int i2) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        super.o(bundle);
        atr.XL().inject(this);
        awU();
        this.cvG = bja.auY().getSkinThemeColor();
        this.dcT = (ScrollView) findViewById(c.i.schedule_edit_main);
        this.dcF = (ListItem) findViewById(c.i.schedule_edit_tip_item);
        this.dcG = (ListItem) findViewById(c.i.schedule_edit_time_item);
        this.dcH = (ListItem) findViewById(c.i.schedule_edit_date_item);
        this.dcK = (RelativeLayout) findViewById(c.i.schedule_set_repeat);
        this.dcL = (RadioButton) findViewById(c.i.date_radio_button);
        this.dcM = (RadioButton) findViewById(c.i.period_radio_button);
        this.dcI = (WeekRepeatPicker) findViewById(c.i.week_repeat_picker);
        this.dcQ = (ImageView) findViewById(c.i.schedule_repeat_icon);
        this.dcS = (TextView) findViewById(c.i.schedule_repeat_label);
        this.dcJ = (RelativeLayout) findViewById(c.i.schedule_edit_title_item);
        this.dcN = (TextView) findViewById(c.i.schedule_doc);
        this.dcO = (TextView) findViewById(c.i.schedule_time);
        this.dcU = (SwitchButton) findViewById(c.i.schedule_vibrate_switch);
        this.dcP = (EditText) findViewById(c.i.schedule_edit_title);
        this.dcR = (ImageView) findViewById(c.i.schedule_edit_left_icon);
        bhs.a(this.dcU, this.cvG, true);
        bhs.a((CompoundButton) this.dcL, this.cvG);
        bhs.a((CompoundButton) this.dcM, this.cvG);
        bhs.a((ImageView) findViewById(c.i.iv_schedule_title_icon1), this.cvG);
        ((TextView) findViewById(c.i.schedule_set_repeat_text_view)).setTextColor(this.cvG);
        if (!bja.auY().avd()) {
            this.dcT.setBackgroundColor(ContextCompat.getColor(this, c.f.colorPrimary));
        } else {
            this.dcP.setTextColor(ContextCompat.getColor(this, c.f.text_content));
        }
        if (this.dcB.getType() == ScheduleType.BIRTHDAY) {
            this.dcE = !bkq.al(this);
        }
        awT();
        awQ();
        awP();
        awS();
    }

    private void awP() {
        String hourMinuteFormat = DateUtils.getHourMinuteFormat(this.dcV, this.dcW);
        this.dcO.setText(hourMinuteFormat);
        a(this.dcG, hourMinuteFormat);
        a(this.dcH, this.ddb.format(Long.valueOf(this.dcB.getTimeLong())));
    }

    private void awQ() {
        if (!this.dcC) {
            Calendar calendar = Calendar.getInstance(Locale.getDefault());
            calendar.setTimeInMillis(this.dcB.getTimeLong());
            this.dcV = calendar.get(11);
            this.dcW = calendar.get(12);
            a(this.dcF);
            a(this.dcG);
            a(this.dcH);
            TextView textView = (TextView) findViewById(c.i.iv_schedule_title_text);
            bhs.a((ImageView) findViewById(c.i.iv_schedule_title_icon), this.cvG);
            textView.setTextColor(this.cvG);
            this.dcP.setText(this.dcB.getDoc());
            try {
                this.dcP.setSelection(this.dcB.getDoc().length());
            } catch (Exception unused) {
                bjm.e(TAG, "ScheduleEditActivity mTitleEditView.setSelection out of bounds");
            }
            this.dcN.setText(this.dcB.getDoc());
            a(this.dcF, ou(this.dcB.getRingType().getType()));
            a(this.dcG, new SimpleDateFormat("HH:mm", Locale.CHINA).format(Long.valueOf(this.dcB.getTimeLong())));
            a(this.dcH, this.ddb.format(Long.valueOf(this.dcB.getTimeLong())));
            if (this.dcB.getRingType() == RingType.VIBRATE) {
                ow(8);
            }
        } else {
            this.dcV = this.dcB.getType().getDefaultHour();
            this.dcW = this.dcB.getType().getDefaultMinute();
            Calendar calendar2 = Calendar.getInstance(Locale.getDefault());
            calendar2.set(11, this.dcV);
            calendar2.set(12, this.dcW);
            this.dcB.setTimeLong(calendar2.getTimeInMillis());
            this.dcB.setVibrate(this.dcB.isVibrate());
            this.dcM.setChecked(true);
        }
        if (this.dcB.getType().isMultiType()) {
            findViewById(c.i.divider_schedule_set_repeat).setVisibility(0);
        }
        this.dcZ = ScheduleUtils.isRepeat(this.dcB) ? 1 : 2;
        awR();
        if (this.dcB.isVibrate()) {
            this.dcU.setChecked(true);
            ((TextView) findViewById(c.i.schedule_vibrate_label)).setTextColor(this.cvG);
            bhs.a((ImageView) findViewById(c.i.schedule_vibrate_icon), this.cvG);
        }
        if (this.dcB.getRepeatWeek() > 0) {
            bhs.a(this.dcQ, this.cvG);
            this.dcS.setTextColor(this.cvG);
        }
        this.dcI.oE(this.dcB.getRepeatWeek());
    }

    private void awR() {
        if (this.dcB.getType().isMultiType()) {
            if (this.dcB.getRepeatWeek() != 0) {
                this.dcM.setChecked(true);
                findViewById(c.i.schedule_setting_repeat).setVisibility(0);
                this.dcH.setVisibility(8);
            } else {
                this.dcL.setChecked(true);
                findViewById(c.i.schedule_setting_repeat).setVisibility(8);
                this.dcH.setVisibility(0);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void awS() {
        this.dcR.setImageResource(this.dcP.getText().length() > 0 ? c.h.ic_btn_close_gray_20dp : c.h.ic_arrow_right);
    }

    private void awT() {
        ImageView imageView = (ImageView) findViewById(c.i.schedule_icon);
        imageView.setBackgroundResource(this.dcB.getType().getIconResId());
        if (this.dcE) {
            Animation loadAnimation = AnimationUtils.loadAnimation(this, c.a.zoom_in);
            loadAnimation.setInterpolator(new BounceInterpolator());
            imageView.setAnimation(loadAnimation);
        }
        this.dcN.setText(this.dcB.getType().getDocResId());
        ((TextView) findViewById(c.i.schedule_label)).setText(this.dcB.getType().getLabelResId());
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z && this.dcE) {
            this.dcE = false;
            FrameLayout frameLayout = (FrameLayout) findViewById(c.i.wrap_iv_schedule_title_icon);
            ShineView.a aVar = new ShineView.a();
            aVar.dfz = bhk.gl(this) / 2;
            aVar.dfA = frameLayout.getHeight() / 2;
            double height = findViewById(c.i.schedule_icon).getHeight();
            Double.isNaN(height);
            aVar.dfB = (int) (height * 0.5d);
            frameLayout.addView(new ShineView(getContext(), aVar));
        }
    }

    private void awU() {
        View findViewById = findViewById(c.i.schedule_toolbar);
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) findViewById.getLayoutParams();
        marginLayoutParams.setMargins(marginLayoutParams.leftMargin, bhm.fn(this), marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
        findViewById.setLayoutParams(marginLayoutParams);
    }

    private String ou(int i) {
        return bkr.ddF.get(i);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        super.aca();
        if (this.dcB.getType().isRepeat() && !this.dcB.getType().isMultiType()) {
            findViewById(c.i.schedule_setting_repeat).setVisibility(0);
            return;
        }
        if (!this.dcB.getType().isRepeat() && !this.dcB.getType().isMultiType()) {
            this.dcH.setVisibility(0);
            return;
        }
        this.dcJ.setVisibility(0);
        findViewById(c.i.line_title).setVisibility(0);
        this.dcK.setVisibility(0);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        super.acf();
        findViewById(c.i.schedule_edit_back).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$MHYRwWxUIgyf70H2gC1yWn7x-k0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.bI(view);
            }
        });
        findViewById(c.i.schedule_edit_ok).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$Av-1Z9fbJAjhK-1cJDCAYFH8mKg
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aL(view);
            }
        });
        this.dcP.addTextChangedListener(new a());
        this.dcL.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$SfRoR0ZjPTPO7OuyrDpz_FWFBV4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aU(view);
            }
        });
        this.dcM.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$zjA__HYc4vnUp0cr1B3a4pdnOeY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aT(view);
            }
        });
        this.dcR.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$co9R-3blUQNTcmf9en9sL9FsVx8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aS(view);
            }
        });
        this.dcJ.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$Kh-_UzQAKQwTx_eh7Qj43ULfSsk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aR(view);
            }
        });
        this.dcF.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$kQKZ7j_ZpT-u6L6Mwmz9DBH3lJ0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aQ(view);
            }
        });
        this.dcG.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$wjW2Md969cyozriTXhLJmUl79Cc
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aP(view);
            }
        });
        this.dcH.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$a28bEkzL7hrCL7z9xjoKl1mPeZU
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleEditActivity.this.aO(view);
            }
        });
        this.dcI.a(new WeekRepeatPicker.a() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$EyJQndsvt6TX7GCKVlmhgjA9ddw
            @Override // com.mimikko.schedule.view.WeekRepeatPicker.a
            public final void onPicked(int i) {
                ScheduleEditActivity.this.ox(i);
            }
        });
        this.dcU.setOnCheckedChangeListener(new SwitchButton.a() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$M3FI1JEKxgW1C2B26GMKBO6yQbQ
            @Override // com.mimikko.mimikkoui.toolkit.widget.SwitchButton.a
            public final void onCheckedChanged(SwitchButton switchButton, boolean z) {
                ScheduleEditActivity.this.a(switchButton, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        axc();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        awW();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aT(View view) {
        awV();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aS(View view) {
        awX();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aR(View view) {
        axb();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aQ(View view) {
        axa();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aP(View view) {
        awZ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aO(View view) {
        awY();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(SwitchButton switchButton, boolean z) {
        fa(z);
    }

    private void awV() {
        this.dcH.setVisibility(8);
        this.dcZ = 1;
        ov(1);
        findViewById(c.i.schedule_setting_repeat).setVisibility(0);
        co(findViewById(c.i.iv_schedule_title_icon1));
        findViewById(c.i.last_divider).setVisibility(0);
    }

    private void awW() {
        this.dcZ = 2;
        ov(2);
        findViewById(c.i.schedule_setting_repeat).setVisibility(8);
        co(findViewById(c.i.iv_schedule_title_icon1));
        this.dcH.setVisibility(0);
    }

    private void ov(int i) {
        boolean z = i == 2;
        RadioButton radioButton = (RadioButton) findViewById(c.i.date_radio_button);
        RadioButton radioButton2 = (RadioButton) findViewById(c.i.period_radio_button);
        int color = ContextCompat.getColor(this, c.f.normal);
        int color2 = ContextCompat.getColor(this, c.f.text_content);
        radioButton.setTextColor(z ? color2 : color);
        if (!z) {
            color = color2;
        }
        radioButton2.setTextColor(color);
    }

    private void awX() {
        if (this.dcP.getText().length() > 0) {
            this.dcP.setText("");
        }
    }

    private void fa(boolean z) {
        ImageView imageView = (ImageView) findViewById(c.i.schedule_vibrate_icon);
        if (z) {
            this.dcB.setVibrate(true);
            ((TextView) findViewById(c.i.schedule_vibrate_label)).setTextColor(this.cvG);
            bhs.a(imageView, this.cvG);
        } else {
            this.dcB.setVibrate(false);
            ((TextView) findViewById(c.i.schedule_vibrate_label)).setTextColor(ContextCompat.getColor(this, c.f.textColorGray));
            bhs.a(imageView, ContextCompat.getColor(this, c.f.textColorGray));
        }
        co(imageView);
    }

    private void c(Dialog dialog) {
        if (this.dcB.getRingType() == RingType.CUSTOM) {
            if (ContextCompat.checkSelfPermission(this, "android.permission.READ_EXTERNAL_STORAGE") != 0) {
                new bfz.a(getContext()).nM(c.m.schedule_tip).nO(c.m.schedule_need_read_storage_permission).a(c.m.schedule_open_read_permission, new DialogInterface.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$sW00ogUrD5xgZfSD5zM6rjCSZgk
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        ScheduleEditActivity.this.l(dialogInterface, i);
                    }
                }).atM().show();
                return;
            }
            dialog.dismiss();
            Intent intent = new Intent(this, (Class<?>) AudioPickActivity.class);
            intent.putExtra(d.ddX, 1);
            intent.putExtra(d.ddY, this.dcB.getCustomAudio());
            startActivityForResult(intent, d.ddZ);
            return;
        }
        if (this.dcB.getRingType() == RingType.VIBRATE) {
            this.dcB.setRingType(RingType.VIBRATE);
            this.dcB.setCustomAudio("");
            this.dcB.setVibrate(true);
            ow(8);
            dialog.dismiss();
            return;
        }
        if (this.dcB.getRingType() == RingType.DEFAULT) {
            this.dcB.setRingType(RingType.DEFAULT);
            this.dcB.setCustomAudio("");
            ow(0);
            dialog.dismiss();
            return;
        }
        this.dcB.setRingType(RingType.SERVANT);
        this.dcB.setCustomAudio("");
        ow(0);
        dialog.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void l(DialogInterface dialogInterface, int i) {
        ActivityCompat.requestPermissions(this, new String[]{"android.permission.READ_EXTERNAL_STORAGE"}, dcA);
    }

    private void ow(int i) {
        View findViewById = findViewById(c.i.schedule_vibrate_tip_item);
        View findViewById2 = findViewById(c.i.vibrate_item_divider);
        if (i == 0) {
            this.dcU.setChecked(this.dcB.isVibrate());
            findViewById.setVisibility(0);
            findViewById2.setVisibility(0);
        } else {
            findViewById.setVisibility(8);
            findViewById2.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ox(int i) {
        co(this.dcT.findViewById(c.i.schedule_repeat_icon));
        this.dcB.setRepeatWeek(i);
        if (this.dcB.getRepeatWeek() > 0) {
            bhs.a(this.dcQ, this.cvG);
            this.dcS.setTextColor(this.cvG);
        } else {
            bhs.a(this.dcQ, ContextCompat.getColor(this, c.f.textColorGray));
            this.dcS.setTextColor(ContextCompat.getColor(this, c.f.textColorGray));
        }
    }

    private void awY() {
        a(this.dcH);
        co(this.dcH.getIconImageView());
        Calendar calendar = Calendar.getInstance(Locale.getDefault());
        final WheelDatePicker a2 = bkr.a(this, this.dcB.getTimeLong(), calendar.get(1), calendar.get(1) + 20);
        final com.mimikko.schedule.view.a aVar = new com.mimikko.schedule.view.a(this);
        aVar.a(new a.InterfaceC0081a() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$fUhgZ0r5LO-Jvq8FfLW9TwG2GGw
            @Override // com.mimikko.schedule.view.a.InterfaceC0081a
            public final void customBottomDialogOkAction() {
                ScheduleEditActivity.this.a(a2, aVar);
            }
        });
        aVar.cq(a2);
        aVar.d(c.h.ic_new_week_20, getString(c.m.schedule_date), getString(c.m.ok));
        aVar.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(WheelDatePicker wheelDatePicker, com.mimikko.schedule.view.a aVar) {
        Date currentDate = wheelDatePicker.getCurrentDate();
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(currentDate);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(this.dcB.getTimeLong());
        a(this.dcH, this.ddb.format(currentDate));
        calendar2.set(1, calendar.get(1));
        calendar2.set(2, calendar.get(2));
        calendar2.set(6, calendar.get(6));
        this.dcB.setTimeLong(calendar2.getTimeInMillis());
        aVar.dismiss();
    }

    private void awZ() {
        a(this.dcG);
        co(this.dcG.getIconImageView());
        View a2 = bkr.a(this, this.dcV, this.dcW, new bkr.b() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$8ChwDCW2OW0nPOaDUGW4QKoPbC4
            @Override // def.bkr.b
            public final void timeChanged(int i, int i2) {
                ScheduleEditActivity.bY(i, i2);
            }
        });
        final com.mimikko.schedule.view.a aVar = new com.mimikko.schedule.view.a(this);
        aVar.cq(a2);
        aVar.d(c.h.ic_new_clock_20, getString(c.m.schedule_time), getString(c.m.ok));
        aVar.a(new a.InterfaceC0081a() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$yRDQv-isia7bCsjEDeJ-J5PeX58
            @Override // com.mimikko.schedule.view.a.InterfaceC0081a
            public final void customBottomDialogOkAction() {
                ScheduleEditActivity.this.b(aVar);
            }
        });
        aVar.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(com.mimikko.schedule.view.a aVar) {
        this.dcV = bkr.axg().x;
        this.dcW = bkr.axg().y;
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(this.dcB.getTimeLong());
        calendar.set(11, bkr.axg().x);
        calendar.set(12, bkr.axg().y);
        String hourMinuteFormat = DateUtils.getHourMinuteFormat(bkr.axg().x, bkr.axg().y);
        this.dcO.setText(hourMinuteFormat);
        a(this.dcG, hourMinuteFormat);
        this.dcB.setTimeLong(calendar.getTimeInMillis());
        aVar.dismiss();
    }

    private void axa() {
        final String string = getString(c.m.schedule_choose);
        final String string2 = getString(c.m.ok);
        co(this.dcF.getIconImageView());
        a(this.dcF);
        final com.mimikko.schedule.view.a aVar = new com.mimikko.schedule.view.a(this);
        View a2 = bkr.a(this, this.dcB.getRingType(), new bkr.a() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$-6wLgBvs7vB1Y4H4Ektck5RVfuE
            @Override // def.bkr.a
            public final void mediaChanged(int i) {
                ScheduleEditActivity.a(a.this, string, string2, i);
            }
        });
        aVar.a(new a.InterfaceC0081a() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$gDXnfjU2pjV4Dl8T9UUa7nSd5s0
            @Override // com.mimikko.schedule.view.a.InterfaceC0081a
            public final void customBottomDialogOkAction() {
                ScheduleEditActivity.this.a(aVar);
            }
        });
        aVar.cq(a2);
        int i = c.h.ic_new_chick_20;
        String string3 = getString(c.m.schedule_tip);
        if (this.dcB.getRingType() != RingType.CUSTOM) {
            string = string2;
        }
        aVar.d(i, string3, string);
        aVar.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(com.mimikko.schedule.view.a aVar, String str, String str2, int i) {
        if (i != RingType.CUSTOM.getType()) {
            str = str2;
        }
        aVar.jg(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(com.mimikko.schedule.view.a aVar) {
        RingType axf = bkr.axf();
        a(this.dcF, ou(axf.getType()));
        this.dcB.setRingType(axf);
        c(aVar);
    }

    private void axb() {
        this.dcP.requestFocus();
        bgx.bY(this.dcP);
        this.dcP.setSelection(this.dcP.getText().length());
    }

    private void axc() {
        if (!this.dda && !bks.gV(getContext())) {
            if (Build.VERSION.SDK_INT >= 23) {
                bkr.gS(getContext());
            }
            this.dda = true;
            return;
        }
        if (axd()) {
            if (this.dcB.getType().isMultiType() && this.dcZ == 2) {
                this.dcB.setRepeatWeek(0);
            }
            if (this.dcB.getRepeatWeek() != 0) {
                Calendar calendar = Calendar.getInstance(Locale.getDefault());
                int i = calendar.get(1);
                int i2 = calendar.get(6);
                calendar.setTimeInMillis(this.dcB.getTimeLong());
                calendar.set(1, i);
                calendar.set(6, i2);
                this.dcB.setTimeLong(calendar.getTimeInMillis());
            }
            bra<v> scheduleDataStore = ScheduleUtils.getScheduleDataStore(getContext());
            if (ScheduleUtils.setupAlarmBySchedule(getContext(), scheduleDataStore, this.dcB)) {
                if (bkp.oA(this.dcB.getId().intValue())) {
                    bjm.d(TAG, "okAction clearDelayNotification ");
                    bkp.Q(this, this.dcB.getId().intValue());
                }
                if (!TextUtils.isEmpty(this.dcB.getTypeExtra())) {
                    Intent intent = new Intent();
                    intent.putExtra("typeExtra", this.dcB.getTypeExtra());
                    setResult(-1, intent);
                } else {
                    setResult(-1);
                }
                finish();
                return;
            }
            bjm.e(TAG, "okAction setupAlarmBySchedule error data=" + scheduleDataStore);
            bht.a(this, "设置执勤表失败，请退出重新设置！");
        }
    }

    private boolean axd() {
        Calendar calendar = Calendar.getInstance();
        if (this.dcZ == 1 && this.dcB.getRepeatWeek() == 0) {
            oy(c.m.schedule_repeat_illegal);
            return false;
        }
        if (this.dcZ != 2 || calendar.getTimeInMillis() <= this.dcB.getTimeLong()) {
            return true;
        }
        oy(c.m.schedule_date_illegal);
        return false;
    }

    private void oy(int i) {
        bfz.a aVar = new bfz.a(this);
        aVar.nM(c.m.schedule_tip).nO(i).a(c.m.know, new DialogInterface.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleEditActivity$xVhw19_YreEWnCZkFcx4fs91BcQ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
            }
        });
        aVar.atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void co(View view) {
        bko.a(view, 750L);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == dcA) {
            int i2 = iArr[0];
        }
    }

    private void a(ListItem listItem, String str) {
        ((TextView) listItem.findViewById(c.i.content)).setText(str);
    }

    private void a(ListItem listItem) {
        bhs.a((ImageView) listItem.findViewById(c.i.icon), this.cvG);
        ((TextView) listItem.findViewById(c.i.label)).setTextColor(this.cvG);
        TextView textView = (TextView) listItem.findViewById(c.i.content);
        if (getString(c.m.schedule_choose).equals(listItem.getContent()) || getString(c.m.ok).equals(listItem.getContent())) {
            textView.setTextColor(this.cvG);
        } else {
            textView.setTextColor(ContextCompat.getColor(this, c.f.textColorGrayDarkX));
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_schedule_edit;
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        if (i != 768) {
            return;
        }
        if (i2 == -1) {
            ArrayList parcelableArrayListExtra = intent.getParcelableArrayListExtra(d.dea);
            if (parcelableArrayListExtra.size() != 0) {
                this.dcB.setRingType(RingType.CUSTOM);
                this.dcB.setCustomAudio(((AudioFile) parcelableArrayListExtra.get(0)).getPath());
            }
        } else if (TextUtils.isEmpty(this.dcB.getCustomAudio())) {
            this.dcB.setRingType(RingType.SERVANT);
            a(this.dcF, ou(RingType.SERVANT.getType()));
        }
        ow(0);
    }

    private class a implements TextWatcher {
        int ddc;

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        private a() {
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            this.ddc = charSequence.length();
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            if (editable.length() > 0) {
                if (this.ddc == 0 && editable.length() > 0) {
                    ScheduleEditActivity.this.co(ScheduleEditActivity.this.findViewById(c.i.iv_schedule_title_icon));
                }
                bhs.a((ImageView) ScheduleEditActivity.this.findViewById(c.i.iv_schedule_title_icon), ScheduleEditActivity.this.cvG);
                ((TextView) ScheduleEditActivity.this.findViewById(c.i.iv_schedule_title_text)).setTextColor(ScheduleEditActivity.this.cvG);
            }
            if (editable.length() <= 0) {
                bhs.a((ImageView) ScheduleEditActivity.this.findViewById(c.i.iv_schedule_title_icon), ContextCompat.getColor(ScheduleEditActivity.this, c.f.textColorGray));
                ((TextView) ScheduleEditActivity.this.findViewById(c.i.iv_schedule_title_text)).setTextColor(ContextCompat.getColor(ScheduleEditActivity.this, c.f.textColorGray));
            }
            ScheduleEditActivity.this.dcN.setText(ScheduleEditActivity.this.dcP.getText().toString());
            ScheduleEditActivity.this.dcB.setDoc(ScheduleEditActivity.this.dcP.getText().toString());
            ScheduleEditActivity.this.awS();
        }
    }
}
