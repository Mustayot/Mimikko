package com.mimikko.mimikkoui.analytics.bugly;

import android.R;
import android.content.res.ColorStateList;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.view.GravityCompat;
import android.support.v7.app.AppCompatActivity;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.mimikko.mimikkoui.analytics.d;
import com.mimikko.mimikkoui.toolkit.widget.MaxScrollView;
import com.tencent.bugly.beta.Beta;
import com.tencent.bugly.beta.UpgradeInfo;
import com.tencent.bugly.beta.download.DownloadListener;
import com.tencent.bugly.beta.download.DownloadTask;
import def.bgc;
import def.bgl;
import def.bgs;
import def.bgt;
import def.bgw;
import def.bhc;
import def.bhp;
import def.bht;
import java.io.File;
import java.util.Locale;

/* loaded from: classes.dex */
public class UpgradeActivity extends AppCompatActivity {
    private static final String TAG = "UpgradeActivity";
    public static final int bRt = 2002;
    public static final int bRu = -2;
    public static final int bRv = -1;
    public static final long bRw = 500;
    private TextView Ub;
    private View bRA;
    private TextView bRB;
    private TextView bRC;
    private ProgressBar bRD;
    private MaxScrollView bRG;
    private TextView bRx;
    private TextView bRy;
    private ImageView bRz;
    private int bRE = -1;
    private boolean bRF = false;
    Runnable bRH = new Runnable() { // from class: com.mimikko.mimikkoui.analytics.bugly.-$$Lambda$UpgradeActivity$24Vy9XGZIWitojMj9nX-xIGbqMI
        @Override // java.lang.Runnable
        public final void run() {
            UpgradeActivity.this.ZO();
        }
    };

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(d.i.activity_upgrade);
        this.Ub = (TextView) findViewById(d.g.dialog_title);
        this.bRy = (TextView) findViewById(d.g.dialog_text_message);
        this.bRG = (MaxScrollView) findViewById(d.g.message_layout);
        this.bRG.setMaxHeight(bgt.dip2px(this, 300.0f));
        Button button = (Button) findViewById(d.g.btn_negative);
        findViewById(d.g.btn_neutral).setVisibility(8);
        this.bRx = (TextView) findViewById(d.g.btn_positive);
        this.bRz = (ImageView) findViewById(d.g.image_tip);
        this.bRA = findViewById(d.g.layout_upgrade_progress);
        this.bRB = (TextView) findViewById(d.g.progress_title);
        this.bRC = (TextView) findViewById(d.g.progress_text);
        this.bRD = (ProgressBar) findViewById(d.g.progressbar);
        ZJ();
        this.bRH.run();
        this.bRx.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.analytics.bugly.-$$Lambda$UpgradeActivity$66xoM0N0QtqCLg-frxShNcgfRVo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UpgradeActivity.this.aE(view);
            }
        });
        button.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.analytics.bugly.-$$Lambda$UpgradeActivity$EOUENVpqgScMXYnqWU2zgSYRYLQ
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                UpgradeActivity.this.aD(view);
            }
        });
        Beta.registerDownloadListener(new DownloadListener() { // from class: com.mimikko.mimikkoui.analytics.bugly.UpgradeActivity.1
            @Override // com.tencent.bugly.beta.download.DownloadListener
            public void onReceive(DownloadTask downloadTask) {
                UpgradeActivity.this.e(downloadTask);
                UpgradeActivity.this.c(downloadTask);
            }

            @Override // com.tencent.bugly.beta.download.DownloadListener
            public void onCompleted(DownloadTask downloadTask) {
                UpgradeActivity.this.e(downloadTask);
                UpgradeActivity.this.c(downloadTask);
            }

            @Override // com.tencent.bugly.beta.download.DownloadListener
            public void onFailed(DownloadTask downloadTask, int i, String str) {
                UpgradeActivity.this.e(downloadTask);
                UpgradeActivity.this.c(downloadTask);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aE(View view) {
        ZK();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aD(View view) {
        bgl.d(TAG, "cancelDownload");
        finish();
    }

    private void ZJ() {
        int i = bgc.atT().themeColor;
        if (i == 0) {
            return;
        }
        this.bRC.setTextColor(i);
        if (Build.VERSION.SDK_INT >= 21) {
            this.bRD.setProgressTintList(ColorStateList.valueOf(i));
        }
        this.bRx.setTextColor(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(@NonNull DownloadTask downloadTask) {
        a(downloadTask.getStatus(), downloadTask);
    }

    private void a(int i, @Nullable DownloadTask downloadTask) {
        if (this.bRE == i) {
            return;
        }
        bgl.d(TAG, "updateContent old status=" + this.bRE + ", now status=" + i);
        this.bRE = i;
        UpgradeInfo upgradeInfo = Beta.getUpgradeInfo();
        this.bRy.setVisibility(0);
        int i2 = this.bRE;
        if (i2 != -2) {
            switch (i2) {
                case 0:
                case 4:
                case 5:
                    if (upgradeInfo == null) {
                        finish();
                        return;
                    }
                    this.Ub.setVisibility(0);
                    this.bRA.setVisibility(8);
                    this.bRz.setVisibility(8);
                    this.Ub.setText(upgradeInfo.title);
                    this.bRy.setText(b(upgradeInfo));
                    this.bRy.append("\n\n");
                    this.bRy.append(getString(d.j.bugly_update_title_new_feature));
                    this.bRy.append(upgradeInfo.newFeature);
                    this.bRy.setGravity(GravityCompat.START);
                    break;
                case 1:
                    this.Ub.setVisibility(8);
                    this.bRA.setVisibility(8);
                    this.bRz.setVisibility(0);
                    this.bRz.setImageResource(d.f.ic_prompt_success_100dp);
                    this.bRy.setText("下载完成！");
                    this.bRy.setGravity(17);
                    break;
                case 2:
                case 3:
                    this.Ub.setVisibility(8);
                    this.bRA.setVisibility(0);
                    this.bRz.setVisibility(8);
                    d(downloadTask);
                    this.bRy.setText(d.j.bugly_update_download_close_tip);
                    break;
            }
        } else {
            this.Ub.setVisibility(0);
            this.bRA.setVisibility(8);
            this.bRz.setVisibility(8);
            this.Ub.setText(Beta.strNetworkTipsTitle);
            this.bRy.setGravity(GravityCompat.START);
            this.bRy.setText(Beta.strNetworkTipsMessage);
            this.bRx.setText(R.string.ok);
        }
        if (this.bRE == 2) {
            ZM();
        } else {
            ZN();
        }
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        ZN();
        Beta.unregisterDownloadListener();
    }

    public void d(DownloadTask downloadTask) {
        float f = f(downloadTask);
        this.bRC.setText(String.format(Locale.getDefault(), "%.1f%%", Float.valueOf(f)));
        this.bRD.setProgress((int) f);
        this.bRy.setGravity(17);
        this.bRB.setText(downloadTask.getStatus() == 3 ? "软件下载已暂停" : "软件下载中");
    }

    public void e(DownloadTask downloadTask) {
        switch (downloadTask.getStatus()) {
            case 0:
            case 4:
            case 5:
                this.bRx.setText("更新");
                break;
            case 1:
                File saveFile = downloadTask.getSaveFile();
                StringBuilder sb = new StringBuilder();
                sb.append("updateBtn DownloadCompleted savedFile=");
                sb.append(saveFile != null ? saveFile.getAbsolutePath() : null);
                bgl.d(TAG, sb.toString());
                this.bRx.setText("安装");
                break;
            case 2:
                this.bRx.setText("关闭");
                d(downloadTask);
                break;
            case 3:
                this.bRx.setText("继续");
                break;
        }
    }

    private void ZK() {
        DownloadTask strategyTask = Beta.getStrategyTask();
        if (strategyTask.getStatus() == 2) {
            finish();
            return;
        }
        if (strategyTask.getStatus() == 1) {
            if (a.bRj) {
                Beta.startDownload();
            } else {
                a.a(this, strategyTask);
            }
            finish();
            return;
        }
        if (bhc.bf(this)) {
            if (this.bRE != -2 && bhc.gh(this)) {
                ZL();
                return;
            } else {
                Beta.startDownload();
                this.bRH.run();
                return;
            }
        }
        bht.a(this, "网络未连接，请连接网络后重试~");
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 2002) {
            if (b.o(iArr)) {
                bgl.d(TAG, "onRequestPermissionsResult grant permissions!");
                ZK();
            } else {
                bgl.e(TAG, "onRequestPermissionsResult deny permissions!");
                bht.a(this, "请先授予存储权限后再次下载！");
            }
        }
    }

    private void ZL() {
        a(-2, (DownloadTask) null);
    }

    private String b(UpgradeInfo upgradeInfo) {
        return getString(d.j.bugly_update_info, new Object[]{upgradeInfo.versionName, bgw.cC(upgradeInfo.fileSize), bgs.cA(upgradeInfo.publishTime)});
    }

    public <T extends View> T eY(String str) {
        return (T) getWindow().getDecorView().findViewWithTag(str);
    }

    private float f(DownloadTask downloadTask) {
        long totalLength = downloadTask.getTotalLength();
        if (totalLength <= 0) {
            return 0.0f;
        }
        return (downloadTask.getSavedLength() / totalLength) * 100.0f;
    }

    private void ZM() {
        this.bRF = true;
        bhp.G(this.bRH);
        bhp.d(this.bRH, 500L);
    }

    private void ZN() {
        this.bRF = false;
        bhp.G(this.bRH);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ZO() {
        DownloadTask strategyTask = Beta.getStrategyTask();
        if (strategyTask != null) {
            c(strategyTask);
            e(strategyTask);
            if (this.bRF) {
                ZM();
            }
        }
    }
}
