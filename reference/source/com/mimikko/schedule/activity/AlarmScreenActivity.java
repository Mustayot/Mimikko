package com.mimikko.schedule.activity;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import com.mimikko.common.utils.i;
import com.mimikko.mimikkoui.schedule_library.enums.RingType;
import com.mimikko.mimikkoui.schedule_library.strucs.AlarmBundle;
import com.mimikko.mimikkoui.schedule_library.utils.AlarmReceiverContract;
import com.mimikko.mimikkoui.servant_library.utils.b;
import com.mimikko.mimikkoui.servant_library.utils.d;
import com.mimikko.schedule.c;
import com.mimikko.schedule.view.ClockView;
import def.bgl;
import def.bhm;
import def.bhp;
import def.bhs;
import def.bhu;
import def.bja;
import def.bjl;
import def.bkr;

/* loaded from: classes2.dex */
public class AlarmScreenActivity extends Activity implements View.OnClickListener {
    private static final String TAG = "AlarmScreenActivity";
    public static final String dbS = "com.mimikko.schedule.alarmscreen.close";
    public static final String dbT = "extra_alarm_bundle";
    public static final long dbU = 120000;
    private AlarmBundle dbV;
    private ClockView dbW;
    private a dbX;
    private boolean dbY = false;
    Runnable dbZ = new Runnable() { // from class: com.mimikko.schedule.activity.AlarmScreenActivity.1
        @Override // java.lang.Runnable
        public void run() {
            bgl.d(AlarmScreenActivity.TAG, "mAutoFinish...mBundle=" + AlarmScreenActivity.this.dbV);
            AlarmScreenActivity.this.awF();
        }
    };

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        bhu.af(this);
        super.onCreate(bundle);
        bgl.d(TAG, "onCreate...");
        getWindow().addFlags(2621440);
        setContentView(c.l.activity_alarm_screen);
        bhm.ac(this);
        TextView textView = (TextView) findViewById(c.i.clear_alarm);
        TextView textView2 = (TextView) findViewById(c.i.doc);
        TextView textView3 = (TextView) findViewById(c.i.label);
        this.dbW = (ClockView) findViewById(c.i.count_down);
        Button button = (Button) findViewById(c.i.delay_alarm);
        textView.setOnClickListener(this);
        button.setOnClickListener(this);
        this.dbV = (AlarmBundle) getIntent().getParcelableExtra(dbT);
        if (this.dbV == null) {
            bjl.avl().ai(this);
            return;
        }
        bgl.d(TAG, "onCreate mBundle=" + this.dbV);
        boolean asF = d.asF();
        if (this.dbV.getRingType() == RingType.SERVANT && !asF) {
            this.dbY = true;
        }
        textView2.setText(getString(this.dbV.getType().getLabelResId()));
        textView3.setText(this.dbV.getDoc());
        this.dbX = new a();
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(dbS);
        intentFilter.addAction("android.intent.action.CLOSE_SYSTEM_DIALOGS");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        registerReceiver(this.dbX, intentFilter);
        bhs.x(button, bja.auY().getSkinThemeColor());
        if (this.dbV.isVibrate()) {
            i.cw(this);
        }
        bkr.a(this, asF, this.dbV);
        bhp.d(this.dbZ, 120000L);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.dbW.axm();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view.getId() == c.i.clear_alarm) {
            awE();
        } else if (view.getId() == c.i.delay_alarm) {
            awF();
        }
    }

    private void awE() {
        Intent intent = new Intent(AlarmReceiverContract.ACTION_CLEAR_ALARM);
        bgl.d(TAG, "NOTICE_ID_KEY is " + this.dbV.getScheduleId() + 1);
        sendBroadcast(intent);
        bjl.avl().ai(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void awF() {
        Intent intent = new Intent(AlarmReceiverContract.ACTION_DELAY_ALARM);
        intent.putExtra("extra_schedule_id", this.dbV.getScheduleId());
        sendBroadcast(intent);
        bjl.avl().ai(this);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        bgl.d(TAG, "onDestroy...");
        i.XS();
        try {
            unregisterReceiver(this.dbX);
        } catch (Exception e) {
            e.printStackTrace();
            bgl.e(TAG, "onDestroy", e);
        }
        if (!this.dbY) {
            b.stopPlaySound(this);
        }
        this.dbW.bh();
        bhp.G(this.dbZ);
        super.onDestroy();
    }

    private class a extends BroadcastReceiver {
        private a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if (action == null) {
            }
            char c = 65535;
            int hashCode = action.hashCode();
            if (hashCode != -2128145023) {
                if (hashCode != -403228793) {
                    if (hashCode == -181432524 && action.equals(AlarmScreenActivity.dbS)) {
                        c = 0;
                    }
                } else if (action.equals("android.intent.action.CLOSE_SYSTEM_DIALOGS")) {
                    c = 1;
                }
            } else if (action.equals("android.intent.action.SCREEN_OFF")) {
                c = 2;
            }
            switch (c) {
                case 0:
                    bjl.avl().ai(AlarmScreenActivity.this);
                    break;
                case 1:
                case 2:
                    AlarmScreenActivity.this.awF();
                    break;
            }
        }
    }
}
