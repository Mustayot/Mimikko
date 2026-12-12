package com.mimikko.mimikkoui.feature_launcher_settings.ui.activity;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Build;
import android.support.design.widget.FloatingActionButton;
import android.support.design.widget.Snackbar;
import android.support.v4.app.ActivityCompat;
import android.support.v4.app.NotificationCompat;
import android.support.v4.content.ContextCompat;
import android.view.View;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.RadioButton;
import com.android.launcher3.al;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import def.atp;
import def.axn;
import def.bgl;
import def.bja;
import def.bxo;
import def.bzf;
import def.bzs;
import def.bzt;
import def.can;
import def.car;
import def.cka;
import def.ckb;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import kotlin.m;
import kotlin.s;

/* compiled from: NewBackupActivity.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0015\n\u0002\b\u0007\u0018\u0000 N2\u00020\u0001:\u0002NOB\u0005¢\u0006\u0002\u0010\u0002J\b\u00103\u001a\u00020*H\u0014J\b\u00104\u001a\u000205H\u0002J\b\u00106\u001a\u00020*H\u0014J\"\u00107\u001a\u0002082\u0006\u00109\u001a\u00020*2\u0006\u0010:\u001a\u00020*2\b\u0010;\u001a\u0004\u0018\u00010<H\u0014J\b\u0010=\u001a\u000208H\u0016J(\u0010>\u001a\u0002082\u0006\u0010?\u001a\u00020*2\u0006\u0010@\u001a\u00020*2\u0006\u0010A\u001a\u00020*2\u0006\u0010B\u001a\u00020*H\u0014J\b\u0010C\u001a\u000208H\u0016J\b\u0010D\u001a\u000208H\u0016J-\u0010E\u001a\u0002082\u0006\u00109\u001a\u00020*2\u000e\u0010F\u001a\n\u0012\u0006\b\u0001\u0012\u0002050G2\u0006\u0010H\u001a\u00020IH\u0016¢\u0006\u0002\u0010JJ\b\u0010K\u001a\u000208H\u0002J\b\u0010L\u001a\u000208H\u0002J\b\u0010M\u001a\u00020*H\u0002R#\u0010\u0003\u001a\n \u0005*\u0004\u0018\u00010\u00040\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007R#\u0010\n\u001a\n \u0005*\u0004\u0018\u00010\u000b0\u000b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000e\u0010\t\u001a\u0004\b\f\u0010\rR#\u0010\u000f\u001a\n \u0005*\u0004\u0018\u00010\u00100\u00108BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0013\u0010\t\u001a\u0004\b\u0011\u0010\u0012R#\u0010\u0014\u001a\n \u0005*\u0004\u0018\u00010\u00040\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0016\u0010\t\u001a\u0004\b\u0015\u0010\u0007R#\u0010\u0017\u001a\n \u0005*\u0004\u0018\u00010\u00040\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0019\u0010\t\u001a\u0004\b\u0018\u0010\u0007R\u0016\u0010\u001a\u001a\n \u0005*\u0004\u0018\u00010\u001b0\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R#\u0010\u001c\u001a\n \u0005*\u0004\u0018\u00010\u00040\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001e\u0010\t\u001a\u0004\b\u001d\u0010\u0007R#\u0010\u001f\u001a\n \u0005*\u0004\u0018\u00010 0 8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b#\u0010\t\u001a\u0004\b!\u0010\"R\u001e\u0010&\u001a\u00020%2\u0006\u0010$\u001a\u00020%@BX\u0082\u000e¢\u0006\b\n\u0000\"\u0004\b'\u0010(R\u000e\u0010)\u001a\u00020*X\u0082D¢\u0006\u0002\n\u0000R#\u0010+\u001a\n \u0005*\u0004\u0018\u00010 0 8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b-\u0010\t\u001a\u0004\b,\u0010\"R#\u0010.\u001a\n \u0005*\u0004\u0018\u00010/0/8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b2\u0010\t\u001a\u0004\b0\u00101¨\u0006P"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;", "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;", "()V", "backupHomeScreen", "Landroid/widget/CheckBox;", "kotlin.jvm.PlatformType", "getBackupHomeScreen", "()Landroid/widget/CheckBox;", "backupHomeScreen$delegate", "Lkotlin/Lazy;", "backupLocationDevice", "Landroid/widget/RadioButton;", "getBackupLocationDevice", "()Landroid/widget/RadioButton;", "backupLocationDevice$delegate", "backupName", "Landroid/widget/EditText;", "getBackupName", "()Landroid/widget/EditText;", "backupName$delegate", "backupNotes", "getBackupNotes", "backupNotes$delegate", "backupSettings", "getBackupSettings", "backupSettings$delegate", "backupUri", "Landroid/net/Uri;", "backupWallpaper", "getBackupWallpaper", "backupWallpaper$delegate", com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b.EXTRA_ID, "Landroid/view/View;", "getConfig", "()Landroid/view/View;", "config$delegate", "value", "", "inProgress", "setInProgress", "(Z)V", "permissionRequestReadExternalStorage", "", NotificationCompat.CATEGORY_PROGRESS, "getProgress", "progress$delegate", "startButton", "Landroid/support/design/widget/FloatingActionButton;", "getStartButton", "()Landroid/support/design/widget/FloatingActionButton;", "startButton$delegate", "getLayoutId", "getTimestamp", "", "getToolbarLayoutId", "onActivityResult", "", "requestCode", "resultCode", "resultData", "Landroid/content/Intent;", "onBackPressed", "onChangeCustomSkin", "skinThemeColor", "unSelctorThemeColor", "bgWhiteTrans", "colorWhite", "onInitListener", "onInitView", "onRequestPermissionsResult", "permissions", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "onStartBackup", "startBackup", "validateOptions", "Companion", "CreateBackupTask", "launcher_settings_feature_release"}, k = 1)
/* loaded from: classes.dex */
public final class NewBackupActivity extends BaseSkinActivity {

    @cka
    public static final String TAG = "NewBackupActivity";
    private final int caU;
    private final kotlin.l cbD = m.a(new e());
    private final kotlin.l cbE = m.a(new c());
    private final kotlin.l cbF = m.a(new g());
    private final kotlin.l cbG = m.a(new h());
    private final kotlin.l cbH = m.a(new f());
    private final kotlin.l cbI = m.a(new d());
    private final kotlin.l cbJ = m.a(new i());
    private final kotlin.l cbK = m.a(new l());
    private final kotlin.l cbL = m.a(new k());
    private Uri cbM = Uri.parse(atp.bKk);
    private boolean cbN;
    static final /* synthetic */ kotlin.reflect.k[] $$delegatedProperties = {car.a(new can(car.aG(NewBackupActivity.class), "backupName", "getBackupName()Landroid/widget/EditText;")), car.a(new can(car.aG(NewBackupActivity.class), "backupHomeScreen", "getBackupHomeScreen()Landroid/widget/CheckBox;")), car.a(new can(car.aG(NewBackupActivity.class), "backupSettings", "getBackupSettings()Landroid/widget/CheckBox;")), car.a(new can(car.aG(NewBackupActivity.class), "backupWallpaper", "getBackupWallpaper()Landroid/widget/CheckBox;")), car.a(new can(car.aG(NewBackupActivity.class), "backupNotes", "getBackupNotes()Landroid/widget/CheckBox;")), car.a(new can(car.aG(NewBackupActivity.class), "backupLocationDevice", "getBackupLocationDevice()Landroid/widget/RadioButton;")), car.a(new can(car.aG(NewBackupActivity.class), com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b.EXTRA_ID, "getConfig()Landroid/view/View;")), car.a(new can(car.aG(NewBackupActivity.class), "startButton", "getStartButton()Landroid/support/design/widget/FloatingActionButton;")), car.a(new can(car.aG(NewBackupActivity.class), NotificationCompat.CATEGORY_PROGRESS, "getProgress()Landroid/view/View;"))};
    public static final a cbO = new a(null);

    /* JADX INFO: Access modifiers changed from: private */
    public final CheckBox aeA() {
        kotlin.l lVar = this.cbE;
        kotlin.reflect.k kVar = $$delegatedProperties[1];
        return (CheckBox) lVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final CheckBox aeB() {
        kotlin.l lVar = this.cbF;
        kotlin.reflect.k kVar = $$delegatedProperties[2];
        return (CheckBox) lVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final CheckBox aeC() {
        kotlin.l lVar = this.cbG;
        kotlin.reflect.k kVar = $$delegatedProperties[3];
        return (CheckBox) lVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final CheckBox aeD() {
        kotlin.l lVar = this.cbH;
        kotlin.reflect.k kVar = $$delegatedProperties[4];
        return (CheckBox) lVar.getValue();
    }

    private final RadioButton aeE() {
        kotlin.l lVar = this.cbI;
        kotlin.reflect.k kVar = $$delegatedProperties[5];
        return (RadioButton) lVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final View aeF() {
        kotlin.l lVar = this.cbJ;
        kotlin.reflect.k kVar = $$delegatedProperties[6];
        return (View) lVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FloatingActionButton aeG() {
        kotlin.l lVar = this.cbK;
        kotlin.reflect.k kVar = $$delegatedProperties[7];
        return (FloatingActionButton) lVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final View aeH() {
        kotlin.l lVar = this.cbL;
        kotlin.reflect.k kVar = $$delegatedProperties[8];
        return (View) lVar.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final EditText aez() {
        kotlin.l lVar = this.cbD;
        kotlin.reflect.k kVar = $$delegatedProperties[0];
        return (EditText) lVar.getValue();
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$Companion;", "", "()V", "TAG", "", "launcher_settings_feature_release"}, k = 1)
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(bzf bzfVar) {
            this();
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/widget/EditText;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class e extends bzt implements bxo<EditText> {
        e() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final EditText invoke() {
            return (EditText) NewBackupActivity.this.findViewById(b.i.name);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/widget/CheckBox;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class c extends bzt implements bxo<CheckBox> {
        c() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final CheckBox invoke() {
            return (CheckBox) NewBackupActivity.this.findViewById(b.i.content_homescreen);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/widget/CheckBox;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class g extends bzt implements bxo<CheckBox> {
        g() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final CheckBox invoke() {
            return (CheckBox) NewBackupActivity.this.findViewById(b.i.content_settings);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/widget/CheckBox;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class h extends bzt implements bxo<CheckBox> {
        h() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final CheckBox invoke() {
            return (CheckBox) NewBackupActivity.this.findViewById(b.i.content_wallpaper);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/widget/CheckBox;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class f extends bzt implements bxo<CheckBox> {
        f() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final CheckBox invoke() {
            return (CheckBox) NewBackupActivity.this.findViewById(b.i.content_notes);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/widget/RadioButton;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class d extends bzt implements bxo<RadioButton> {
        d() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final RadioButton invoke() {
            return (RadioButton) NewBackupActivity.this.findViewById(b.i.location_device);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/view/View;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class i extends bzt implements bxo<View> {
        i() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final View invoke() {
            return NewBackupActivity.this.findViewById(b.i.config);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/support/design/widget/FloatingActionButton;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class l extends bzt implements bxo<FloatingActionButton> {
        l() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final FloatingActionButton invoke() {
            return (FloatingActionButton) NewBackupActivity.this.findViewById(b.i.fab);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/view/View;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
    static final class k extends bzt implements bxo<View> {
        k() {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.bxo
        public final View invoke() {
            return NewBackupActivity.this.findViewById(b.i.progress);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void dd(boolean z) {
        if (z) {
            eP(false);
        } else {
            eP(true);
        }
        this.cbN = z;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        String timestamp = getTimestamp();
        aez().setText(timestamp);
        aez().setSelection(timestamp.length());
        if (Build.VERSION.SDK_INT < 21) {
            CheckBox aeD = aeD();
            bzs.f(aeD, "backupNotes");
            aeD.setVisibility(8);
            CheckBox aeD2 = aeD();
            bzs.f(aeD2, "backupNotes");
            aeD2.setChecked(false);
            CheckBox aeD3 = aeD();
            bzs.f(aeD3, "backupNotes");
            aeD3.setEnabled(false);
        }
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n¢\u0006\u0002\b\u0005"}, aMD = {"<anonymous>", "", "it", "Landroid/view/View;", "kotlin.jvm.PlatformType", "onClick"}, k = 3)
    static final class j implements View.OnClickListener {
        j() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            NewBackupActivity.this.aeI();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        aeG().setOnClickListener(new j());
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i2, int i3, int i4, int i5) {
        bja auY = bja.auY();
        bzs.f(auY, "SkinManager.getInstance()");
        if (auY.avd()) {
            int color = ContextCompat.getColor(this, b.f.textColorBlackTint_custom);
            aeA().setTextColor(color);
            aeB().setTextColor(color);
            aeC().setTextColor(color);
            aeD().setTextColor(color);
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity, android.support.v4.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i2, @cka String[] strArr, @cka int[] iArr) {
        bzs.j(strArr, "permissions");
        bzs.j(iArr, "grantResults");
        if (i2 == this.caU) {
            if ((!(iArr.length == 0)) && iArr[0] == 0) {
                aeI();
            } else {
                Snackbar.make(findViewById(b.i.content), b.m.read_external_storage_required, -1).show();
            }
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i2, int i3, @ckb Intent intent) {
        if (i2 != 1 || i3 != -1) {
            super.onActivityResult(i2, i3, intent);
            return;
        }
        if (intent != null) {
            try {
                Intent intent2 = getIntent();
                bzs.f(intent2, al.b.INTENT);
                getContentResolver().takePersistableUriPermission(intent.getData(), intent2.getFlags() & 3);
            } catch (Exception e2) {
                bgl.e(TAG, "onActivityResult takePersistableUriPermission", e2);
            }
            this.cbM = intent.getData();
            aeJ();
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (this.cbN) {
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_new_backup;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return b.l.common_toolbar_white;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void aeI() {
        if (ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            NewBackupActivity newBackupActivity = this;
            if (ActivityCompat.shouldShowRequestPermissionRationale(newBackupActivity, "android.permission.WRITE_EXTERNAL_STORAGE")) {
                Snackbar.make(findViewById(b.i.content), b.m.read_external_storage_required, -1).show();
            }
            ActivityCompat.requestPermissions(newBackupActivity, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, this.caU);
            return;
        }
        int aeK = aeK();
        if (aeK == 0) {
            StringBuilder sb = new StringBuilder();
            EditText aez = aez();
            bzs.f(aez, "backupName");
            sb.append((Object) aez.getText());
            sb.append(".shed");
            String sb2 = sb.toString();
            RadioButton aeE = aeE();
            bzs.f(aeE, "backupLocationDevice");
            if (aeE.isChecked()) {
                this.cbM = Uri.fromFile(new File(axn.agy(), sb2));
                aeJ();
                return;
            }
            Intent intent = new Intent("android.intent.action.CREATE_DOCUMENT");
            intent.addCategory("android.intent.category.OPENABLE");
            intent.setType(axn.MIME_TYPE);
            intent.putExtra("android.intent.extra.TITLE", sb2);
            startActivityForResult(intent, 1);
            return;
        }
        Snackbar.make(findViewById(b.i.content), aeK, -1).show();
    }

    private final void aeJ() {
        Context applicationContext = getApplicationContext();
        bzs.f(applicationContext, "applicationContext");
        new b(this, applicationContext).execute(new Void[0]);
    }

    private final int aeK() {
        EditText aez = aez();
        bzs.f(aez, "backupName");
        if (aez.getText() != null) {
            EditText aez2 = aez();
            bzs.f(aez2, "backupName");
            if (!bzs.n(aez2.getText().toString(), "")) {
                CheckBox aeA = aeA();
                bzs.f(aeA, "backupHomeScreen");
                if (!aeA.isChecked()) {
                    CheckBox aeB = aeB();
                    bzs.f(aeB, "backupSettings");
                    if (!aeB.isChecked()) {
                        CheckBox aeC = aeC();
                        bzs.f(aeC, "backupWallpaper");
                        if (!aeC.isChecked()) {
                            CheckBox aeD = aeD();
                            bzs.f(aeD, "backupNotes");
                            if (!aeD.isChecked()) {
                                return b.m.backup_error_blank_contents;
                            }
                        }
                    }
                }
                return 0;
            }
        }
        return b.m.backup_error_blank_name;
    }

    private final String getTimestamp() {
        String format = new SimpleDateFormat("yyyy-MM-dd HH.mm.ss", Locale.CHINA).format(new Date());
        bzs.f(format, "simpleDateFormat.format(Date())");
        return format;
    }

    /* compiled from: NewBackupActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\b\u0083\u0004\u0018\u00002\u0014\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001B\r\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J%\u0010\u0015\u001a\u00020\u00032\u0016\u0010\u0016\u001a\f\u0012\b\b\u0001\u0012\u0004\u0018\u00010\u00020\u0017\"\u0004\u0018\u00010\u0002H\u0014¢\u0006\u0002\u0010\u0018J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0003H\u0014J\b\u0010\u001c\u001a\u00020\u001aH\u0014R\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014¨\u0006\u001d"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$CreateBackupTask;", "Landroid/os/AsyncTask;", "Ljava/lang/Void;", "", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;Landroid/content/Context;)V", "backupNameStr", "", "getBackupNameStr", "()Ljava/lang/String;", "setBackupNameStr", "(Ljava/lang/String;)V", "contents", "", "getContents", "()I", "setContents", "(I)V", "getContext", "()Landroid/content/Context;", "doInBackground", "params", "", "([Ljava/lang/Void;)Ljava/lang/Boolean;", "onPostExecute", "", "result", "onPreExecute", "launcher_settings_feature_release"}, k = 1)
    @SuppressLint({"StaticFieldLeak"})
    private final class b extends AsyncTask<Void, Void, Boolean> {
        private int cbP;

        @cka
        private String cbQ;

        @cka
        private final Context context;
        final /* synthetic */ NewBackupActivity this$0;

        public b(NewBackupActivity newBackupActivity, @cka Context context) {
            bzs.j(context, com.umeng.analytics.pro.b.M);
            this.this$0 = newBackupActivity;
            this.context = context;
            this.cbQ = "";
        }

        @cka
        public final Context getContext() {
            return this.context;
        }

        @Override // android.os.AsyncTask
        public /* synthetic */ void onPostExecute(Boolean bool) {
            de(bool.booleanValue());
        }

        public final int aeL() {
            return this.cbP;
        }

        public final void kt(int i) {
            this.cbP = i;
        }

        @cka
        public final String aeM() {
            return this.cbQ;
        }

        public final void fF(@cka String str) {
            bzs.j(str, "<set-?>");
            this.cbQ = str;
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
            View aeF = this.this$0.aeF();
            bzs.f(aeF, com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b.EXTRA_ID);
            aeF.setVisibility(8);
            FloatingActionButton aeG = this.this$0.aeG();
            bzs.f(aeG, "startButton");
            aeG.setVisibility(8);
            View aeH = this.this$0.aeH();
            bzs.f(aeH, NotificationCompat.CATEGORY_PROGRESS);
            aeH.setVisibility(0);
            this.this$0.dd(true);
            CheckBox aeA = this.this$0.aeA();
            bzs.f(aeA, "backupHomeScreen");
            if (aeA.isChecked()) {
                this.cbP |= 1;
            }
            CheckBox aeB = this.this$0.aeB();
            bzs.f(aeB, "backupSettings");
            if (aeB.isChecked()) {
                this.cbP |= 2;
            }
            CheckBox aeC = this.this$0.aeC();
            bzs.f(aeC, "backupWallpaper");
            if (aeC.isChecked()) {
                this.cbP |= 4;
            }
            CheckBox aeD = this.this$0.aeD();
            bzs.f(aeD, "backupNotes");
            if (aeD.isChecked()) {
                this.cbP |= 8;
            }
            EditText aez = this.this$0.aez();
            bzs.f(aez, "backupName");
            this.cbQ = aez.getText().toString();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        @cka
        /* renamed from: b, reason: merged with bridge method [inline-methods] */
        public Boolean doInBackground(@cka Void... voidArr) {
            bzs.j(voidArr, "params");
            Boolean b = new axn(this.context, this.this$0.cbM).b(this.cbQ, this.this$0.cbM, this.cbP);
            bzs.f(b, "MimikkoBackupManager(con…Str, backupUri, contents)");
            return b;
        }

        protected void de(boolean z) {
            super.onPostExecute(Boolean.valueOf(z));
            if (z) {
                this.this$0.setResult(-1, new Intent().setData(this.this$0.cbM));
                this.this$0.finish();
            } else {
                this.this$0.dd(false);
                Snackbar.make(this.this$0.findViewById(b.i.content), b.m.backup_failed, -1).show();
            }
        }
    }
}
