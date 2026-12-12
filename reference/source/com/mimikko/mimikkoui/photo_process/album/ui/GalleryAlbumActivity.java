package com.mimikko.mimikkoui.photo_process.album.ui;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.ActivityCompat;
import android.support.v4.view.ViewPager;
import android.support.v7.app.AlertDialog;
import android.support.v7.app.AppCompatActivity;
import android.support.v7.widget.AppCompatCheckBox;
import android.support.v7.widget.Toolbar;
import android.util.Log;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.TextView;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.api.widget.Widget;
import def.bbg;
import def.bcr;
import def.bcv;
import def.bcx;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* loaded from: classes2.dex */
public class GalleryAlbumActivity extends AppCompatActivity {
    private static final String TAG = "AlbumGallery";
    public static com.mimikko.mimikkoui.photo_process.album.a<ArrayList<AlbumFile>> cFs = null;
    public static com.mimikko.mimikkoui.photo_process.album.a<String> cFt = null;
    private static final int cGx = 1;
    private ViewPager bYc;
    private ArrayList<AlbumFile> cDV;

    @NonNull
    private Widget cEb;
    private boolean cEm;
    private int cEn;
    private MenuItem cFG;
    private ViewPager.OnPageChangeListener cGA = new ViewPager.SimpleOnPageChangeListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.GalleryAlbumActivity.2
        @Override // android.support.v4.view.ViewPager.SimpleOnPageChangeListener, android.support.v4.view.ViewPager.OnPageChangeListener
        public void onPageSelected(int i) {
            GalleryAlbumActivity.this.dx = i;
            AlbumFile albumFile = (AlbumFile) GalleryAlbumActivity.this.cDV.get(GalleryAlbumActivity.this.dx);
            GalleryAlbumActivity.this.cGi.setChecked(((Boolean) GalleryAlbumActivity.this.cGz.get(albumFile)).booleanValue());
            GalleryAlbumActivity.this.mToolbar.setSubtitle((GalleryAlbumActivity.this.dx + 1) + " / " + GalleryAlbumActivity.this.cDV.size());
            if (albumFile.aqc() == 2) {
                GalleryAlbumActivity.this.cGh.setText(bcv.cy(albumFile.getDuration()));
                GalleryAlbumActivity.this.cGh.setVisibility(0);
            } else {
                GalleryAlbumActivity.this.cGh.setVisibility(8);
            }
        }
    };
    private TextView cGh;
    private AppCompatCheckBox cGi;
    private Map<AlbumFile, Boolean> cGz;
    private int dx;
    private int mRequestCode;
    private Toolbar mToolbar;

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        com.mimikko.mimikkoui.photo_process.album.statusview.a.W(this);
        bcv.a(this, com.mimikko.mimikkoui.photo_process.album.b.apT().getLocale());
        setContentView(bbg.k.album_activity_preview);
        this.mToolbar = (Toolbar) findViewById(bbg.h.toolbar);
        setSupportActionBar(this.mToolbar);
        this.bYc = (ViewPager) findViewById(bbg.h.view_pager);
        this.cGh = (TextView) findViewById(bbg.h.tv_duration);
        this.cGi = (AppCompatCheckBox) findViewById(bbg.h.cb_album_check);
        Intent intent = getIntent();
        this.mRequestCode = intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDg, 0);
        this.cEb = (Widget) intent.getParcelableExtra(com.mimikko.mimikkoui.photo_process.album.b.cDh);
        this.cDV = intent.getParcelableArrayListExtra(com.mimikko.mimikkoui.photo_process.album.b.cDi);
        this.dx = intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDv, 0);
        this.cEm = intent.getBooleanExtra(com.mimikko.mimikkoui.photo_process.album.b.cDw, true);
        this.cEn = intent.getIntExtra(com.mimikko.mimikkoui.photo_process.album.b.cDx, 80);
        if (this.cDV == null) {
            Log.e(TAG, "Parameter error.", new IllegalArgumentException("The checkedList can be null."));
            aqY();
            return;
        }
        if (this.cDV.size() == 0 || this.dx == this.cDV.size()) {
            Log.e(TAG, "Parameter error.", new IllegalArgumentException("The currentPosition is " + this.dx + ", the checkedList.size() is " + this.cDV.size()));
            aqY();
            return;
        }
        this.cGz = new HashMap();
        Iterator<AlbumFile> it = this.cDV.iterator();
        while (it.hasNext()) {
            this.cGz.put(it.next(), true);
        }
        aqM();
        aqV();
        mP(1);
    }

    private void aqM() {
        com.mimikko.mimikkoui.photo_process.album.statusview.a.e(this, bcv.bH(this.cEb.getNavigationBarColor(), this.cEn));
        setTitle(this.cEb.getTitle());
        if (!this.cEm) {
            findViewById(bbg.h.bottom_root).setVisibility(8);
            return;
        }
        this.cGi.setSupportButtonTintList(this.cEb.aqr());
        this.cGi.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.GalleryAlbumActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                GalleryAlbumActivity.this.cGz.put(GalleryAlbumActivity.this.cDV.get(GalleryAlbumActivity.this.dx), Boolean.valueOf(GalleryAlbumActivity.this.cGi.isChecked()));
                GalleryAlbumActivity.this.mS(GalleryAlbumActivity.this.aqW());
            }
        });
    }

    private void aqV() {
        if (this.cDV != null) {
            if (this.cDV.size() > 3) {
                this.bYc.setOffscreenPageLimit(3);
            } else if (this.cDV.size() > 2) {
                this.bYc.setOffscreenPageLimit(2);
            }
        }
        this.bYc.addOnPageChangeListener(this.cGA);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int aqW() {
        Iterator<Map.Entry<AlbumFile, Boolean>> it = this.cGz.entrySet().iterator();
        int i = 0;
        while (it.hasNext()) {
            if (it.next().getValue().booleanValue()) {
                i++;
            }
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mS(int i) {
        this.cFG.setTitle(getString(bbg.n.album_menu_finish) + "(" + i + " / " + this.cDV.size() + ")");
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(bbg.l.album_menu_preview, menu);
        this.cFG = menu.findItem(bbg.h.album_menu_finish);
        if (!this.cEm) {
            this.cFG.setVisible(false);
            return true;
        }
        mS(aqW());
        return true;
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == bbg.h.album_menu_finish) {
            aqX();
            return true;
        }
        if (itemId != 16908332) {
            return true;
        }
        aqY();
        return true;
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
        if (i != 1) {
            return;
        }
        this.bYc.setAdapter(new bcr(this, this.cDV));
        this.bYc.setCurrentItem(this.dx);
        this.cGA.onPageSelected(this.dx);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i != 1) {
            return;
        }
        if (bcx.r(iArr)) {
            mQ(i);
        } else {
            aqO();
        }
    }

    private void aqO() {
        new AlertDialog.Builder(this).setCancelable(false).setTitle(bbg.n.album_title_permission_failed).setMessage(bbg.n.album_permission_storage_failed_hint).setPositiveButton(bbg.n.album_dialog_sure, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.GalleryAlbumActivity.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                GalleryAlbumActivity.this.aqY();
            }
        }).show();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        aqY();
    }

    private void aqX() {
        if (cFs != null) {
            ArrayList<AlbumFile> arrayList = new ArrayList<>();
            for (Map.Entry<AlbumFile, Boolean> entry : this.cGz.entrySet()) {
                if (entry.getValue().booleanValue()) {
                    arrayList.add(entry.getKey());
                }
            }
            cFs.onAction(this.mRequestCode, arrayList);
        }
        setResult(-1);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aqY() {
        if (cFt != null) {
            cFt.onAction(this.mRequestCode, "User canceled.");
        }
        setResult(0);
        finish();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        cFs = null;
        cFt = null;
        super.onDestroy();
    }
}
