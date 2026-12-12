package com.android.launcher3.testing;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Process;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.android.launcher3.testing.MemoryTracker;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.umeng.commonsdk.proguard.g;

/* loaded from: classes.dex */
public class WeightWatcher extends LinearLayout {
    private static final int MSG_STOP = 2;
    private static final int ajC = 1;
    private static final int ajD = 3;
    private static final int ajQ = -6750208;
    private static final int ajR = -6697984;
    private static final int ajS = -1;
    private static final int ajT = -1073741824;
    private static final int ajU = 5000;
    MemoryTracker ajV;
    Handler mHandler;

    static int d(int[] iArr, int i) {
        for (int i2 = 0; i2 < iArr.length; i2++) {
            if (iArr[i2] == i) {
                return i2;
            }
        }
        return -1;
    }

    public WeightWatcher(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mHandler = new Handler() { // from class: com.android.launcher3.testing.WeightWatcher.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                switch (message.what) {
                    case 1:
                        WeightWatcher.this.mHandler.sendEmptyMessage(3);
                        break;
                    case 2:
                        WeightWatcher.this.mHandler.removeMessages(3);
                        break;
                    case 3:
                        int[] ss = WeightWatcher.this.ajV.ss();
                        int childCount = WeightWatcher.this.getChildCount();
                        if (ss.length != childCount) {
                            WeightWatcher.this.initViews();
                        } else {
                            int i = 0;
                            while (true) {
                                if (i < childCount) {
                                    ProcessWatcher processWatcher = (ProcessWatcher) WeightWatcher.this.getChildAt(i);
                                    if (WeightWatcher.d(ss, processWatcher.getPid()) < 0) {
                                        WeightWatcher.this.initViews();
                                    } else {
                                        processWatcher.update();
                                        i++;
                                    }
                                }
                            }
                        }
                        WeightWatcher.this.mHandler.sendEmptyMessageDelayed(3, UserCardPresenter.cxy);
                        break;
                }
            }
        };
        context.bindService(new Intent(context, (Class<?>) MemoryTracker.class), new ServiceConnection() { // from class: com.android.launcher3.testing.WeightWatcher.2
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                WeightWatcher.this.ajV = ((MemoryTracker.a) iBinder).su();
                WeightWatcher.this.initViews();
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                WeightWatcher.this.ajV = null;
            }
        }, 1);
        setOrientation(1);
        setBackgroundColor(ajT);
    }

    public void initViews() {
        removeAllViews();
        for (int i : this.ajV.ss()) {
            ProcessWatcher processWatcher = new ProcessWatcher(this, getContext());
            processWatcher.setPid(i);
            addView(processWatcher);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.mHandler.sendEmptyMessage(1);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.mHandler.sendEmptyMessage(2);
    }

    public class ProcessWatcher extends LinearLayout {
        GraphView ajX;
        TextView ajY;
        MemoryTracker.b ajZ;
        int mPid;

        public ProcessWatcher(WeightWatcher weightWatcher, Context context) {
            this(context, null);
        }

        public ProcessWatcher(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            float f = getResources().getDisplayMetrics().density;
            this.ajY = new TextView(getContext());
            this.ajY.setTextColor(-1);
            this.ajY.setTextSize(0, 10.0f * f);
            this.ajY.setGravity(19);
            int i = (int) (2.0f * f);
            setPadding(i, 0, i, 0);
            this.ajX = new GraphView(this, getContext());
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, (int) (14.0f * f), 1.0f);
            addView(this.ajY, layoutParams);
            layoutParams.leftMargin = (int) (4.0f * f);
            layoutParams.weight = 0.0f;
            layoutParams.width = (int) (f * 200.0f);
            addView(this.ajX, layoutParams);
        }

        public void setPid(int i) {
            this.mPid = i;
            this.ajZ = WeightWatcher.this.ajV.bz(this.mPid);
            if (this.ajZ == null) {
                Log.v("WeightWatcher", "Missing info for pid " + this.mPid + ", removing view: " + this);
                WeightWatcher.this.initViews();
            }
        }

        public int getPid() {
            return this.mPid;
        }

        public String getUptimeString() {
            long sv = this.ajZ.sv() / 1000;
            StringBuilder sb = new StringBuilder();
            long j = sv / 86400;
            if (j > 0) {
                sv -= 86400 * j;
                sb.append(j);
                sb.append(g.am);
            }
            long j2 = sv / 3600;
            if (j2 > 0) {
                sv -= 3600 * j2;
                sb.append(j2);
                sb.append("h");
            }
            long j3 = sv / 60;
            if (j3 > 0) {
                sv -= 60 * j3;
                sb.append(j3);
                sb.append("m");
            }
            sb.append(sv);
            sb.append(g.ap);
            return sb.toString();
        }

        public void update() {
            TextView textView = this.ajY;
            StringBuilder sb = new StringBuilder();
            sb.append("(");
            sb.append(this.mPid);
            sb.append(this.mPid == Process.myPid() ? "/A" : "/S");
            sb.append(") up ");
            sb.append(getUptimeString());
            sb.append(" P=");
            sb.append(this.ajZ.ajK);
            sb.append(" U=");
            sb.append(this.ajZ.ajL);
            textView.setText(sb.toString());
            this.ajX.invalidate();
        }

        public class GraphView extends View {
            Paint aka;
            Paint akb;
            Paint akc;

            public GraphView(Context context, AttributeSet attributeSet) {
                super(context, attributeSet);
                this.aka = new Paint();
                this.aka.setColor(WeightWatcher.ajR);
                this.akb = new Paint();
                this.akb.setColor(WeightWatcher.ajQ);
                this.akc = new Paint();
                this.akc.setColor(-1);
            }

            public GraphView(ProcessWatcher processWatcher, Context context) {
                this(context, null);
            }

            @Override // android.view.View
            public void onDraw(Canvas canvas) {
                int width = canvas.getWidth();
                int height = canvas.getHeight();
                if (ProcessWatcher.this.ajZ == null) {
                    return;
                }
                int length = ProcessWatcher.this.ajZ.ajM.length;
                float f = width / length;
                float max = Math.max(1.0f, f);
                float f2 = height;
                float f3 = f2 / ProcessWatcher.this.ajZ.ajO;
                for (int i = 0; i < length; i++) {
                    float f4 = i * f;
                    float f5 = f4 + max;
                    canvas.drawRect(f4, f2 - (ProcessWatcher.this.ajZ.ajM[i] * f3), f5, f2, this.aka);
                    canvas.drawRect(f4, f2 - (ProcessWatcher.this.ajZ.ajN[i] * f3), f5, f2, this.akb);
                }
                float f6 = ProcessWatcher.this.ajZ.ajP * f;
                canvas.drawRect(f6, 0.0f, f6 + max, f2, this.akc);
            }
        }
    }
}
