package com.mimikko.mimikkoui.photo_process.album.ui;

import android.app.Activity;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.v4.app.ActivityCompat;
import android.support.v7.app.AlertDialog;
import android.view.KeyEvent;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.api.widget.Widget;
import com.mimikko.mimikkoui.photo_process.album.e;
import com.mimikko.mimikkoui.photo_process.album.fragment.CompatActivity;
import def.bbg;
import def.bcd;
import def.bco;
import def.bcv;
import def.bcw;
import def.bcx;
import java.util.ArrayList;

/* loaded from: classes2.dex */
public class AlbumActivity extends CompatActivity implements bcd {
    public static e<Long> cDY = null;
    public static e<Long> cEj = null;
    public static e<String> cFf = null;
    private static final int cFp = 1;
    private static final int cFq = 2;
    private static final int cFr = 3;
    public static com.mimikko.mimikkoui.photo_process.album.a<ArrayList<AlbumFile>> cFs;
    public static com.mimikko.mimikkoui.photo_process.album.a<String> cFt;
    private Bundle cFu;
    private boolean cFv = false;
    private int mRequestCode;

    @Override // com.mimikko.mimikkoui.photo_process.album.fragment.CompatActivity
    protected int aqz() {
        return bbg.h.album_root_frame_layout;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.fragment.CompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        com.mimikko.mimikkoui.photo_process.album.statusview.a.W(this);
        bcw.X(this);
        bcv.a(this, com.mimikko.mimikkoui.photo_process.album.b.apT().getLocale());
        setContentView(bbg.k.album_activity_main);
        Intent intent = getIntent();
        aqM();
        this.cFu = intent.getExtras();
        this.mRequestCode = intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, 0);
        switch (intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDj, 2)) {
            case 0:
            case 1:
            case 2:
                mP(3);
                break;
            default:
                aqD();
                break;
        }
    }

    private void aqM() {
        Widget widget = (Widget) getIntent().getParcelableExtra(com.mimikko.mimikkoui.photo_process.album.b.cDh);
        int navigationBarColor = widget.getNavigationBarColor();
        if (widget.getStyle() == 1 && com.mimikko.mimikkoui.photo_process.album.statusview.a.e((Activity) this, true)) {
            this.cFv = true;
        }
        com.mimikko.mimikkoui.photo_process.album.statusview.a.e(this, navigationBarColor);
    }

    public boolean aqN() {
        return this.cFv;
    }

    private void mP(int i) {
        if (Build.VERSION.SDK_INT >= 23) {
            String[] c = bcx.c(this, "android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE");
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
            case 2:
            case 3:
                b bVar = (b) a(b.class, this.cFu);
                bVar.g(cEj);
                bVar.h(cFf);
                bVar.i(cDY);
                a(bVar);
                break;
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        switch (i) {
            case 1:
            case 2:
            case 3:
                if (!bcx.r(iArr)) {
                    aqO();
                    break;
                } else {
                    mQ(i);
                    break;
                }
        }
    }

    private void aqO() {
        new AlertDialog.Builder(this).setCancelable(false).setTitle(bbg.n.album_title_permission_failed).setMessage(bbg.n.album_permission_storage_failed_hint).setPositiveButton(bbg.n.album_dialog_sure, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$AlbumActivity$a2NRgi8L1eXpSlGYPGoEJIRJoVo
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                AlbumActivity.this.j(dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(DialogInterface dialogInterface, int i) {
        aqD();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        boolean onKeyUp = super.onKeyUp(i, keyEvent);
        if (i != 82) {
            return onKeyUp;
        }
        if (!aqy()) {
            aqD();
        }
        return true;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.fragment.CompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (aqy()) {
            return;
        }
        aqD();
    }

    @Override // def.bcd
    public void y(ArrayList<AlbumFile> arrayList) {
        new bco(this, arrayList, new bco.a() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$AlbumActivity$UIvoshwDu7BSr5jycZl523soW_Q
            @Override // def.bco.a
            public final void onThumbnailCallback(ArrayList arrayList2) {
                AlbumActivity.this.B(arrayList2);
            }
        }).execute(new Void[0]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void B(ArrayList arrayList) {
        if (cFs != null) {
            cFs.onAction(this.mRequestCode, arrayList);
        }
        Intent intent = new Intent();
        intent.putParcelableArrayListExtra(com.mimikko.mimikkoui.photo_process.album.b.cDE, arrayList);
        setResult(-1, intent);
        finish();
    }

    @Override // def.bcd
    public void aqD() {
        if (cFt != null) {
            cFt.onAction(this.mRequestCode, "User canceled.");
        }
        setResult(0);
        finish();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        cEj = null;
        cFf = null;
        cDY = null;
        cFs = null;
        cFt = null;
        super.onDestroy();
    }
}
