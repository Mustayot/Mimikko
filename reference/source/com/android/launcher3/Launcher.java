package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.app.ActivityOptions;
import android.app.AlertDialog;
import android.app.SearchManager;
import android.appwidget.AppWidgetHostView;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.IntentSender;
import android.content.SharedPreferences;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Handler;
import android.os.Process;
import android.os.StrictMode;
import android.os.UserHandle;
import android.support.annotation.Nullable;
import android.text.Selection;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.text.method.TextKeyListener;
import android.util.Log;
import android.view.Display;
import android.view.KeyEvent;
import android.view.KeyboardShortcutGroup;
import android.view.KeyboardShortcutInfo;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.OvershootInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.Toast;
import com.android.launcher3.CellLayout;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.Workspace;
import com.android.launcher3.accessibility.LauncherAccessibilityDelegate;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.dragndrop.DragView;
import com.android.launcher3.dragndrop.PinItemDragListener;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.dynamicui.d;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.m;
import com.android.launcher3.notification.NotificationListener;
import com.android.launcher3.pageindicators.PageIndicator;
import com.android.launcher3.popup.PopupContainerWithArrow;
import com.android.launcher3.util.ActivityResultInfo;
import com.android.launcher3.util.PendingRequestArgs;
import com.android.launcher3.widget.WidgetAddFlowHandler;
import com.android.launcher3.widget.WidgetsContainerView;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import com.umeng.socialize.sina.params.ShareRequestParam;
import def.atr;
import def.ayb;
import def.bgl;
import def.bhm;
import def.bhr;
import def.bht;
import def.gl;
import def.gx;
import def.ha;
import def.hc;
import def.he;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Executor;

/* loaded from: classes.dex */
public abstract class Launcher extends BaseActivity implements View.OnClickListener, View.OnLongClickListener, View.OnTouchListener, AccessibilityManager.AccessibilityStateChangeListener, LauncherModel.b, ah, aj, d.b {
    private static final int As = 500;
    protected static final HashMap<String, i> Az = new HashMap<>();
    static final boolean LOGD = false;
    public static final String TAG = "MimikkoLauncher";
    static final String zA = "com.android.launcher3.intent.extra.shortcut.INGORE_LAUNCH_ANIMATION";
    private static final String zB = "launcher.current_screen";
    private static final String zC = "launcher.state";
    private static final String zD = "launcher.request_args";
    private static final String zE = "launcher.activity_result";
    static final String zF = "launcher.apps_view_shown";
    public static final int zK = 500;
    private static final int zL = 500;
    protected static final int zM = 500;
    private static final int zN = 5;
    protected static final int zO = 500;
    public static final boolean zk = false;
    static final boolean zl = false;
    static final boolean zm = false;
    static final boolean zn = false;
    private static final int zo = 1;
    private static final int zp = 5;
    private static final int zq = 9;
    private static final int zr = 10;
    private static final int zs = 11;
    private static final int zt = 12;
    private static final int zu = 13;
    private static final int zv = 14;
    private static final float zw = 1.3f;
    protected static final int zx = 100;
    private static final int zy = 32;
    private static final int zz = 16;
    protected Runnable AA;
    private ActivityResultInfo AC;
    protected PendingRequestArgs AD;
    public ha AF;
    private e AH;
    protected ag AI;
    protected View Aa;
    protected MimikkoAllAppsContainerView Ab;
    protected com.android.launcher3.allapps.d Ac;
    protected WidgetsContainerView Ad;
    private boolean Ah;
    private com.android.launcher3.util.ah Ak;
    private LauncherModel Al;
    private com.android.launcher3.model.j Am;
    private LauncherAccessibilityDelegate An;
    private ObjectAnimator Ap;
    private boolean Aq;
    private com.android.launcher3.popup.a Ar;
    private SharedPreferences Au;
    private boolean Av;
    protected BubbleTextView Aw;
    protected boolean Ax;
    private boolean Ay;
    private int mOrientation;
    protected DragLayer pI;
    private t pk;
    private DropTargetBar rU;
    protected ayb zI;
    private boolean zJ;
    protected Workspace zQ;
    private View zR;
    protected com.android.launcher3.dragndrop.b zS;
    public View zT;
    private com.android.launcher3.compat.b zU;
    private ae zV;
    protected Hotseat zX;
    protected ViewGroup zY;
    private View zZ;
    private boolean zG = false;
    protected State zH = State.WORKSPACE;
    private final com.android.launcher3.dynamicui.b zP = new com.android.launcher3.dynamicui.b();
    private final int[] zW = new int[2];
    private State Ae = State.NONE;
    private SpannableStringBuilder Af = null;
    boolean Ag = true;
    private boolean mPaused = true;
    private final ArrayList<Runnable> Ai = new ArrayList<>();
    private final ArrayList<Runnable> Aj = new ArrayList<>();
    protected final Handler mHandler = new Handler();
    protected boolean Ao = false;
    private final ArrayList<Integer> At = new ArrayList<>();
    final Runnable AB = new Runnable() { // from class: com.android.launcher3.Launcher.1
        @Override // java.lang.Runnable
        public void run() {
            if (Launcher.this.zQ != null) {
                Launcher.this.zQ.np();
            }
        }
    };
    protected float AE = 0.0f;
    private boolean AG = false;
    private final BroadcastReceiver AJ = new BroadcastReceiver() { // from class: com.android.launcher3.Launcher.5
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if ("android.intent.action.SCREEN_OFF".equals(action)) {
                Launcher.this.pI.pu();
                if (Launcher.this.Ab != null && Launcher.this.Ad != null && Launcher.this.AD == null && !Launcher.this.ac(false)) {
                    Launcher.this.Ab.reset();
                }
                Launcher.this.Aq = true;
                return;
            }
            if ("android.intent.action.USER_PRESENT".equals(action)) {
                Launcher.this.Aq = false;
            }
        }
    };

    public enum State {
        NONE,
        WORKSPACE,
        WORKSPACE_SPRING_LOADED,
        APPS,
        APPS_SPRING_LOADED,
        WIDGETS,
        WIDGETS_SPRING_LOADED,
        LAUNCHER_MENU,
        HIDDEN
    }

    public interface a {
        void ag(boolean z);

        boolean kp();

        void onHide();

        void p(float f);
    }

    public interface b {
        void a(float f, boolean z);

        void a(c cVar);

        void kq();

        void kr();
    }

    public interface c {
        void q(float f);
    }

    private void jO() {
    }

    protected void af(boolean z) {
    }

    protected boolean b(Intent intent, boolean z) {
        return false;
    }

    void iR() {
    }

    void jT() {
    }

    void jU() {
    }

    protected void jZ() {
    }

    public void kn() {
    }

    public void ko() {
    }

    @Override // android.view.View.OnTouchListener
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouch(View view, MotionEvent motionEvent) {
        return false;
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        bgl.i(TAG, "in Launcher onCreate");
        if (this.AI != null) {
            this.AI.kO();
        }
        super.onCreate(bundle);
        ad T = ad.T(this);
        this.ri = T.kA().R(this);
        if (gW()) {
            Display defaultDisplay = getWindowManager().getDefaultDisplay();
            Point point = new Point();
            defaultDisplay.getSize(point);
            this.ri = this.ri.a(this, point);
        }
        this.mOrientation = 1;
        this.Au = bf.getPrefs(this);
        this.zJ = getPackageManager().isSafeMode();
        this.Al = T.d(this);
        this.Al.lg();
        this.Am = this.Al.ak(this.ri.ih());
        this.pk = T.kw();
        this.An = bf.Jv ? new LauncherAccessibilityDelegate(this) : null;
        this.zS = new com.android.launcher3.dragndrop.b(this);
        this.Ac = new com.mimikko.mimikkoui.launcher3.customization.allapps.b(this);
        this.zI = new ayb(this, this.Ac);
        this.zU = com.android.launcher3.compat.b.am(this);
        this.zV = new ae(this);
        if (bf.Jt) {
            this.zV.a(this);
        }
        this.zV.startListening();
        this.mPaused = false;
        this.zR = LayoutInflater.from(this).inflate(ba.m.launcher, (ViewGroup) null);
        jm();
        this.ri.b(this, false);
        iZ();
        this.Ar = new com.android.launcher3.popup.a(this);
        ((AccessibilityManager) getSystemService("accessibility")).addAccessibilityStateChangeListener(this);
        jT();
        d(bundle);
        int i = bundle != null ? bundle.getInt(zB, -1001) : -1001;
        if (!this.Al.ad(i)) {
            this.pI.setAlpha(0.0f);
        } else {
            this.zQ.setCurrentPage(i);
            aa(true);
        }
        this.Af = new SpannableStringBuilder();
        Selection.setSelection(this.Af, 0);
        this.AG = getResources().getBoolean(ba.e.allow_rotation);
        if (!this.AG) {
            this.AG = bf.ad(getApplicationContext());
            this.AH = new e();
            this.Au.registerOnSharedPreferenceChangeListener(this.AH);
        }
        if (PinItemDragListener.a(this, getIntent())) {
            this.AG = true;
        }
        iR();
        setContentView(this.zR);
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        intentFilter.addAction("android.intent.action.USER_PRESENT");
        registerReceiver(this.AJ, intentFilter);
        this.Aq = true;
        gX().e(0, com.android.launcher3.util.ac.i(this, ba.d.isWorkspaceDarkText));
        if (this.AI != null) {
            this.AI.onCreate(bundle);
        }
        this.Ay = this.Al.X(getApplicationContext());
        bgl.i(TAG, "in Launcher onCreate end");
    }

    @Override // com.android.launcher3.dynamicui.d.b
    public void iS() {
        recreate();
    }

    protected void d(boolean z, boolean z2) {
        if (z) {
            setTheme(ba.r.LauncherThemeDark);
        } else if (z2) {
            setTheme(ba.r.LauncherThemeDarkText);
        }
    }

    @Override // android.app.Activity
    public <T extends View> T findViewById(int i) {
        return (T) this.zR.findViewById(i);
    }

    @Override // com.android.launcher3.aj
    public void iT() {
        iZ();
        this.zP.pN();
    }

    public com.android.launcher3.dynamicui.b iU() {
        return this.zP;
    }

    @Override // com.android.launcher3.aj
    public void iV() {
        if (this.zV != null) {
            this.zV.startListening();
        }
    }

    @Override // com.android.launcher3.aj
    public void iW() {
        if (this.zX != null) {
            this.zX.iz();
        }
    }

    @Override // com.android.launcher3.aj
    public void iX() {
        if (this.zQ != null) {
            this.zQ.nc();
        }
    }

    @Override // com.android.launcher3.aj
    public void iY() {
        if (this.mPaused) {
            this.zG = true;
        } else {
            bf.aj(this);
        }
    }

    private void iZ() {
        if (bf.Js) {
            this.zP.au(this);
            this.zX.a(this.zP, !this.mPaused);
            this.zQ.getPageIndicator().a(this.zP);
        }
    }

    @Override // android.app.Activity
    public void onPostCreate(Bundle bundle) {
        super.onPostCreate(bundle);
        if (this.AI != null) {
            this.AI.onPostCreate(bundle);
        }
    }

    public void f(Rect rect) {
        this.ri.d(rect);
        this.ri.b(this, true);
    }

    @Override // com.android.launcher3.ah
    public void setLauncherOverlay(b bVar) {
        if (bVar != null) {
            bVar.a(new d());
        }
        this.zQ.setLauncherOverlay(bVar);
    }

    @Override // com.android.launcher3.ah
    public boolean a(ag agVar) {
        this.AI = agVar;
        return true;
    }

    @Override // com.android.launcher3.aj
    public void ja() {
        if (this.AI != null) {
            this.AI.kS();
        }
    }

    protected boolean jb() {
        if (this.AI != null) {
            return this.AI.jb();
        }
        return false;
    }

    protected void jc() {
        if (this.AI != null) {
            this.AI.jc();
        }
    }

    protected void jd() {
        if (this.zQ == null || this.zQ.getScreenOrder().isEmpty()) {
            return;
        }
        if (!this.zQ.ni() && jb()) {
            this.zQ.mK();
            jc();
        } else {
            if (!this.zQ.ni() || jb()) {
                return;
            }
            this.zQ.mL();
        }
    }

    public boolean je() {
        return !jG();
    }

    public int d(aa aaVar) {
        return (int) aaVar.id;
    }

    public com.android.launcher3.popup.a jf() {
        return this.Ar;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private long a(int i, Intent intent, int i2, PendingRequestArgs pendingRequestArgs) {
        LauncherAppWidgetProviderInfo aU;
        long j = pendingRequestArgs.tG;
        if (pendingRequestArgs.tH == -100) {
            j = p(pendingRequestArgs.tG);
        }
        if (i == 1) {
            a(intent, pendingRequestArgs.tH, j, pendingRequestArgs.tN, pendingRequestArgs.tO, pendingRequestArgs);
        } else if (i == 5) {
            a(i2, pendingRequestArgs, (AppWidgetHostView) null, (LauncherAppWidgetProviderInfo) null);
        } else {
            switch (i) {
                case 12:
                    af r = r(i2, 4);
                    if (r != null && (aU = this.zU.aU(i2)) != null) {
                        new WidgetAddFlowHandler(aU).a(this, r, 13);
                        break;
                    }
                    break;
                case 13:
                    r(i2, 0);
                    break;
            }
        }
        return j;
    }

    private void b(int i, final int i2, Intent intent) {
        if (jG()) {
            this.AC = new ActivityResultInfo(i, i2, intent);
            return;
        }
        this.AC = null;
        final PendingRequestArgs pendingRequestArgs = this.AD;
        a((PendingRequestArgs) null);
        if (pendingRequestArgs == null) {
            return;
        }
        final int sX = pendingRequestArgs.sX();
        Runnable runnable = new Runnable() { // from class: com.android.launcher3.Launcher.12
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.a(i2 != 0, 500, (Runnable) null);
            }
        };
        if (i == 11) {
            int intExtra = intent != null ? intent.getIntExtra(al.d.EH, -1) : -1;
            if (i2 == 0) {
                a(0, intExtra, pendingRequestArgs);
                this.zQ.a(true, runnable, 500, false);
                return;
            } else {
                if (i2 == -1) {
                    a(intExtra, pendingRequestArgs, (AppWidgetHostView) null, pendingRequestArgs.sW(), 500);
                    return;
                }
                return;
            }
        }
        if (i == 10) {
            if (i2 == -1 && this.zQ.ns()) {
                this.zQ.setCurrentPage(this.zQ.getPageNearestToCenterOfScreen());
                ac(false);
                return;
            }
            return;
        }
        if (i == 9 || i == 5) {
            int intExtra2 = intent != null ? intent.getIntExtra(al.d.EH, -1) : -1;
            if (intExtra2 >= 0) {
                sX = intExtra2;
            }
            if (sX < 0 || i2 == 0) {
                Log.e(TAG, "Error: appWidgetId (EXTRA_APPWIDGET_ID) was not returned from the widget configuration activity.");
                a(0, sX, pendingRequestArgs);
                this.zQ.a(true, new Runnable() { // from class: com.android.launcher3.Launcher.23
                    @Override // java.lang.Runnable
                    public void run() {
                        Launcher.this.a(false, 0, (Runnable) null);
                    }
                }, 500, false);
                return;
            } else {
                if (pendingRequestArgs.tH == -100) {
                    pendingRequestArgs.tG = p(pendingRequestArgs.tG);
                }
                final CellLayout u = this.zQ.u(pendingRequestArgs.tG);
                u.setDropPending(true);
                this.zQ.a(true, new Runnable() { // from class: com.android.launcher3.Launcher.34
                    @Override // java.lang.Runnable
                    public void run() {
                        Launcher.this.a(i2, sX, pendingRequestArgs);
                        u.setDropPending(false);
                    }
                }, 500, false);
                return;
            }
        }
        if (i == 13 || i == 12) {
            if (i2 == -1) {
                a(i, intent, sX, pendingRequestArgs);
                return;
            }
            return;
        }
        if (i == 1) {
            if (i2 == -1 && pendingRequestArgs.tH != -1) {
                a(i, intent, -1, pendingRequestArgs);
                this.zQ.a(true, runnable, 500, false);
            } else if (i2 == 0) {
                this.zQ.a(true, runnable, 500, false);
            }
        }
        this.pI.pv();
    }

    @Override // com.android.launcher3.BaseActivity, android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        b(i, i2, intent);
        if (this.AI != null) {
            this.AI.onActivityResult(i, i2, intent);
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        PendingRequestArgs pendingRequestArgs = this.AD;
        if (i == 14 && pendingRequestArgs != null && pendingRequestArgs.getRequestCode() == 14) {
            a((PendingRequestArgs) null);
            CellLayout c2 = c(pendingRequestArgs.tH, pendingRequestArgs.tG);
            View i2 = c2 != null ? c2.i(pendingRequestArgs.tN, pendingRequestArgs.tO) : null;
            Intent sY = pendingRequestArgs.sY();
            if (iArr.length > 0 && iArr[0] == 0) {
                a(i2, sY, (aa) null);
            } else {
                Toast.makeText(this, getString(ba.q.msg_no_phone_permission, new Object[]{getString(ba.q.derived_app_name)}), 0).show();
            }
        }
        if (this.AI != null) {
            this.AI.onRequestPermissionsResult(i, strArr, iArr);
        }
    }

    private long p(long j) {
        if (this.zQ.u(j) != null) {
            return j;
        }
        this.zQ.mO();
        return this.zQ.mS();
    }

    void a(final int i, final int i2, final PendingRequestArgs pendingRequestArgs) {
        Runnable runnable;
        AppWidgetHostView appWidgetHostView;
        int i3;
        CellLayout u = this.zQ.u(pendingRequestArgs.tG);
        if (i == -1) {
            final AppWidgetHostView a2 = this.zV.a((Context) this, i2, pendingRequestArgs.sW().aX(this));
            appWidgetHostView = a2;
            runnable = new Runnable() { // from class: com.android.launcher3.Launcher.36
                @Override // java.lang.Runnable
                public void run() {
                    Launcher.this.a(i2, pendingRequestArgs, a2, (LauncherAppWidgetProviderInfo) null);
                    Launcher.this.a(i != 0, 500, (Runnable) null);
                }
            };
            i3 = 3;
        } else if (i == 0) {
            this.zV.deleteAppWidgetId(i2);
            runnable = null;
            appWidgetHostView = null;
            i3 = 4;
        } else {
            runnable = null;
            appWidgetHostView = null;
            i3 = 0;
        }
        if (this.pI.getAnimatedView() != null) {
            this.zQ.a((aa) pendingRequestArgs, u, (DragView) this.pI.getAnimatedView(), runnable, i3, (View) appWidgetHostView, true);
        } else if (runnable != null) {
            runnable.run();
        }
    }

    @Override // android.app.Activity
    protected void onStop() {
        super.onStop();
        o.Y(false);
        if (this.AI != null) {
            this.AI.onStop();
        }
        if (bf.Jr) {
            this.zV.stopListening();
        }
        NotificationListener.rR();
    }

    @Override // android.app.Activity
    protected void onStart() {
        super.onStart();
        o.Y(true);
        if (this.AI != null) {
            this.AI.onStart();
        }
        if (bf.Jr) {
            this.zV.startListening();
        }
        if (!jG()) {
            NotificationListener.a(this.Ar);
        }
        if (this.Aq && this.pI.getBackground() != null) {
            if (this.Ap != null) {
                this.Ap.cancel();
            }
            this.pI.getBackground().setAlpha(0);
            this.Ap = ObjectAnimator.ofInt(this.pI.getBackground(), ac.Bz, 0, 255);
            this.Ap.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.Launcher.37
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    Launcher.this.Ap = null;
                }
            });
            this.Ap.setDuration(600L);
            this.Ap.setStartDelay(bf.Jv ? getWindow().getTransitionBackgroundFadeDuration() : 0L);
            this.Ap.start();
        }
        this.Aq = false;
        jg();
    }

    private void jg() {
        boolean a2 = com.mimikko.common.utils.h.a((Context) this, com.mimikko.common.settings.b.bKT, false);
        if (this.Ay != a2) {
            if (a2) {
                this.Al.X(this);
            } else {
                this.Al.kZ();
            }
        }
        this.Ay = a2;
    }

    @Override // com.android.launcher3.BaseActivity, android.app.Activity
    protected void onResume() {
        if (this.AI != null) {
            this.AI.kP();
        }
        super.onResume();
        gV().rh();
        km();
        if (this.Ae == State.WORKSPACE) {
            ac(false);
        } else if (this.Ae == State.APPS) {
            f(false, !(this.Aw != null));
        } else if (this.Ae == State.WIDGETS) {
            g(false, false);
        }
        if (this.Ae != State.APPS) {
            jS();
        }
        this.Ae = State.NONE;
        this.mPaused = false;
        if (this.Ah) {
            aa(true);
            this.Al.ad(jW());
            this.Ah = false;
        }
        if (this.Ai.size() > 0) {
            for (int i = 0; i < this.Ai.size(); i++) {
                this.Ai.get(i).run();
            }
            this.Ai.clear();
        }
        if (this.Aj.size() > 0) {
            for (int i2 = 0; i2 < this.Aj.size(); i2++) {
                this.Aj.get(i2).run();
            }
            this.Aj.clear();
        }
        if (this.Aw != null) {
            this.Aw.setStayPressed(false);
        }
        if (!jG()) {
            jt().mX();
        }
        if (this.zQ.getCustomContentCallbacks() != null && !this.Av && this.zQ.nk()) {
            this.zQ.getCustomContentCallbacks().ag(true);
        }
        this.Av = false;
        a(Workspace.State.NORMAL, this.zQ.getState());
        this.zQ.onResume();
        InstallShortcutReceiver.a(1, this);
        this.Al.ld();
        if (this.AI != null) {
            this.AI.onResume();
        }
        if (this.zG) {
            this.zG = false;
            bf.aj(this);
        }
    }

    @Override // com.android.launcher3.BaseActivity, android.app.Activity
    protected void onPause() {
        InstallShortcutReceiver.W(1);
        super.onPause();
        this.mPaused = true;
        this.zS.pk();
        this.zS.pn();
        if (this.zQ.getCustomContentCallbacks() != null) {
            this.zQ.getCustomContentCallbacks().onHide();
        }
        if (this.AI != null) {
            this.AI.onPause();
        }
    }

    class d implements c {
        d() {
        }

        @Override // com.android.launcher3.Launcher.c
        public void q(float f) {
            if (Launcher.this.zQ != null) {
                Launcher.this.zQ.E(f);
            }
        }
    }

    protected boolean jh() {
        if (this.AI != null) {
            return this.AI.jh();
        }
        return bf.Jq || !getResources().getBoolean(ba.e.allow_rotation);
    }

    public void a(View view, a aVar, String str) {
        this.zQ.a(view, aVar, str);
    }

    public int ji() {
        return this.zQ.getPaddingTop();
    }

    @Override // android.app.Activity
    public Object onRetainNonConfigurationInstance() {
        if (this.Al.b(this)) {
            this.Al.lc();
        }
        return Boolean.TRUE;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        this.Ao = z;
        if (this.AI != null) {
            this.AI.onWindowFocusChanged(z);
        }
    }

    @Override // com.android.launcher3.LauncherModel.b
    public boolean hasFocus() {
        return this.Ao;
    }

    private boolean jj() {
        return !((InputMethodManager) getSystemService("input_method")).isFullscreenMode();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        int unicodeChar = keyEvent.getUnicodeChar();
        boolean onKeyDown = super.onKeyDown(i, keyEvent);
        boolean z = unicodeChar > 0 && !Character.isWhitespace(unicodeChar);
        if (!onKeyDown && jj() && z && TextKeyListener.getInstance().onKeyDown(this.zQ, this.Af, i, keyEvent) && this.Af != null && this.Af.length() > 0) {
            return onSearchRequested();
        }
        if (i == 82 && keyEvent.isLongPress()) {
            return true;
        }
        return onKeyDown;
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (i == 82) {
            if (!jD() && !this.zS.isDragging()) {
                AbstractFloatingView.a(this);
                this.zQ.nq();
                if (this.zH == State.WORKSPACE && !this.zQ.ns() && !this.zQ.mV()) {
                    this.zY.requestFocus();
                    e(true, true);
                }
            }
            return true;
        }
        return super.onKeyUp(i, keyEvent);
    }

    private String jk() {
        return this.Af.toString();
    }

    @Override // com.android.launcher3.ah
    public void jl() {
        this.Af.clear();
        this.Af.clearSpans();
        Selection.setSelection(this.Af, 0);
    }

    private void d(Bundle bundle) {
        if (bundle == null) {
            return;
        }
        int i = bundle.getInt(zC, State.WORKSPACE.ordinal());
        State[] values = State.values();
        State state = (i < 0 || i >= values.length) ? State.WORKSPACE : values[i];
        if (state == State.APPS || state == State.WIDGETS) {
            this.Ae = state;
        }
        PendingRequestArgs pendingRequestArgs = (PendingRequestArgs) bundle.getParcelable(zD);
        if (pendingRequestArgs != null) {
            a(pendingRequestArgs);
        }
        this.AC = (ActivityResultInfo) bundle.getParcelable(zE);
    }

    protected void jm() {
        this.pI = (DragLayer) findViewById(ba.j.drag_layer);
        this.AF = this.pI.getFocusIndicatorHelper();
        this.zQ = (Workspace) this.pI.findViewById(ba.j.workspace);
        this.zQ.u(this.pI);
        this.zR.setSystemUiVisibility(1792);
        this.pI.setup(this, this.zS, this.Ac);
        this.zX = (Hotseat) findViewById(ba.j.hotseat);
        if (this.zX != null) {
            this.zX.setOnLongClickListener(this);
        }
        jn();
        this.zQ.setHapticFeedbackEnabled(false);
        this.zQ.setOnLongClickListener(this);
        this.zQ.setup(this.zS);
        this.zQ.nd();
        this.zQ.B((View) null);
        this.zS.a((b.a) this.zQ);
        this.rU = (DropTargetBar) this.pI.findViewById(ba.j.drop_target_bar);
        this.Ab = (MimikkoAllAppsContainerView) findViewById(ba.j.mimikko_apps_view);
        this.Ad = (WidgetsContainerView) findViewById(ba.j.widgets_view);
        this.zS.I(this.zQ);
        this.zS.b((m) this.zQ);
        this.rU.setup(this.zS);
    }

    protected void jn() {
        this.zY = (ViewGroup) findViewById(ba.j.overview_panel);
        new ar() { // from class: com.android.launcher3.Launcher.38
            @Override // com.android.launcher3.ar
            public void l(View view) {
                atr.XL().eA("/launcher_settings/main").cn(Launcher.this);
            }
        }.m(findViewById(ba.j.settings_button));
        this.Aa = findViewById(ba.j.widget_button);
        new ar(2) { // from class: com.android.launcher3.Launcher.39
            @Override // com.android.launcher3.ar
            public void l(View view) {
                Launcher.this.onClickAddWidgetButton(view);
            }
        }.m(this.Aa);
        new ar() { // from class: com.android.launcher3.Launcher.40
            @Override // com.android.launcher3.ar
            public void l(View view) {
                atr.XL().eA("/apphider/password").cn(Launcher.this);
            }
        }.m(findViewById(ba.j.app_hide_button));
        new ar() { // from class: com.android.launcher3.Launcher.2
            @Override // com.android.launcher3.ar
            public void l(View view) {
                atr.XL().eA("/checkin/sign").cn(Launcher.this);
            }
        }.m(findViewById(ba.j.sign_button));
        new ar() { // from class: com.android.launcher3.Launcher.3
            @Override // com.android.launcher3.ar
            public void l(View view) {
            }
        }.m(findViewById(ba.j.batch_add_button));
        this.zY.setAlpha(0.0f);
    }

    public void setAllAppsButton(View view) {
        this.zZ = view;
    }

    public View jo() {
        return this.zZ;
    }

    public View jp() {
        return this.Aa;
    }

    public View c(bb bbVar) {
        return a((ViewGroup) this.zQ.getChildAt(this.zQ.getCurrentPage()), bbVar);
    }

    public View a(ViewGroup viewGroup, bb bbVar) {
        BubbleTextView bubbleTextView = (BubbleTextView) LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.app_icon, viewGroup, false);
        bubbleTextView.a(bbVar);
        bubbleTextView.setOnClickListener(this);
        bubbleTextView.setOnFocusChangeListener(this.AF);
        return bubbleTextView;
    }

    private void a(Intent intent, long j, long j2, int i, int i2, PendingRequestArgs pendingRequestArgs) {
        bb bbVar;
        long j3;
        View view;
        CellLayout cellLayout;
        int[] iArr;
        char c2;
        boolean a2;
        if (pendingRequestArgs.getRequestCode() != 1 || pendingRequestArgs.sY().getComponent() == null) {
            return;
        }
        int[] iArr2 = this.zW;
        CellLayout c3 = c(j, j2);
        bb a3 = bf.Jq ? com.android.launcher3.compat.l.a(this, com.android.launcher3.compat.l.getPinItemRequest(intent), 0L) : null;
        if (a3 == null) {
            bb e2 = Process.myUserHandle().equals(pendingRequestArgs.yl) ? InstallShortcutReceiver.e(this, intent) : null;
            if (e2 == null) {
                Log.e(TAG, "Unable to parse a valid custom shortcut result");
                return;
            }
            if (!new com.android.launcher3.util.t(this).b(e2.intent, pendingRequestArgs.sY().getComponent().getPackageName())) {
                Log.e(TAG, "Ignoring malicious intent " + e2.intent.toUri(0));
                return;
            }
            bbVar = e2;
            j3 = 0;
        } else {
            bbVar = a3;
            j3 = 0;
        }
        if (j < j3) {
            View c4 = c(bbVar);
            if (i >= 0 && i2 >= 0) {
                iArr2[0] = i;
                iArr2[1] = i2;
                view = c4;
                if (this.zQ.a(c4, j, c3, iArr2, 0.0f, true, null, null)) {
                    return;
                }
                m.a aVar = new m.a();
                aVar.wl = bbVar;
                cellLayout = c3;
                iArr = iArr2;
                if (this.zQ.a(view, cellLayout, iArr, 0.0f, aVar, true)) {
                    return;
                }
                c2 = 1;
                a2 = true;
            } else {
                view = c4;
                cellLayout = c3;
                iArr = iArr2;
                c2 = 1;
                a2 = cellLayout.a(iArr, 1, 1);
            }
            if (!a2) {
                this.zQ.D(cellLayout);
                return;
            } else {
                jz().d(bbVar, j, j2, iArr[0], iArr[c2]);
                this.zQ.b(view, bbVar);
                return;
            }
        }
        FolderIcon q = q(j);
        if (q != null) {
            ((q) q.getTag()).a(bbVar, pendingRequestArgs.zh, false);
            return;
        }
        Log.e(TAG, "Could not find folder with id " + j + " to add shortcut.");
    }

    public FolderIcon q(final long j) {
        return (FolderIcon) this.zQ.a(new Workspace.c() { // from class: com.android.launcher3.Launcher.4
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                return aaVar != null && aaVar.id == j;
            }
        });
    }

    void a(int i, aa aaVar, AppWidgetHostView appWidgetHostView, LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo) {
        if (launcherAppWidgetProviderInfo == null) {
            launcherAppWidgetProviderInfo = this.zU.aU(i);
        }
        if (launcherAppWidgetProviderInfo.Cs) {
            i = -100;
        }
        af afVar = new af(i, launcherAppWidgetProviderInfo.provider);
        afVar.spanX = aaVar.spanX;
        afVar.spanY = aaVar.spanY;
        afVar.zf = aaVar.zf;
        afVar.zg = aaVar.zg;
        afVar.yl = bf.Jv ? launcherAppWidgetProviderInfo.getUser() : com.android.launcher3.compat.r.oY();
        jz().d(afVar, aaVar.tH, aaVar.tG, aaVar.tN, aaVar.tO);
        if (appWidgetHostView == null) {
            appWidgetHostView = this.zV.a((Context) this, i, launcherAppWidgetProviderInfo);
        }
        appWidgetHostView.setVisibility(0);
        a(appWidgetHostView, afVar);
        this.zQ.b(appWidgetHostView, afVar);
    }

    private void a(AppWidgetHostView appWidgetHostView, af afVar) {
        appWidgetHostView.setTag(afVar);
        afVar.a(this, appWidgetHostView);
        appWidgetHostView.setFocusable(true);
        appWidgetHostView.setOnFocusChangeListener(this.AF);
    }

    public void c(final Set<com.android.launcher3.util.u> set) {
        Runnable runnable = new Runnable() { // from class: com.android.launcher3.Launcher.6
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.zQ.c(set);
                Launcher.this.Ab.c(set);
                PopupContainerWithArrow h = PopupContainerWithArrow.h(Launcher.this);
                if (h != null) {
                    h.d(set);
                }
            }
        };
        if (f(runnable)) {
            return;
        }
        runnable.run();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        o.d(getWindow().getDecorView());
        if (this.AI != null) {
            this.AI.onAttachedToWindow();
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.AI != null) {
            this.AI.onDetachedFromWindow();
        }
    }

    public void onWindowVisibilityChanged(int i) {
        if (i == 0) {
            if (!this.Ag) {
                this.zQ.getViewTreeObserver().addOnDrawListener(new ViewTreeObserver.OnDrawListener() { // from class: com.android.launcher3.Launcher.7
                    private boolean mStarted = false;

                    @Override // android.view.ViewTreeObserver.OnDrawListener
                    public void onDraw() {
                        if (this.mStarted) {
                            return;
                        }
                        this.mStarted = true;
                        if (Launcher.this.zQ != null) {
                            Launcher.this.zQ.postDelayed(Launcher.this.AB, 500L);
                            Launcher.this.zQ.post(new Runnable() { // from class: com.android.launcher3.Launcher.7.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    if (Launcher.this.zQ == null || Launcher.this.zQ.getViewTreeObserver() == null) {
                                        return;
                                    }
                                    Launcher.this.zQ.getViewTreeObserver().removeOnDrawListener(this);
                                }
                            });
                        }
                    }
                });
            }
            jl();
        }
    }

    public DragLayer jq() {
        return this.pI;
    }

    public BaseContainerView jr() {
        return this.Ab;
    }

    public WidgetsContainerView js() {
        return this.Ad;
    }

    public Workspace jt() {
        return this.zQ;
    }

    public Hotseat ju() {
        return this.zX;
    }

    public ViewGroup jv() {
        return this.zY;
    }

    public DropTargetBar jw() {
        return this.rU;
    }

    public ae jx() {
        return this.zV;
    }

    public LauncherModel jy() {
        return this.Al;
    }

    public com.android.launcher3.model.j jz() {
        return this.Am;
    }

    @Override // com.android.launcher3.ah
    public SharedPreferences jA() {
        return this.Au;
    }

    public View jB() {
        return this.zZ;
    }

    public int getOrientation() {
        return this.mOrientation;
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        final boolean z = (this.Ao || intent.getBooleanExtra("home_has_focus", false)) && (intent.getFlags() & 4194304) != 4194304;
        if (b(intent, z)) {
            return;
        }
        boolean z2 = z && this.zH == State.WORKSPACE && AbstractFloatingView.b(this) == null;
        boolean z3 = this.zQ.ns() || jL();
        boolean equals = "android.intent.action.MAIN".equals(intent.getAction());
        if (equals) {
            if (this.zQ == null) {
                return;
            }
            he gV = gV();
            this.zQ.nq();
            AbstractFloatingView b2 = AbstractFloatingView.b(this);
            if (b2 instanceof PopupContainerWithArrow) {
                gV.b(0, b2.getExtendedTouchView(), 9);
            } else if (b2 instanceof Folder) {
                gV.b(0, ((Folder) b2).getFolderIcon(), 3);
            } else if (z) {
                gV.f(0, this.zQ.getState().containerType, this.zQ.getCurrentPage());
            }
            AbstractFloatingView.a(this, z);
            jR();
            if (z) {
                ac(true);
            } else {
                this.Ae = State.WORKSPACE;
            }
            View peekDecorView = getWindow().peekDecorView();
            if (peekDecorView != null && peekDecorView.getWindowToken() != null) {
                ((InputMethodManager) getSystemService("input_method")).hideSoftInputFromWindow(peekDecorView.getWindowToken(), 0);
            }
            if (!z && this.Ab != null) {
                this.Ab.reset();
            }
            if (!z && this.Ad != null) {
                this.Ad.nR();
            }
            if (this.AI != null) {
                this.AI.kQ();
            }
        }
        PinItemDragListener.a(this, intent);
        if (this.AI != null) {
            this.AI.onNewIntent(intent);
        }
        if (equals) {
            final String stringExtra = intent.getStringExtra(com.mimikko.common.utils.b.bLT);
            if (!TextUtils.isEmpty(stringExtra)) {
                this.zQ.post(new Runnable() { // from class: com.android.launcher3.Launcher.8
                    @Override // java.lang.Runnable
                    public void run() {
                        if (Launcher.this.zQ != null) {
                            if (TextUtils.equals(stringExtra, com.mimikko.common.utils.b.bLU)) {
                                Launcher.this.zQ.az(z);
                            } else if (TextUtils.equals(stringExtra, com.mimikko.common.utils.b.bLW)) {
                                Launcher.this.zQ.aA(z);
                            } else if (TextUtils.equals(stringExtra, com.mimikko.common.utils.b.bLV)) {
                                Launcher.this.zQ.aB(z);
                            }
                        }
                    }
                });
                return;
            }
            boolean z4 = this.AI == null || this.AI.kV();
            if (!z2 || this.zQ.mH() || z3 || !z4) {
                return;
            }
            this.Av = true;
            this.zQ.post(new Runnable() { // from class: com.android.launcher3.Launcher.9
                @Override // java.lang.Runnable
                public void run() {
                    if (Launcher.this.zQ != null) {
                        Launcher.this.zQ.az(true);
                    }
                }
            });
        }
    }

    @Override // android.app.Activity
    public void onRestoreInstanceState(Bundle bundle) {
        try {
            super.onRestoreInstanceState(bundle);
            Iterator<Integer> it = this.At.iterator();
            while (it.hasNext()) {
                this.zQ.az(it.next().intValue());
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        if (this.zQ.getChildCount() > 0) {
            bundle.putInt(zB, this.zQ.getCurrentPageOffsetFromCustomContent());
        }
        super.onSaveInstanceState(bundle);
        if (this.Ab != null && this.Ab.getVisibility() == 0) {
            this.zH = State.APPS;
        }
        bundle.putInt(zC, this.zH.ordinal());
        AbstractFloatingView.a(this, false);
        if (this.AD != null) {
            bundle.putParcelable(zD, this.AD);
        }
        if (this.AC != null) {
            bundle.putParcelable(zE, this.AC);
        }
        if (this.AI != null) {
            this.AI.onSaveInstanceState(bundle);
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        unregisterReceiver(this.AJ);
        this.zQ.removeCallbacks(this.AB);
        this.zQ.nB();
        if (this.Al.b(this)) {
            this.Al.lc();
            ad.T(this).d(null);
        }
        if (this.AH != null) {
            this.Au.unregisterOnSharedPreferenceChangeListener(this.AH);
        }
        try {
            this.zV.stopListening();
        } catch (NullPointerException e2) {
            Log.w(TAG, "problem while stopping AppWidgetHost during Launcher destruction", e2);
        }
        this.zV = null;
        TextKeyListener.getInstance().release();
        ((AccessibilityManager) getSystemService("accessibility")).removeAccessibilityStateChangeListener(this);
        ac.ks();
        jX();
        if (this.AI != null) {
            this.AI.onDestroy();
        }
    }

    @Override // com.android.launcher3.BaseActivity
    /* renamed from: getAccessibilityDelegate, reason: merged with bridge method [inline-methods] */
    public LauncherAccessibilityDelegate gU() {
        return this.An;
    }

    public com.android.launcher3.dragndrop.b jC() {
        return this.zS;
    }

    @Override // android.app.Activity
    public void startActivityForResult(Intent intent, int i, Bundle bundle) {
        super.startActivityForResult(intent, i, bundle);
    }

    @Override // android.app.Activity
    public void startIntentSenderForResult(IntentSender intentSender, int i, Intent intent, int i2, int i3, int i4, Bundle bundle) {
        try {
            super.startIntentSenderForResult(intentSender, i, intent, i2, i3, i4, bundle);
        } catch (IntentSender.SendIntentException unused) {
            throw new ActivityNotFoundException();
        }
    }

    @Override // android.app.Activity
    public void startSearch(String str, boolean z, Bundle bundle, boolean z2) {
        if (str == null) {
            str = jk();
        }
        if (bundle == null) {
            bundle = new Bundle();
            bundle.putString(ShareRequestParam.REQ_PARAM_SOURCE, "launcher-search");
        }
        if (this.AI == null || !this.AI.a(str, z, bundle)) {
            a(str, z, bundle, (Rect) null);
        }
        ac(true);
    }

    public void a(String str, boolean z, Bundle bundle, Rect rect) {
        Bundle bundle2;
        ComponentName globalSearchActivity = ((SearchManager) getSystemService("search")).getGlobalSearchActivity();
        if (globalSearchActivity == null) {
            Log.w(TAG, "No global search activity found.");
            return;
        }
        Intent intent = new Intent("android.search.action.GLOBAL_SEARCH");
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        intent.setComponent(globalSearchActivity);
        if (bundle == null) {
            bundle2 = new Bundle();
        } else {
            bundle2 = new Bundle(bundle);
        }
        if (!bundle2.containsKey(ShareRequestParam.REQ_PARAM_SOURCE)) {
            bundle2.putString(ShareRequestParam.REQ_PARAM_SOURCE, getPackageName());
        }
        intent.putExtra("app_data", bundle2);
        if (!TextUtils.isEmpty(str)) {
            intent.putExtra("query", str);
        }
        if (z) {
            intent.putExtra("select_query", z);
        }
        intent.setSourceBounds(rect);
        try {
            startActivity(intent);
        } catch (ActivityNotFoundException unused) {
            Log.e(TAG, "Global search activity not found: " + globalSearchActivity);
        }
    }

    public boolean jD() {
        return this.zQ.nk();
    }

    public boolean jE() {
        return this.zQ.nH();
    }

    @Override // android.app.Activity
    public boolean onPrepareOptionsMenu(Menu menu) {
        super.onPrepareOptionsMenu(menu);
        if (this.AI != null) {
            return this.AI.onPrepareOptionsMenu(menu);
        }
        return false;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onSearchRequested() {
        startSearch(null, false, null, true);
        return true;
    }

    public boolean jF() {
        return this.Ag || this.AD != null;
    }

    public boolean jG() {
        return this.Ag;
    }

    private void aa(boolean z) {
        boolean jF = jF();
        this.Ag = z;
        if (jF != jF()) {
            jH();
        }
    }

    public void a(PendingRequestArgs pendingRequestArgs) {
        boolean jF = jF();
        this.AD = pendingRequestArgs;
        if (jF != jF()) {
            jH();
        }
    }

    protected void jH() {
        if (this.AI != null) {
            this.AI.jH();
        }
    }

    void a(int i, aa aaVar, AppWidgetHostView appWidgetHostView, WidgetAddFlowHandler widgetAddFlowHandler) {
        a(i, aaVar, appWidgetHostView, widgetAddFlowHandler, 0);
    }

    void a(int i, aa aaVar, AppWidgetHostView appWidgetHostView, WidgetAddFlowHandler widgetAddFlowHandler, int i2) {
        if (widgetAddFlowHandler.a(this, i, aaVar, 5)) {
            return;
        }
        Runnable runnable = new Runnable() { // from class: com.android.launcher3.Launcher.10
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.a(true, 500, (Runnable) null);
            }
        };
        a(i, aaVar, appWidgetHostView, widgetAddFlowHandler.aX(this));
        this.zQ.a(true, runnable, i2, false);
    }

    protected void ab(boolean z) {
        AbstractFloatingView.a(this, z);
        this.zQ.ab(z);
    }

    public void a(av avVar, long j, long j2, int[] iArr, int i, int i2) {
        avVar.tH = j;
        avVar.tG = j2;
        if (iArr != null) {
            avVar.tN = iArr[0];
            avVar.tO = iArr[1];
        }
        avVar.spanX = i;
        avVar.spanY = i2;
        int i3 = avVar.ze;
        if (i3 != 1) {
            switch (i3) {
                case 4:
                case 5:
                    a((com.android.launcher3.widget.b) avVar);
                    return;
                default:
                    throw new IllegalStateException("Unknown item type: " + avVar.ze);
            }
        }
        a((com.android.launcher3.widget.a) avVar);
    }

    private void a(com.android.launcher3.widget.a aVar) {
        a(PendingRequestArgs.a(1, new Intent("android.intent.action.CREATE_SHORTCUT").setComponent(aVar.componentName), aVar));
        if (aVar.afh.c(this, 1)) {
            return;
        }
        b(1, 0, null);
    }

    protected void a(com.android.launcher3.widget.b bVar) {
        AppWidgetHostView appWidgetHostView = bVar.aoD;
        WidgetAddFlowHandler pG = bVar.pG();
        if (appWidgetHostView != null) {
            jq().removeView(appWidgetHostView);
            a(appWidgetHostView.getAppWidgetId(), bVar, appWidgetHostView, pG);
            bVar.aoD = null;
        } else {
            int allocateAppWidgetId = jx().allocateAppWidgetId();
            if (this.zU.a(allocateAppWidgetId, bVar.aoC, bVar.aoE)) {
                a(allocateAppWidgetId, bVar, (AppWidgetHostView) null, pG);
            } else {
                pG.b(this, allocateAppWidgetId, bVar, 11);
            }
        }
    }

    FolderIcon a(CellLayout cellLayout, long j, long j2, int i, int i2) {
        q qVar = new q();
        qVar.title = getText(ba.q.folder_name);
        jz().d(qVar, j, j2, i, i2);
        FolderIcon a2 = FolderIcon.a(ba.m.folder_icon, this, cellLayout, qVar);
        this.zQ.b(a2, qVar);
        this.zQ.F(a2).getShortcutsAndWidgets().A(a2);
        return a2;
    }

    public boolean a(View view, aa aaVar, boolean z) {
        if (aaVar instanceof bb) {
            View x = this.zQ.x(aaVar.tH);
            if (x instanceof FolderIcon) {
                ((q) x.getTag()).c((bb) aaVar, true);
            } else {
                this.zQ.E(view);
            }
            if (z) {
                jz().n(aaVar);
            }
        } else if (aaVar instanceof q) {
            q qVar = (q) aaVar;
            if (view instanceof FolderIcon) {
                ((FolderIcon) view).removeListeners();
            }
            this.zQ.E(view);
            if (z) {
                jz().c(qVar);
            }
        } else {
            if (!(aaVar instanceof af)) {
                return false;
            }
            af afVar = (af) aaVar;
            this.zQ.E(view);
            if (z) {
                a(afVar);
            }
        }
        return true;
    }

    /* JADX WARN: Type inference failed for: r1v2, types: [com.android.launcher3.Launcher$11] */
    public void a(final af afVar) {
        final ae jx = jx();
        if (jx != null && !afVar.kM() && afVar.kN()) {
            new AsyncTask<Void, Void, Void>() { // from class: com.android.launcher3.Launcher.11
                @Override // android.os.AsyncTask
                public Void doInBackground(Void... voidArr) {
                    jx.deleteAppWidgetId(afVar.Cl);
                    return null;
                }
            }.executeOnExecutor(bf.THREAD_POOL_EXECUTOR, new Void[0]);
        }
        jz().n(afVar);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return keyEvent.getKeyCode() == 3 || super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.AI == null || !this.AI.kR()) {
            if (this.zS.isDragging()) {
                this.zS.pk();
                return;
            }
            he gV = gV();
            AbstractFloatingView b2 = AbstractFloatingView.b(this);
            if (b2 != null) {
                if (b2.getActiveTextView() != null) {
                    b2.getActiveTextView().iu();
                    return;
                }
                if (b2 instanceof PopupContainerWithArrow) {
                    gV.b(1, b2.getExtendedTouchView(), 9);
                } else if (b2 instanceof Folder) {
                    gV.b(1, ((Folder) b2).getFolderIcon(), 3);
                }
                b2.close(true);
                return;
            }
            if (jM()) {
                gV.P(1, 4);
                ac(true);
            } else if (jN()) {
                gV.P(1, 5);
                ad(true);
            } else if (this.zQ.ns()) {
                gV.P(1, 6);
                ac(true);
            } else {
                this.zQ.nq();
                this.zQ.ng();
            }
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view.getWindowToken() != null && this.zQ.mW()) {
            if (view instanceof Workspace) {
                if (this.zQ.ns()) {
                    gV().c(0, 0, 6, this.zQ.getCurrentPage());
                    ac(true);
                    return;
                }
                return;
            }
            if (view instanceof CellLayout) {
                if (this.zQ.ns()) {
                    int indexOfChild = this.zQ.indexOfChild(view);
                    gV().c(0, 0, 6, indexOfChild);
                    this.zQ.ay(indexOfChild);
                    ac(true);
                    return;
                }
                return;
            }
            Object tag = view.getTag();
            if (tag instanceof bb) {
                f(view);
                return;
            }
            if (tag instanceof q) {
                if (view instanceof FolderIcon) {
                    h(view);
                }
            } else {
                if ((view instanceof PageIndicator) || (view == this.zZ && this.zZ != null)) {
                    e(view);
                    return;
                }
                if (tag instanceof com.android.launcher3.e) {
                    g(view);
                } else if ((tag instanceof af) && (view instanceof PendingAppWidgetHostView)) {
                    a((PendingAppWidgetHostView) view);
                }
            }
        }
    }

    public void a(PendingAppWidgetHostView pendingAppWidgetHostView) {
        if (this.zJ) {
            Toast.makeText(this, ba.q.safemode_widget_error, 0).show();
            return;
        }
        af afVar = (af) pendingAppWidgetHostView.getTag();
        if (pendingAppWidgetHostView.mk()) {
            LauncherAppWidgetProviderInfo c2 = this.zU.c(afVar.Cm, afVar.yl);
            if (c2 == null) {
                return;
            }
            WidgetAddFlowHandler widgetAddFlowHandler = new WidgetAddFlowHandler(c2);
            if (afVar.ac(1)) {
                if (afVar.ac(16)) {
                    widgetAddFlowHandler.b(this, afVar.Cl, afVar, 12);
                    return;
                }
                return;
            }
            widgetAddFlowHandler.a(this, afVar, 13);
            return;
        }
        a(pendingAppWidgetHostView, afVar.Cm.getPackageName(), afVar.Co >= 0);
    }

    protected void e(View view) {
        if (!jM()) {
            gV().Q(0, 1);
            f(true, true);
        } else {
            ac(true);
        }
    }

    private void a(final View view, final String str, boolean z) {
        if (z) {
            a(view, str);
        } else {
            new AlertDialog.Builder(this).setTitle(ba.q.abandoned_promises_title).setMessage(ba.q.abandoned_promise_explanation).setPositiveButton(ba.q.abandoned_search, new DialogInterface.OnClickListener() { // from class: com.android.launcher3.Launcher.14
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    Launcher.this.a(view, str);
                }
            }).setNeutralButton(ba.q.abandoned_clean_this, new DialogInterface.OnClickListener() { // from class: com.android.launcher3.Launcher.13
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    Launcher.this.zQ.f(str, Process.myUserHandle());
                }
            }).create().show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(View view, String str) {
        if (a(view, com.android.launcher3.util.t.aN(str), (aa) view.getTag()) && (view instanceof BubbleTextView)) {
            this.Aw = (BubbleTextView) view;
            this.Aw.setStayPressed(true);
        }
    }

    protected void f(View view) {
        Object tag = view.getTag();
        if (!(tag instanceof bb)) {
            throw new IllegalArgumentException("Input must be a Shortcut");
        }
        bb bbVar = (bb) tag;
        if (bbVar.pt != 0 && (bbVar.pt & (-5) & (-9)) != 0) {
            if (!TextUtils.isEmpty(bbVar.IE)) {
                Toast.makeText(this, bbVar.IE, 0).show();
                return;
            }
            int i = ba.q.activity_not_available;
            if ((bbVar.pt & 1) != 0) {
                i = ba.q.safemode_shortcut_error;
            } else if ((bbVar.pt & 16) != 0 || (bbVar.pt & 32) != 0) {
                i = ba.q.shortcut_not_available;
            }
            Toast.makeText(this, i, 0).show();
            return;
        }
        if ((view instanceof BubbleTextView) && bbVar.ms()) {
            String packageName = bbVar.intent.getComponent() != null ? bbVar.intent.getComponent().getPackageName() : bbVar.intent.getPackage();
            if (!TextUtils.isEmpty(packageName)) {
                a(view, packageName, bbVar.av(4));
                return;
            }
        }
        g(view);
    }

    protected void g(View view) {
        Intent intent;
        aa aaVar = (aa) view.getTag();
        if (aaVar instanceof az) {
            intent = ((az) aaVar).mo();
        } else {
            intent = aaVar.getIntent();
        }
        if (intent == null) {
            throw new IllegalArgumentException("Input must have a valid intent");
        }
        boolean a2 = a(view, intent, aaVar);
        gV().a(view, intent);
        if (a2 && (view instanceof BubbleTextView)) {
            this.Aw = (BubbleTextView) view;
            this.Aw.setStayPressed(true);
        }
    }

    protected void h(View view) {
        if (!(view instanceof FolderIcon)) {
            throw new IllegalArgumentException("Input must be a FolderIcon");
        }
        bgl.d(TAG, "onClickFolderIcon: mState=" + this.zH);
        Folder folder = ((FolderIcon) view).getFolder();
        if (folder.isOpen() || folder.isDestroyed() || this.zH != State.WORKSPACE) {
            return;
        }
        folder.animateOpen();
    }

    public void onClickAddWidgetButton(View view) {
        if (this.zJ) {
            Toast.makeText(this, ba.q.safemode_widget_error, 0).show();
        } else {
            g(true, true);
        }
    }

    public void onClickWallpaperPicker(View view) {
        Bundle i;
        if (!bf.ah(this)) {
            Toast.makeText(this, ba.q.msg_disabled_by_admin, 0).show();
            return;
        }
        float bJ = this.zQ.Le.bJ(this.zQ.am(this.zQ.getPageNearestToCenterOfScreen()));
        a(new PendingRequestArgs(new aa()));
        Intent putExtra = new Intent("android.intent.action.SET_WALLPAPER").putExtra(bf.JA, bJ);
        String string = getString(ba.q.wallpaper_picker_package);
        boolean z = !TextUtils.isEmpty(string);
        if (z) {
            putExtra.setPackage(string);
        }
        putExtra.setSourceBounds(j(view));
        if (z) {
            try {
                i = i(view);
            } catch (ActivityNotFoundException unused) {
                a((PendingRequestArgs) null);
                Toast.makeText(this, ba.q.activity_not_found, 0).show();
                return;
            }
        } else {
            i = null;
        }
        startActivityForResult(putExtra, 10, i);
    }

    public void onClickSettingsButton(View view) {
        Intent intent = new Intent("android.intent.action.APPLICATION_PREFERENCES").setPackage(getPackageName());
        intent.setSourceBounds(j(view));
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        startActivity(intent, i(view));
    }

    @Override // android.view.accessibility.AccessibilityManager.AccessibilityStateChangeListener
    public void onAccessibilityStateChanged(boolean z) {
        if (this.pI == null) {
            return;
        }
        this.pI.onAccessibilityStateChanged(z);
    }

    public void jI() {
        if (jD()) {
            kj();
        }
        if (jE()) {
            kj();
        }
    }

    protected void jJ() {
        if (this.AI != null) {
            this.AI.jJ();
        }
    }

    protected void jK() {
        if (this.AI != null) {
            this.AI.jK();
        }
    }

    public void a(Workspace.State state, Workspace.State state2) {
        boolean z = state != Workspace.State.NORMAL;
        if (state2 != Workspace.State.NORMAL) {
            jK();
        } else if (z) {
            jJ();
        }
    }

    private void a(Intent intent, Bundle bundle, aa aaVar) {
        try {
            StrictMode.VmPolicy vmPolicy = StrictMode.getVmPolicy();
            try {
                StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().detectAll().penaltyLog().build());
                if (aaVar.ze == 6) {
                    String mu = ((bb) aaVar).mu();
                    com.android.launcher3.shortcuts.a.aM(this).a(intent.getPackage(), mu, intent, bundle, aaVar.yl);
                } else {
                    startActivity(intent, bundle);
                }
                StrictMode.setVmPolicy(vmPolicy);
            } catch (Throwable th) {
                StrictMode.setVmPolicy(vmPolicy);
                throw th;
            }
        } catch (SecurityException e2) {
            if (intent.getComponent() == null && "android.intent.action.CALL".equals(intent.getAction()) && checkSelfPermission("android.permission.CALL_PHONE") != 0) {
                a(PendingRequestArgs.a(14, intent, aaVar));
                requestPermissions(new String[]{"android.permission.CALL_PHONE"}, 14);
                return;
            }
            throw e2;
        }
    }

    @TargetApi(23)
    public Bundle i(View view) {
        int i;
        int i2;
        Drawable icon;
        if (bf.Jt) {
            int measuredWidth = view.getMeasuredWidth();
            int measuredHeight = view.getMeasuredHeight();
            int i3 = 0;
            if (!(view instanceof BubbleTextView) || (icon = ((BubbleTextView) view).getIcon()) == null) {
                i = measuredWidth;
                i2 = 0;
            } else {
                Rect bounds = icon.getBounds();
                i3 = (measuredWidth - bounds.width()) / 2;
                i2 = view.getPaddingTop();
                i = bounds.width();
                measuredHeight = bounds.height();
            }
            return ActivityOptions.makeClipRevealAnimation(view, i3, i2, i, measuredHeight).toBundle();
        }
        if (bf.Ju) {
            return ActivityOptions.makeCustomAnimation(this, ba.a.task_open_enter, ba.a.no_anim).toBundle();
        }
        return null;
    }

    public Rect j(View view) {
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        return new Rect(iArr[0], iArr[1], iArr[0] + view.getWidth(), iArr[1] + view.getHeight());
    }

    public boolean a(View view, Intent intent, aa aaVar) {
        if (this.zJ && !bf.f(this, intent)) {
            Toast.makeText(this, ba.q.safemode_shortcut_error, 0).show();
            return false;
        }
        Bundle i = view != null && !intent.hasExtra(zA) ? i(view) : null;
        UserHandle userHandle = aaVar != null ? aaVar.yl : null;
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        if (view != null) {
            intent.setSourceBounds(j(view));
        }
        try {
            if (bf.Jt && (aaVar instanceof bb) && ((aaVar.ze == 1 || aaVar.ze == 6) && !((bb) aaVar).mr())) {
                a(intent, i, aaVar);
            } else if (userHandle == null) {
                startActivity(intent, i);
            } else {
                com.android.launcher3.compat.i.an(this).a(intent.getComponent(), userHandle, intent.getSourceBounds(), i);
            }
            bgl.d(TAG, "startActivitySafely tag=" + aaVar + ", intent=" + intent);
            return true;
        } catch (ActivityNotFoundException | NullPointerException e2) {
            Toast.makeText(this, ba.q.activity_not_found, 0).show();
            bgl.e(TAG, "startActivitySafely Unable to launch. tag=" + aaVar + " intent=" + intent, e2);
            return false;
        } catch (SecurityException e3) {
            bgl.e(TAG, "startActivitySafely Unable to launch. tag=" + aaVar + " intent=" + intent, e3);
            bht.a(this, "权限被拒绝!");
            return false;
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        this.AE = motionEvent.getX();
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        View view2;
        boolean z = false;
        if (!je() || jF() || this.zH != State.WORKSPACE) {
            return false;
        }
        boolean n = this.ri.n(this.AE);
        if (view instanceof Workspace) {
            if (this.zQ.ns() || this.zQ.mH() || n) {
                return false;
            }
            gV().c(1, 0, 1, this.zQ.getCurrentPage());
            ad(true);
            this.zQ.performHapticFeedback(0, 1);
            return true;
        }
        CellLayout.a aVar = null;
        if (view.getTag() instanceof aa) {
            CellLayout.a aVar2 = new CellLayout.a(view, (aa) view.getTag());
            view2 = aVar2.tF;
            this.AD = null;
            aVar = aVar2;
        } else {
            view2 = null;
        }
        if (!this.zS.isDragging()) {
            if (view2 == null) {
                if (this.zQ.ns()) {
                    this.zQ.x(view);
                    gV().g(1, 0, 6);
                } else {
                    if (n) {
                        return false;
                    }
                    gV().c(1, 0, 1, this.zQ.getCurrentPage());
                    ad(true);
                }
                this.zQ.performHapticFeedback(0, 1);
            } else {
                if (k(view) && this.ri.uT.Z(this.zX.p(aVar.tN, aVar.tO))) {
                    z = true;
                }
                if (!(view2 instanceof Folder) && !z) {
                    this.zQ.a(aVar, new com.android.launcher3.dragndrop.d());
                }
            }
        }
        return true;
    }

    public boolean k(View view) {
        return this.zX != null && view != null && (view instanceof CellLayout) && view == this.zX.getLayout();
    }

    public CellLayout c(long j, long j2) {
        if (j == -101) {
            if (this.zX != null) {
                return this.zX.getLayout();
            }
            return null;
        }
        return this.zQ.u(j2);
    }

    public boolean jL() {
        return jM();
    }

    public boolean jM() {
        return this.zH == State.APPS || this.Ae == State.APPS;
    }

    public boolean jN() {
        return this.zH == State.WIDGETS || this.Ae == State.WIDGETS;
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        super.onTrimMemory(i);
        if (i >= 20) {
            SQLiteDatabase.releaseMemory();
        }
        if (this.AI != null) {
            this.AI.onTrimMemory(i);
        }
    }

    public boolean ac(boolean z) {
        return a(z, (Runnable) null);
    }

    public boolean a(boolean z, Runnable runnable) {
        boolean z2 = (this.zH == State.WORKSPACE && this.zQ.getState() == Workspace.State.NORMAL) ? false : true;
        if (z2 || this.Ac.nW()) {
            if (this.zQ != null) {
                this.zQ.setVisibility(0);
                this.zI.a(this.zH, this.zQ.getState(), Workspace.State.NORMAL, z, runnable);
            }
            if (this.zZ != null) {
                this.zZ.requestFocus();
            }
        }
        a(State.WORKSPACE);
        if (z2) {
            getWindow().getDecorView().sendAccessibilityEvent(32);
        }
        return z2;
    }

    public void ad(boolean z) {
        e(z, false);
    }

    void e(boolean z, boolean z2) {
        Runnable runnable = z2 ? new Runnable() { // from class: com.android.launcher3.Launcher.15
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.zY.requestFocusFromTouch();
            }
        } : null;
        this.zQ.setVisibility(0);
        this.zI.a(this.zH, this.zQ.getState(), Workspace.State.OVERVIEW, z, runnable);
        a(State.WORKSPACE);
        this.zQ.requestDisallowInterceptTouchEvent(z);
    }

    public void a(State state) {
        this.zH = state;
        jO();
    }

    public void f(boolean z, boolean z2) {
        kh();
        if (z2) {
            jS();
        }
        a(State.APPS, z);
    }

    void g(boolean z, boolean z2) {
        if (z2) {
            this.Ad.nR();
        }
        a(State.WIDGETS, z);
        this.Ad.post(new Runnable() { // from class: com.android.launcher3.Launcher.16
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.Ad.requestFocus();
            }
        });
    }

    protected boolean a(State state, boolean z) {
        if (this.zH != State.WORKSPACE && this.zH != State.APPS_SPRING_LOADED && this.zH != State.WIDGETS_SPRING_LOADED && (this.zH != State.APPS || !this.Ac.nW())) {
            return false;
        }
        if (state != State.APPS && state != State.WIDGETS) {
            return false;
        }
        if (this.AA != null) {
            this.mHandler.removeCallbacks(this.AA);
            this.AA = null;
        }
        if (state == State.APPS) {
            this.zI.al(z);
        } else {
            this.zI.am(z);
        }
        a(state);
        AbstractFloatingView.a(this);
        getWindow().getDecorView().sendAccessibilityEvent(32);
        return true;
    }

    public Animator a(Workspace.State state, boolean z, gl glVar) {
        Workspace.State state2 = this.zQ.getState();
        Animator b2 = this.zQ.b(state, z, glVar);
        a(state2, state);
        return b2;
    }

    public void jP() {
        if (jQ()) {
            return;
        }
        this.zI.a(this.zH, this.zQ.getState(), Workspace.State.SPRING_LOADED, true, (Runnable) null);
        a(State.WORKSPACE_SPRING_LOADED);
    }

    public void a(final boolean z, int i, final Runnable runnable) {
        if (jQ()) {
            if (this.AA != null) {
                this.mHandler.removeCallbacks(this.AA);
            }
            this.AA = new Runnable() { // from class: com.android.launcher3.Launcher.17
                @Override // java.lang.Runnable
                public void run() {
                    if (z) {
                        Launcher.this.Ad.setVisibility(8);
                        Launcher.this.a(true, runnable);
                    } else {
                        Launcher.this.jR();
                    }
                    Launcher.this.AA = null;
                }
            };
            this.mHandler.postDelayed(this.AA, i);
        }
    }

    public boolean jQ() {
        return this.zH == State.WORKSPACE_SPRING_LOADED || this.zH == State.APPS_SPRING_LOADED || this.zH == State.WIDGETS_SPRING_LOADED;
    }

    public void jR() {
        if (this.zH == State.APPS_SPRING_LOADED) {
            f(true, false);
        } else if (this.zH == State.WIDGETS_SPRING_LOADED) {
            g(true, false);
        } else if (this.zH == State.WORKSPACE_SPRING_LOADED) {
            ac(true);
        }
    }

    public void jS() {
        List<com.android.launcher3.util.c<com.android.launcher3.e>> kW;
        if (this.AI == null || (kW = this.AI.kW()) == null) {
            return;
        }
        this.Ab.setPredictedApps(kW);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        boolean dispatchPopulateAccessibilityEvent = super.dispatchPopulateAccessibilityEvent(accessibilityEvent);
        List<CharSequence> text = accessibilityEvent.getText();
        text.clear();
        if (this.zH == State.APPS) {
            text.add(getString(ba.q.all_apps_button_label));
        } else if (this.zH == State.WIDGETS) {
            text.add(getString(ba.q.widget_button_text));
        } else if (this.zQ != null) {
            text.add(this.zQ.getCurrentPageDescription());
        } else {
            text.add(getString(ba.q.all_apps_home_button_label));
        }
        return dispatchPopulateAccessibilityEvent;
    }

    protected boolean f(Runnable runnable) {
        if (!this.mPaused) {
            return false;
        }
        if (runnable instanceof com.android.launcher3.util.x) {
            while (this.Ai.remove(runnable)) {
            }
        }
        this.Ai.add(runnable);
        return true;
    }

    public void g(Runnable runnable) {
        this.Aj.add(runnable);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public boolean jV() {
        if (!this.mPaused) {
            return false;
        }
        this.Ah = true;
        return true;
    }

    @Override // com.android.launcher3.LauncherModel.b
    public int jW() {
        if (this.zQ != null) {
            return this.zQ.getCurrentPage();
        }
        return 0;
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void jX() {
        this.Ai.clear();
        if (this.Ak != null) {
            this.Ak.th();
            this.Ak = null;
        }
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void jY() {
        AbstractFloatingView.a(this);
        aa(true);
        if (this.zQ == null) {
            return;
        }
        this.zQ.nD();
        this.zQ.mI();
        if (this.zX != null) {
            this.zX.iy();
        }
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void b(ArrayList<Long> arrayList) {
        if (this.zQ == null) {
            return;
        }
        if (arrayList.isEmpty()) {
            this.zQ.mO();
        }
        c(arrayList);
        if (jb()) {
            this.zQ.mK();
            jc();
        }
        jZ();
        this.zQ.ne();
    }

    public void c(ArrayList<Long> arrayList) {
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            this.zQ.s(arrayList.get(i).longValue());
        }
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(final ArrayList<Long> arrayList, final ArrayList<aa> arrayList2, final ArrayList<aa> arrayList3) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.18
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.a(arrayList, arrayList2, arrayList3);
            }
        }) || this.zQ == null) {
            return;
        }
        if (arrayList != null) {
            c(arrayList);
        }
        if (arrayList2 != null && !arrayList2.isEmpty()) {
            a((List<aa>) arrayList2, false);
        }
        if (arrayList3 != null && !arrayList3.isEmpty()) {
            a((List<aa>) arrayList3, true);
        }
        this.zQ.h(false, false);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(final List<aa> list, final boolean z) {
        View c2;
        CellLayout u;
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.19
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.a(list, z);
            }
        }) || this.zQ == null) {
            return;
        }
        final AnimatorSet kt = ac.kt();
        final ArrayList arrayList = new ArrayList();
        boolean z2 = z && kb();
        Workspace workspace = this.zQ;
        int size = list.size();
        long j = -1;
        for (int i = 0; i < size; i++) {
            aa aaVar = list.get(i);
            if (aaVar.tH != -101 || this.zX != null) {
                int i2 = aaVar.ze;
                if (i2 != 4) {
                    if (i2 != 6) {
                        switch (i2) {
                            case 0:
                            case 1:
                                break;
                            case 2:
                                c2 = FolderIcon.a(ba.m.folder_icon, this, (ViewGroup) workspace.getChildAt(workspace.getCurrentPage()), (q) aaVar);
                                break;
                            default:
                                throw new RuntimeException("Invalid Item Type");
                        }
                    }
                    c2 = c((bb) aaVar);
                } else {
                    c2 = c((af) aaVar);
                    if (c2 == null) {
                    }
                }
                if (aaVar.tH == -100 && (u = this.zQ.u(aaVar.tG)) != null && u.l(aaVar.tN, aaVar.tO)) {
                    Log.d(TAG, "Collision while binding workspace item: " + aaVar + ". Collides with " + u.i(aaVar.tN, aaVar.tO).getTag());
                    jz().n(aaVar);
                } else {
                    workspace.a(c2, aaVar);
                    if (z2) {
                        c2.setAlpha(0.0f);
                        c2.setScaleX(0.0f);
                        c2.setScaleY(0.0f);
                        arrayList.add(b(c2, i));
                        j = aaVar.tG;
                    }
                }
            }
        }
        if (z2 && j > -1) {
            long ax = this.zQ.ax(this.zQ.getNextPage());
            final int v = this.zQ.v(j);
            final Runnable runnable = new Runnable() { // from class: com.android.launcher3.Launcher.20
                @Override // java.lang.Runnable
                public void run() {
                    kt.playTogether(arrayList);
                    kt.start();
                }
            };
            if (j != ax) {
                this.zQ.postDelayed(new Runnable() { // from class: com.android.launcher3.Launcher.21
                    @Override // java.lang.Runnable
                    public void run() {
                        if (Launcher.this.zQ != null) {
                            Launcher.this.zQ.ar(v);
                            Launcher.this.zQ.postDelayed(runnable, 500L);
                        }
                    }
                }, 500L);
            } else {
                this.zQ.postDelayed(runnable, 500L);
            }
        }
        workspace.requestLayout();
    }

    public void b(af afVar) {
        View c2 = c(afVar);
        if (c2 != null) {
            this.zQ.b(c2, afVar);
            this.zQ.requestLayout();
        }
    }

    protected View c(af afVar) {
        LauncherAppWidgetProviderInfo aU;
        AppWidgetHostView pendingAppWidgetHostView;
        if (this.zJ) {
            PendingAppWidgetHostView pendingAppWidgetHostView2 = new PendingAppWidgetHostView(this, afVar, this.pk, true);
            a(pendingAppWidgetHostView2, afVar);
            return pendingAppWidgetHostView2;
        }
        if (afVar.ac(2)) {
            aU = null;
        } else if (afVar.ac(1)) {
            aU = this.zU.c(afVar.Cm, afVar.yl);
        } else {
            aU = this.zU.aU(afVar.Cl);
        }
        if (!afVar.ac(2) && afVar.Cn != 0) {
            if (aU == null) {
                jz().n(afVar);
                return null;
            }
            if (afVar.ac(1)) {
                if (!afVar.ac(16)) {
                    afVar.Cl = this.zV.allocateAppWidgetId();
                    afVar.Cn = 16 | afVar.Cn;
                    com.android.launcher3.widget.b bVar = new com.android.launcher3.widget.b(aU);
                    bVar.spanX = afVar.spanX;
                    bVar.spanY = afVar.spanY;
                    bVar.zf = afVar.zf;
                    bVar.zg = afVar.zg;
                    Bundle a2 = com.android.launcher3.widget.d.a(this, bVar);
                    boolean ac = afVar.ac(32);
                    if (ac && afVar.Cp != null) {
                        Bundle extras = afVar.Cp.getExtras();
                        if (a2 != null) {
                            extras.putAll(a2);
                        }
                        a2 = extras;
                    }
                    boolean a3 = this.zU.a(afVar.Cl, aU, a2);
                    afVar.Cp = null;
                    afVar.Cn &= -33;
                    if (a3) {
                        afVar.Cn = (aU.configure == null || ac) ? 0 : 4;
                    }
                    jz().m(afVar);
                }
            } else if (afVar.ac(4) && aU.configure == null) {
                afVar.Cn = 0;
                jz().m(afVar);
            }
        }
        if (afVar.Cn != 0) {
            pendingAppWidgetHostView = new PendingAppWidgetHostView(this, afVar, this.pk, false);
        } else {
            if (aU == null) {
                hc.e(TAG, "Removing invalid widget: id=" + afVar.Cl);
                a(afVar);
                return null;
            }
            afVar.zf = aU.zf;
            afVar.zg = aU.zg;
            pendingAppWidgetHostView = this.zV.a((Context) this, afVar.Cl, aU);
        }
        a(pendingAppWidgetHostView, afVar);
        return pendingAppWidgetHostView;
    }

    private af r(int i, int i2) {
        LauncherAppWidgetHostView aA = this.zQ.aA(i);
        if (aA == null || !(aA instanceof PendingAppWidgetHostView)) {
            Log.e(TAG, "Widget update called, when the widget no longer exists.");
            return null;
        }
        af afVar = (af) aA.getTag();
        afVar.Cn = i2;
        if (afVar.Cn == 0) {
            afVar.Cq = null;
        }
        this.zQ.mX();
        jz().m(afVar);
        return afVar;
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void aa(int i) {
        this.At.add(Integer.valueOf(i));
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(com.android.launcher3.util.ah ahVar) {
        if (this.Ak != null) {
            this.Ak.th();
        }
        this.Ak = ahVar;
        ahVar.j(this);
    }

    public void b(com.android.launcher3.util.ah ahVar) {
        if (this.Ak == ahVar) {
            this.Ak = null;
        }
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void c(final com.android.launcher3.util.ah ahVar) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.22
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.c(ahVar);
            }
        })) {
            return;
        }
        Runnable runnable = new Runnable() { // from class: com.android.launcher3.Launcher.24
            @Override // java.lang.Runnable
            public void run() {
                if (ahVar != null) {
                    ahVar.tg();
                }
            }
        };
        if (this.pI.getAlpha() < 1.0f) {
            this.pI.animate().alpha(1.0f).withEndAction(runnable).start();
        } else {
            runnable.run();
        }
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void ka() {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.25
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.ka();
            }
        })) {
            return;
        }
        this.zQ.nC();
        aa(false);
        if (this.AC != null) {
            b(this.AC.requestCode, this.AC.resultCode, this.AC.yq);
            this.AC = null;
        }
        InstallShortcutReceiver.a(2, this);
        NotificationListener.a(this.Ar);
        if (this.AI != null) {
            this.AI.aj(false);
        }
        bhr.end("Launcher3#init");
    }

    protected boolean kb() {
        return System.currentTimeMillis() - this.zS.pm() > UserCardPresenter.cxy;
    }

    protected ValueAnimator b(View view, int i) {
        ObjectAnimator a2 = ac.a(view, 1.0f, 1.0f, 1.0f);
        a2.setDuration(450L);
        a2.setStartDelay(i * 85);
        a2.setInterpolator(new OvershootInterpolator(zw));
        return a2;
    }

    public boolean kc() {
        return this.ri.ih();
    }

    public int kd() {
        if (this.AI != null) {
            return this.AI.kd();
        }
        return 0;
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void d(final ArrayList<com.android.launcher3.e> arrayList) {
        com.android.launcher3.util.x xVar = new com.android.launcher3.util.x(1) { // from class: com.android.launcher3.Launcher.26
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.d(arrayList);
            }
        };
        if (f(xVar)) {
            return;
        }
        if (this.Ab != null) {
            Executor ke = ke();
            if (ke != null && this.zH != State.APPS) {
                ke.execute(xVar);
                return;
            }
            this.Ab.setApps(arrayList);
        }
        if (this.AI != null) {
            this.AI.d(arrayList);
        }
    }

    @Nullable
    public Executor ke() {
        if (this.Ak == null || !this.Ak.tf()) {
            return null;
        }
        return this.Ak;
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(com.android.launcher3.util.r<com.android.launcher3.util.b, String> rVar) {
        this.Ar.c(rVar);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void e(final ArrayList<com.android.launcher3.e> arrayList) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.27
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.e(arrayList);
            }
        }) || this.Ab == null) {
            return;
        }
        this.Ab.k(arrayList);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(final az azVar) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.28
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.a(azVar);
            }
        }) || this.Ab == null) {
            return;
        }
        this.Ab.b(azVar);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void f(final ArrayList<af> arrayList) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.29
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.f(arrayList);
            }
        })) {
            return;
        }
        this.zQ.i(arrayList);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(final ArrayList<bb> arrayList, final UserHandle userHandle) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.30
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.a(arrayList, userHandle);
            }
        }) || arrayList.isEmpty()) {
            return;
        }
        this.zQ.h(arrayList);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(HashSet hashSet) {
        a((HashSet<aa>) hashSet);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(final HashSet<aa> hashSet) {
        if (f(new Runnable() { // from class: com.android.launcher3.-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs
            @Override // java.lang.Runnable
            public final void run() {
                Launcher.this.b(hashSet);
            }
        }) || this.zQ == null) {
            return;
        }
        this.zQ.c(hashSet);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(final com.android.launcher3.util.k kVar) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.31
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.a(kVar);
            }
        })) {
            return;
        }
        this.zQ.b(kVar);
        this.zS.c(kVar);
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void g(final ArrayList<com.android.launcher3.e> arrayList) {
        if (f(new Runnable() { // from class: com.android.launcher3.Launcher.32
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.g(arrayList);
            }
        }) || this.Ab == null) {
            return;
        }
        this.Ab.l(arrayList);
        jS();
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void b(final com.android.launcher3.util.r<com.android.launcher3.model.l, com.android.launcher3.model.p> rVar) {
        com.android.launcher3.util.x xVar = new com.android.launcher3.util.x(2) { // from class: com.android.launcher3.Launcher.33
            @Override // java.lang.Runnable
            public void run() {
                Launcher.this.b(rVar);
            }
        };
        if (f(xVar)) {
            return;
        }
        if (this.Ad != null && rVar != null) {
            Executor ke = ke();
            if (ke != null && this.zH != State.WIDGETS) {
                ke.execute(xVar);
                return;
            }
            this.Ad.setWidgets(rVar);
        }
        AbstractFloatingView b2 = AbstractFloatingView.b(this);
        if (b2 != null) {
            b2.gE();
        }
    }

    public List<com.android.launcher3.model.p> a(com.android.launcher3.util.u uVar) {
        return this.Ad.a(uVar);
    }

    @Override // com.android.launcher3.ae.a
    public void kf() {
        if (this.zQ == null || !this.zQ.getState().shouldUpdateWidget) {
            return;
        }
        b((com.android.launcher3.util.u) null);
    }

    public void b(@Nullable com.android.launcher3.util.u uVar) {
        this.Al.c(uVar);
    }

    public void kg() {
        if (this.AG) {
            setRequestedOrientation(14);
        }
    }

    public void ae(boolean z) {
        if (this.AG) {
            if (z) {
                setRequestedOrientation(-1);
            } else {
                this.mHandler.postDelayed(new Runnable() { // from class: com.android.launcher3.Launcher.35
                    @Override // java.lang.Runnable
                    public void run() {
                        Launcher.this.setRequestedOrientation(-1);
                    }
                }, 500L);
            }
        }
    }

    private void kh() {
        if (this.Au.getBoolean(zF, false)) {
            return;
        }
        this.Au.edit().putBoolean(zF, true).apply();
    }

    private boolean ki() {
        return (this.zH != State.WORKSPACE || this.Au.getBoolean(zF, false) || com.android.launcher3.compat.s.ap(this).isDemoUser()) ? false : true;
    }

    protected void kj() {
        this.zQ.az(false);
    }

    @Override // android.app.Activity
    public void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        super.dump(str, fileDescriptor, printWriter, strArr);
        if (strArr.length > 0) {
            if (TextUtils.equals(strArr[0], "--all")) {
                printWriter.println(str + "Workspace Items");
                for (int nj = this.zQ.nj(); nj < this.zQ.getPageCount(); nj++) {
                    printWriter.println(str + "  Homescreen " + nj);
                    ShortcutAndWidgetContainer shortcutsAndWidgets = ((CellLayout) this.zQ.ah(nj)).getShortcutsAndWidgets();
                    for (int i = 0; i < shortcutsAndWidgets.getChildCount(); i++) {
                        Object tag = shortcutsAndWidgets.getChildAt(i).getTag();
                        if (tag != null) {
                            printWriter.println(str + "    " + tag.toString());
                        }
                    }
                }
                printWriter.println(str + "  Hotseat");
                ShortcutAndWidgetContainer shortcutsAndWidgets2 = this.zX.getLayout().getShortcutsAndWidgets();
                for (int i2 = 0; i2 < shortcutsAndWidgets2.getChildCount(); i2++) {
                    Object tag2 = shortcutsAndWidgets2.getChildAt(i2).getTag();
                    if (tag2 != null) {
                        printWriter.println(str + "    " + tag2.toString());
                    }
                }
                try {
                    hc.a(printWriter);
                } catch (Exception unused) {
                }
            }
        }
        printWriter.println(str + "Misc:");
        printWriter.print(str + "\tmWorkspaceLoading=" + this.Ag);
        StringBuilder sb = new StringBuilder();
        sb.append(" mPendingRequestArgs=");
        sb.append(this.AD);
        printWriter.print(sb.toString());
        printWriter.println(" mPendingActivityResult=" + this.AC);
        this.Al.a(str, fileDescriptor, printWriter, strArr);
        if (this.AI != null) {
            this.AI.dump(str, fileDescriptor, printWriter, strArr);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    @TargetApi(24)
    public void onProvideKeyboardShortcuts(List<KeyboardShortcutGroup> list, Menu menu, int i) {
        ArrayList arrayList = new ArrayList();
        if (this.zH == State.WORKSPACE) {
            arrayList.add(new KeyboardShortcutInfo(getString(ba.q.all_apps_button_label), 29, 4096));
        }
        View currentFocus = getCurrentFocus();
        if (new gx(this, currentFocus).qT()) {
            arrayList.add(new KeyboardShortcutInfo(getString(ba.q.custom_actions), 43, 4096));
        }
        if ((currentFocus.getTag() instanceof aa) && com.android.launcher3.shortcuts.a.s((aa) currentFocus.getTag())) {
            arrayList.add(new KeyboardShortcutInfo(getString(ba.q.action_deep_shortcut), 47, 4096));
        }
        if (!arrayList.isEmpty()) {
            list.add(new KeyboardShortcutGroup(getString(ba.q.home_screen), arrayList));
        }
        super.onProvideKeyboardShortcuts(list, menu, i);
    }

    @Override // android.app.Activity
    public boolean onKeyShortcut(int i, KeyEvent keyEvent) {
        boolean onKeyShortcut = super.onKeyShortcut(i, keyEvent);
        if (bf.Jv && keyEvent.hasModifiers(4096)) {
            if (i != 29) {
                if (i != 43) {
                    if (i == 47) {
                        View currentFocus = getCurrentFocus();
                        if ((currentFocus instanceof BubbleTextView) && (currentFocus.getTag() instanceof aa) && this.An.a(currentFocus, (aa) currentFocus.getTag(), LauncherAccessibilityDelegate.Nl)) {
                            PopupContainerWithArrow.h(this).requestFocus();
                            return true;
                        }
                    }
                } else if (new gx(this, getCurrentFocus()).qU()) {
                    return true;
                }
            } else if (this.zH == State.WORKSPACE) {
                f(true, true);
                return true;
            }
        }
        return onKeyShortcut;
    }

    public static i ay(String str) {
        return Az.get(str);
    }

    public static HashMap<String, i> kk() {
        return Az;
    }

    public static Launcher S(Context context) {
        if (context instanceof Launcher) {
            return (Launcher) context;
        }
        return (Launcher) ((ContextWrapper) context).getBaseContext();
    }

    private class e implements SharedPreferences.OnSharedPreferenceChangeListener {
        private e() {
        }

        @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
        public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
            if (bf.JD.equals(str)) {
                Launcher.this.recreate();
            }
        }
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void kl() {
        this.Ax = true;
    }

    @Override // com.android.launcher3.LauncherModel.b
    public void a(bg bgVar) {
        bgl.d(TAG, "notifyWallpaperModeChanged mode = " + bgVar);
        if (bhm.aua()) {
            bhm.h(this, !bgVar.my());
        }
        af(bgVar.mz());
    }

    public void km() {
        if (this.Ax) {
            bgl.d(TAG, "Launcher3 workWallpaperIfNecessary...");
            this.Ax = false;
            if (this.zQ != null) {
                this.zQ.na();
            }
        }
    }
}
