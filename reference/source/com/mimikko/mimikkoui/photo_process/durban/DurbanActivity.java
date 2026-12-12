package com.mimikko.mimikkoui.photo_process.durban;

import android.content.Intent;
import android.graphics.Bitmap;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.v4.app.ActivityCompat;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.ViewCompat;
import android.support.v7.app.AppCompatActivity;
import android.text.TextUtils;
import android.util.Log;
import android.view.Menu;
import android.view.View;
import android.view.Window;
import android.view.animation.AccelerateInterpolator;
import com.mimikko.mimikkoui.photo_process.album.widget.AlbumToolbar;
import com.mimikko.mimikkoui.photo_process.durban.view.CropView;
import com.mimikko.mimikkoui.photo_process.durban.view.GestureCropImageView;
import com.mimikko.mimikkoui.photo_process.durban.view.OverlayView;
import com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView;
import def.bbg;
import def.bdl;
import def.bdv;
import java.util.ArrayList;

/* loaded from: classes2.dex */
public class DurbanActivity extends AppCompatActivity {
    private static final int cHO = 1;
    private String cDJ;
    private int cHP;
    private int cHQ;
    private int cHR;
    private int cHS;
    private float[] cHT;
    private int[] cHU;
    private Bitmap.CompressFormat cHV;
    private int cHW;
    private String cHX;
    private ArrayList<String> cHY;
    private Controller cHZ;
    private CropView cIa;
    private GestureCropImageView cIb;
    private ArrayList<String> cIc;
    private TransformImageView.a cId = new TransformImageView.a() { // from class: com.mimikko.mimikkoui.photo_process.durban.DurbanActivity.1
        @Override // com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView.a
        public void bk(float f) {
        }

        @Override // com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView.a
        public void bl(float f) {
        }

        @Override // com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView.a
        public void arB() {
            ViewCompat.animate(DurbanActivity.this.cIa).alpha(1.0f).setDuration(300L).setInterpolator(new AccelerateInterpolator());
        }

        @Override // com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView.a
        public void amZ() {
            DurbanActivity.this.arv();
        }
    };
    private View.OnClickListener cIe = new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.durban.DurbanActivity.2
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int id = view.getId();
            if (id == bbg.h.layout_controller_rotation_left) {
                DurbanActivity.this.cIb.bp(-90.0f);
                DurbanActivity.this.cIb.setImageToWrapCropBounds();
                return;
            }
            if (id == bbg.h.layout_controller_rotation_right) {
                DurbanActivity.this.cIb.bp(90.0f);
                DurbanActivity.this.cIb.setImageToWrapCropBounds();
            } else if (id == bbg.h.layout_controller_scale_big) {
                DurbanActivity.this.cIb.bn(DurbanActivity.this.cIb.getCurrentScale() + ((DurbanActivity.this.cIb.getMaxScale() - DurbanActivity.this.cIb.getMinScale()) / 10.0f));
                DurbanActivity.this.cIb.setImageToWrapCropBounds();
            } else if (id == bbg.h.layout_controller_scale_small) {
                DurbanActivity.this.cIb.bo(DurbanActivity.this.cIb.getCurrentScale() - ((DurbanActivity.this.cIb.getMaxScale() - DurbanActivity.this.cIb.getMinScale()) / 10.0f));
                DurbanActivity.this.cIb.setImageToWrapCropBounds();
            }
        }
    };
    private bdl cIf = new bdl() { // from class: com.mimikko.mimikkoui.photo_process.durban.DurbanActivity.3
        @Override // def.bdl
        public void i(@NonNull String str, int i, int i2) {
            DurbanActivity.this.cIc.add(str);
            DurbanActivity.this.arv();
        }

        @Override // def.bdl
        public void z(@NonNull Throwable th) {
            DurbanActivity.this.arv();
        }
    };

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        com.mimikko.mimikkoui.photo_process.album.statusview.a.W(this);
        bdv.a(this, a.arq().getLocale());
        setContentView(bbg.k.durban_activity_photobox);
        o(getIntent());
        ars();
        art();
        aru();
        arv();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        if (this.cIb != null) {
            this.cIb.asa();
        }
    }

    private void o(Intent intent) {
        this.cHP = ContextCompat.getColor(this, bbg.e.durban_ColorPrimary);
        this.cHR = ContextCompat.getColor(this, bbg.e.durban_ColorPrimary);
        this.cHQ = ContextCompat.getColor(this, bbg.e.durban_ColorPrimaryBlack);
        this.cHP = intent.getIntExtra("AlbumCrop.KEY_INPUT_STATUS_COLOR", this.cHP);
        this.cHR = intent.getIntExtra("AlbumCrop.KEY_INPUT_TOOLBAR_COLOR", this.cHR);
        this.cHQ = intent.getIntExtra("AlbumCrop.KEY_INPUT_NAVIGATION_COLOR", this.cHQ);
        this.cDJ = intent.getStringExtra("AlbumCrop.KEY_INPUT_TITLE");
        if (TextUtils.isEmpty(this.cDJ)) {
            this.cDJ = getString(bbg.n.durban_title_crop);
        }
        this.cHS = intent.getIntExtra("AlbumCrop.KEY_INPUT_GESTURE", 3);
        this.cHT = intent.getFloatArrayExtra("AlbumCrop.KEY_INPUT_ASPECT_RATIO");
        if (this.cHT == null) {
            this.cHT = new float[]{0.0f, 0.0f};
        }
        this.cHU = intent.getIntArrayExtra("AlbumCrop.KEY_INPUT_MAX_WIDTH_HEIGHT");
        if (this.cHU == null) {
            this.cHU = new int[]{500, 500};
        }
        this.cHV = intent.getIntExtra("AlbumCrop.KEY_INPUT_COMPRESS_FORMAT", 0) == 1 ? Bitmap.CompressFormat.PNG : Bitmap.CompressFormat.JPEG;
        this.cHW = intent.getIntExtra("AlbumCrop.KEY_INPUT_COMPRESS_QUALITY", 90);
        this.cHX = intent.getStringExtra("AlbumCrop.KEY_INPUT_DIRECTORY");
        if (TextUtils.isEmpty(this.cHX)) {
            this.cHX = getFilesDir().getAbsolutePath();
        }
        this.cHY = intent.getStringArrayListExtra("AlbumCrop.KEY_INPUT_PATH_ARRAY");
        this.cHZ = (Controller) intent.getParcelableExtra("AlbumCrop.KEY_INPUT_CONTROLLER");
        if (this.cHZ == null) {
            this.cHZ = Controller.ark().arp();
        }
        this.cIc = new ArrayList<>();
    }

    private void ars() {
        Window window;
        if (Build.VERSION.SDK_INT < 21 || (window = getWindow()) == null) {
            return;
        }
        window.addFlags(Integer.MIN_VALUE);
        window.setStatusBarColor(this.cHP);
        window.setNavigationBarColor(this.cHQ);
    }

    private void art() {
        AlbumToolbar albumToolbar = (AlbumToolbar) findViewById(bbg.h.durban_toolbar);
        albumToolbar.getTitleTextView().setText(getString(bbg.n.durban_title_crop));
        this.cIa = (CropView) findViewById(bbg.h.crop_view);
        albumToolbar.getBackImageView().setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.durban.-$$Lambda$DurbanActivity$jhoRHT-zI_eYXVAntEQU_Ybik9s
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DurbanActivity.this.bS(view);
            }
        });
        albumToolbar.getMenuImageView().setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.durban.-$$Lambda$DurbanActivity$82t_uYyloaOcLumzlzziIgMlgbY
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DurbanActivity.this.bR(view);
            }
        });
        this.cIb = this.cIa.getCropImageView();
        this.cIb.setOutputDirectory(this.cHX);
        this.cIb.setTransformImageListener(this.cId);
        this.cIb.setScaleEnabled(this.cHS == 3 || this.cHS == 1);
        this.cIb.setRotateEnabled(this.cHS == 3 || this.cHS == 2);
        this.cIb.setMaxBitmapSize(0);
        this.cIb.setMaxScaleMultiplier(10.0f);
        this.cIb.setImageToWrapCropBoundsAnimDuration(500L);
        OverlayView overlayView = this.cIa.getOverlayView();
        overlayView.setFreestyleCropMode(0);
        overlayView.setDimmedColor(ContextCompat.getColor(this, bbg.e.durban_CropDimmed));
        overlayView.setCircleDimmedLayer(false);
        overlayView.setShowCropFrame(true);
        overlayView.setCropFrameColor(ContextCompat.getColor(this, bbg.e.durban_CropFrameLine));
        overlayView.setCropFrameStrokeWidth(getResources().getDimensionPixelSize(bbg.f.durban_dp_1));
        overlayView.setShowCropGrid(true);
        overlayView.setCropGridRowCount(2);
        overlayView.setCropGridColumnCount(2);
        overlayView.setCropGridColor(ContextCompat.getColor(this, bbg.e.durban_CropGridLine));
        overlayView.setCropGridStrokeWidth(getResources().getDimensionPixelSize(bbg.f.durban_dp_1));
        if (this.cHT[0] <= 0.0f || this.cHT[1] <= 0.0f) {
            this.cIb.setTargetAspectRatio(0.0f);
        } else {
            this.cIb.setTargetAspectRatio(this.cHT[0] / this.cHT[1]);
        }
        if (this.cHU[0] <= 0 || this.cHU[1] <= 0) {
            return;
        }
        this.cIb.setMaxResultImageSizeX(this.cHU[0]);
        this.cIb.setMaxResultImageSizeY(this.cHU[1]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bS(View view) {
        arA();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bR(View view) {
        ary();
    }

    private void aru() {
        View findViewById = findViewById(bbg.h.iv_controller_root);
        View findViewById2 = findViewById(bbg.h.tv_controller_title_rotation);
        View findViewById3 = findViewById(bbg.h.layout_controller_rotation_left);
        View findViewById4 = findViewById(bbg.h.layout_controller_rotation_right);
        View findViewById5 = findViewById(bbg.h.tv_controller_title_scale);
        View findViewById6 = findViewById(bbg.h.layout_controller_scale_big);
        View findViewById7 = findViewById(bbg.h.layout_controller_scale_small);
        findViewById.setVisibility(this.cHZ.isEnable() ? 0 : 8);
        findViewById2.setVisibility(this.cHZ.arm() ? 0 : 4);
        findViewById3.setVisibility(this.cHZ.arl() ? 0 : 8);
        findViewById4.setVisibility(this.cHZ.arl() ? 0 : 8);
        findViewById5.setVisibility(this.cHZ.aro() ? 0 : 4);
        findViewById6.setVisibility(this.cHZ.arn() ? 0 : 8);
        findViewById7.setVisibility(this.cHZ.arn() ? 0 : 8);
        if (!this.cHZ.arm() && !this.cHZ.aro()) {
            findViewById(bbg.h.layout_controller_title_root).setVisibility(8);
        }
        if (!this.cHZ.arl()) {
            findViewById2.setVisibility(8);
        }
        if (!this.cHZ.arn()) {
            findViewById5.setVisibility(8);
        }
        findViewById3.setOnClickListener(this.cIe);
        findViewById4.setOnClickListener(this.cIe);
        findViewById6.setOnClickListener(this.cIe);
        findViewById7.setOnClickListener(this.cIe);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void arv() {
        arw();
        nc(1);
    }

    private void arw() {
        this.cIb.bp(-this.cIb.getCurrentAngle());
        this.cIb.setImageToWrapCropBounds();
    }

    private void nc(int i) {
        if (Build.VERSION.SDK_INT >= 23) {
            if (ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
                onRequestPermissionsResult(i, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, new int[]{0});
                return;
            } else {
                ActivityCompat.requestPermissions(this, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.READ_EXTERNAL_STORAGE"}, i);
                return;
            }
        }
        onRequestPermissionsResult(i, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, new int[]{0});
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, @NonNull String[] strArr, @NonNull int[] iArr) {
        if (i != 1) {
            return;
        }
        if (iArr[0] == 0) {
            arx();
        } else {
            Log.e("Durban", "Storage device permission is denied.");
            arA();
        }
    }

    private void arx() {
        if (this.cHY != null) {
            if (this.cHY.size() > 0) {
                try {
                    this.cIb.setImagePath(this.cHY.remove(0));
                    return;
                } catch (Exception unused) {
                    arv();
                    return;
                }
            }
            if (this.cIc.size() > 0) {
                arz();
                return;
            } else {
                arA();
                return;
            }
        }
        Log.e("Durban", "The file list is empty.");
        arA();
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(bbg.l.durban_menu_activity, menu);
        return true;
    }

    private void ary() {
        this.cIb.a(this.cHV, this.cHW, this.cIf);
    }

    private void arz() {
        Intent intent = new Intent();
        intent.putStringArrayListExtra("AlbumCrop.KEY_OUTPUT_IMAGE_LIST", this.cIc);
        setResult(-1, intent);
        finish();
    }

    private void arA() {
        Intent intent = new Intent();
        intent.putStringArrayListExtra("AlbumCrop.KEY_OUTPUT_IMAGE_LIST", this.cIc);
        setResult(0, intent);
        finish();
    }
}
