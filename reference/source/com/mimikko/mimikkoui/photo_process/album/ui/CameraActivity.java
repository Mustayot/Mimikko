package com.mimikko.mimikkoui.photo_process.album.ui;

import android.app.Activity;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.ActivityCompat;
import android.support.v7.app.AlertDialog;
import android.text.TextUtils;
import def.bbg;
import def.bcv;
import def.bcx;
import def.bzw;
import java.io.File;

/* loaded from: classes2.dex */
public class CameraActivity extends Activity {
    private static final int cFD = 1;
    private static final int cFE = 2;
    public static com.mimikko.mimikkoui.photo_process.album.a<String> cFs = null;
    public static com.mimikko.mimikkoui.photo_process.album.a<String> cFt = null;
    private static final String cGn = "INSTANCE_CAMERA_FUNCTION";
    private static final String cGo = "INSTANCE_CAMERA_FILE_PATH";
    private static final String cGp = "INSTANCE_CAMERA_REQUEST_CODE";
    private static final String cGq = "INSTANCE_CAMERA_QUALITY";
    private static final String cGr = "INSTANCE_CAMERA_DURATION";
    private static final String cGs = "INSTANCE_CAMERA_BYTES";
    private static final int cGt = 1;
    private static final int cGu = 2;

    @IntRange(from = 0, to = 1)
    private int cEf = 1;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEg;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEh;
    private int cFb;
    private String cGv;
    private int mRequestCode;

    @Override // android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        com.mimikko.mimikkoui.photo_process.album.statusview.a.W(this);
        bcv.a(this, com.mimikko.mimikkoui.photo_process.album.b.apT().getLocale());
        if (bundle != null && bundle.containsKey(cGn) && bundle.containsKey(cGp) && bundle.containsKey(cGo)) {
            this.cFb = bundle.getInt(cGn);
            this.mRequestCode = bundle.getInt(cGp);
            this.cGv = bundle.getString(cGo);
            this.cEf = bundle.getInt(cGq, 1);
            this.cEg = bundle.getLong(cGr, bzw.MAX_VALUE);
            this.cEh = bundle.getLong(cGs, bzw.MAX_VALUE);
            return;
        }
        Intent intent = getIntent();
        this.cFb = intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDj, 0);
        this.mRequestCode = intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, 0);
        this.cGv = intent.getStringExtra(com.mimikko.mimikkoui.photo_process.album.b.cDy);
        this.cEf = intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDz, 1);
        this.cEg = intent.getLongExtra(com.mimikko.mimikkoui.photo_process.album.b.cDA, bzw.MAX_VALUE);
        this.cEh = intent.getLongExtra(com.mimikko.mimikkoui.photo_process.album.b.cDB, bzw.MAX_VALUE);
        switch (this.cFb) {
            case 0:
                if (TextUtils.isEmpty(this.cGv)) {
                    this.cGv = bcv.ara();
                }
                mP(1);
                break;
            case 1:
                if (TextUtils.isEmpty(this.cGv)) {
                    this.cGv = bcv.arb();
                }
                mP(2);
                break;
            default:
                aqU();
                break;
        }
    }

    @Override // android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        bundle.putInt(cGn, this.cFb);
        bundle.putInt(cGp, this.mRequestCode);
        bundle.putString(cGo, this.cGv);
        bundle.putInt(cGq, this.cEf);
        bundle.putLong(cGr, this.cEg);
        bundle.putLong(cGs, this.cEh);
        super.onSaveInstanceState(bundle);
    }

    private void mP(int i) {
        String[] strArr;
        if (Build.VERSION.SDK_INT >= 23) {
            if (this.cFb == 0) {
                strArr = new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.CAMERA"};
            } else {
                strArr = new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.CAMERA", "android.permission.RECORD_AUDIO"};
            }
            String[] c = bcx.c(this, strArr);
            if (c.length == 0) {
                mQ(i);
                return;
            } else {
                ActivityCompat.requestPermissions(this, c, i);
                return;
            }
        }
        mQ(i);
    }

    private void mQ(int i) {
        switch (i) {
            case 1:
                bcv.a(this, 1, new File(this.cGv));
                break;
            case 2:
                bcv.a(this, 2, new File(this.cGv), this.cEf, this.cEg, this.cEh);
                break;
            default:
                aqU();
                break;
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        switch (i) {
            case 1:
            case 2:
                if (!bcx.r(iArr)) {
                    aqO();
                    break;
                } else {
                    mQ(i);
                    break;
                }
            default:
                aqU();
                break;
        }
    }

    private void aqO() {
        int i;
        switch (this.cFb) {
            case 0:
                i = bbg.n.album_permission_camera_image_failed_hint;
                break;
            case 1:
                i = bbg.n.album_permission_camera_video_failed_hint;
                break;
            default:
                aqU();
                return;
        }
        new AlertDialog.Builder(this).setCancelable(false).setTitle(bbg.n.album_title_permission_failed).setMessage(i).setPositiveButton(bbg.n.album_dialog_sure, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.CameraActivity.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                CameraActivity.this.aqU();
            }
        }).show();
    }

    @Override // android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        switch (i) {
            case 1:
            case 2:
                if (i2 == -1) {
                    aqT();
                    break;
                } else {
                    aqU();
                    break;
                }
            default:
                aqU();
                break;
        }
    }

    private void aqT() {
        if (cFs != null) {
            cFs.onAction(this.mRequestCode, this.cGv);
        }
        Intent intent = new Intent();
        intent.putExtra(com.mimikko.mimikkoui.photo_process.album.b.cDF, this.cGv);
        setResult(-1, intent);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aqU() {
        if (cFt != null) {
            cFt.onAction(this.mRequestCode, "User canceled.");
        }
        setResult(0);
        finish();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        cFs = null;
        cFt = null;
        super.onDestroy();
    }
}
