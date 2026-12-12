package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.LayoutTransition;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.app.WallpaperManager;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.IBinder;
import android.os.Parcelable;
import android.os.UserHandle;
import android.support.annotation.NonNull;
import android.support.v4.util.Pair;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Property;
import android.util.SparseArray;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.Toast;
import com.android.launcher3.CellLayout;
import com.android.launcher3.Launcher;
import com.android.launcher3.PagedView;
import com.android.launcher3.UninstallDropTarget;
import com.android.launcher3.Workspace;
import com.android.launcher3.ae;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.dragndrop.DragView;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.graphics.DragPreviewProvider;
import com.android.launcher3.graphics.PreloadIconDrawable;
import com.android.launcher3.m;
import com.android.launcher3.popup.PopupContainerWithArrow;
import com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher;
import com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoCellLayout;
import com.mimikko.servant.utils.ResumeUtils;
import def.azo;
import def.bas;
import def.bgl;
import def.bjm;
import def.gl;
import def.gu;
import def.hl;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* loaded from: classes.dex */
public abstract class Workspace extends PagedView implements View.OnTouchListener, ViewGroup.OnHierarchyChangeListener, UninstallDropTarget.b, b.a, l, m, w {
    private static final Rect KM = new Rect();
    private static final int KU = 2;
    private static final float Kd = 0.25f;
    private static final float Ke = 0.5f;
    protected static final boolean Kf = false;
    protected static final int Kg = 400;
    protected static final int Kh = 150;
    private static final int Ki = 300;
    protected static final boolean Kj = false;
    protected static final boolean Kk = true;
    public static final long Kl = -201;
    public static final long Km = -200;
    public static final long Kn = 0;
    public static final long Ko = -301;
    public static final long Kp = -1;
    private static final long Kq = 200;
    public static final int LA = 4;
    private static final int LB = 0;
    private static final int LC = 1;
    private static final int LD = 2;
    private static final int LE = 3;
    private static final int Li = 0;
    public static final int Lj = 350;
    static final float Lt = 0.5235988f;
    static final float Lu = 1.0471976f;
    static final float Lv = 4.0f;
    public static final int Lw = 0;
    public static final int Lx = 1;
    public static final int Ly = 2;
    public static final int Lz = 3;
    private static final String TAG = "Launcher.Workspace";
    final WallpaperManager Io;
    protected long KA;
    int[] KC;
    private int KD;
    private int KE;
    Launcher.a KF;
    boolean KG;
    private float KH;
    private String KI;
    protected CellLayout KJ;
    private CellLayout KK;
    private CellLayout KL;
    private final int[] KN;
    float[] KO;
    protected final float[] KP;
    private com.android.launcher3.dragndrop.i KQ;
    private final float KR;
    private final int KS;
    private final int KT;
    private final float[] KV;
    private final float[] KW;

    @ViewDebug.ExportedProperty(category = "launcher")
    protected State KX;
    private boolean KY;
    boolean KZ;
    private long Kr;
    private long Ks;
    private LayoutTransition Kt;
    protected ShortcutAndWidgetContainer Ku;
    protected final com.android.launcher3.util.n<CellLayout> Kv;
    protected final ArrayList<Long> Kw;
    public Runnable Kx;
    protected boolean Ky;
    protected CellLayout.a Kz;
    private int LF;
    int LG;
    int LH;
    private SparseArray<Parcelable> LI;
    private final ArrayList<Integer> LJ;
    private float LK;
    private float LL;
    Runnable LM;
    private boolean LN;
    private boolean LO;
    Launcher.b LP;
    boolean LQ;
    boolean LR;
    float LS;
    protected boolean LU;
    private boolean LV;
    protected float LW;
    protected bi LX;
    private View.AccessibilityDelegate LY;
    boolean LZ;
    boolean La;
    protected boolean Lb;
    protected DragPreviewProvider Lc;
    private final boolean Ld;
    protected final com.android.launcher3.util.ai Le;
    private boolean Lf;
    Runnable Lg;
    private Runnable Lh;
    private final com.android.launcher3.a Lk;
    private final com.android.launcher3.a Ll;
    private com.android.launcher3.folder.f Lm;
    private FolderIcon Ln;
    private boolean Lo;
    private boolean Lp;
    private float Lq;
    private float Lr;
    private float Ls;
    boolean Ma;
    protected final Interpolator Mb;
    private final Canvas mCanvas;
    protected final Launcher pD;
    com.android.launcher3.dragndrop.b zS;

    public interface c {
        boolean evaluate(aa aaVar, View view);
    }

    public void B(View view) {
    }

    protected void a(int i, int i2, Runnable runnable, boolean z) {
    }

    public CellLayout f(long j, int i) {
        return null;
    }

    @Override // com.android.launcher3.l
    public float getIntrinsicIconScaleFactor() {
        return 1.0f;
    }

    protected CellLayout getServantPage() {
        return null;
    }

    protected CellLayout getServicePage() {
        return null;
    }

    @Override // com.android.launcher3.m
    public boolean hj() {
        return true;
    }

    @Override // com.android.launcher3.m
    public void hl() {
    }

    @Override // com.android.launcher3.l
    public boolean ip() {
        return true;
    }

    @Override // com.android.launcher3.l
    public boolean iq() {
        return true;
    }

    @Override // com.android.launcher3.PagedView
    public boolean lL() {
        return false;
    }

    public void mN() {
    }

    public void mQ() {
    }

    public enum State {
        NORMAL(false, false, 1),
        NORMAL_HIDDEN(false, false, 4),
        SPRING_LOADED(false, true, 1),
        OVERVIEW(true, true, 6),
        OVERVIEW_HIDDEN(true, false, 5),
        NORMAL_REALLY_HIDDEN(false, false, 3),
        LAUNCHER_MENU_HIDE(false, false, 11);

        public final int containerType;
        public final boolean hasMultipleVisiblePages;
        public final boolean shouldUpdateWidget;

        State(boolean z, boolean z2, int i) {
            this.shouldUpdateWidget = z;
            this.hasMultipleVisiblePages = z2;
            this.containerType = i;
        }
    }

    public enum Direction {
        X(View.TRANSLATION_X),
        Y(View.TRANSLATION_Y);

        private final Property<View, Float> viewProperty;

        Direction(Property property) {
            this.viewProperty = property;
        }
    }

    public Workspace(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public Workspace(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.Kr = -1L;
        this.Ks = -1L;
        this.Kv = new com.android.launcher3.util.n<>();
        this.Kw = new ArrayList<>();
        this.Ky = false;
        this.KC = new int[2];
        this.KD = -1;
        this.KE = -1;
        this.KH = -1.0f;
        this.KI = "";
        this.KJ = null;
        this.KK = null;
        this.KL = null;
        this.KN = new int[2];
        this.KO = new float[2];
        this.KP = new float[2];
        this.KV = new float[]{1.0f, 1.0f};
        this.KW = new float[]{1.0f, 1.0f, 1.0f};
        this.KX = State.NORMAL;
        this.KY = false;
        this.KZ = false;
        this.La = true;
        this.Lb = false;
        this.Lc = null;
        this.Lk = new com.android.launcher3.a();
        this.Ll = new com.android.launcher3.a();
        this.Ln = null;
        this.Lo = false;
        this.Lp = false;
        this.mCanvas = new Canvas();
        this.LF = 0;
        this.LG = -1;
        this.LH = -1;
        this.LJ = new ArrayList<>();
        this.LS = 0.0f;
        this.LU = false;
        this.LV = false;
        this.LZ = false;
        this.Ma = false;
        this.Mb = new DecelerateInterpolator(3.0f);
        this.pD = Launcher.S(context);
        this.LX = new bi(this.pD, this);
        Resources resources = getResources();
        this.Ld = this.pD.gT().ii();
        this.Io = WallpaperManager.getInstance(context);
        this.Le = new com.android.launcher3.util.ai(this);
        this.KR = resources.getInteger(ba.k.config_workspaceOverviewShrinkPercentage) / 100.0f;
        this.KT = resources.getInteger(ba.k.config_workspaceDefaultScreen);
        this.KS = resources.getDimensionPixelOffset(ba.g.workspace_top_menu_size);
        nb();
        setOnHierarchyChangeListener(this);
        setHapticFeedbackEnabled(false);
        mD();
        setMotionEventSplittingEnabled(true);
    }

    @Override // com.android.launcher3.w
    public void setInsets(Rect rect) {
        this.wg.set(rect);
        CellLayout u = u(-301L);
        if (u != null) {
            KeyEvent.Callback childAt = u.getShortcutsAndWidgets().getChildAt(0);
            if (childAt instanceof w) {
                ((w) childAt).setInsets(this.wg);
            }
        }
    }

    public int[] a(aa aaVar, boolean z, boolean z2) {
        float f = this.pD.gT().vs;
        int[] iArr = new int[2];
        if (getChildCount() <= 0) {
            iArr[0] = Integer.MAX_VALUE;
            iArr[1] = Integer.MAX_VALUE;
            return iArr;
        }
        CellLayout cellLayout = (CellLayout) getChildAt(nj());
        boolean z3 = aaVar.ze == 4;
        Rect a2 = a(cellLayout, 0, 0, aaVar.spanX, aaVar.spanY);
        float f2 = 1.0f;
        if (z3) {
            k gT = this.pD.gT();
            f2 = bf.a(a2, gT.we.x, gT.we.y);
        }
        iArr[0] = a2.width();
        iArr[1] = a2.height();
        if (z3 && z2) {
            iArr[0] = (int) (iArr[0] / f2);
            iArr[1] = (int) (iArr[1] / f2);
        }
        if (z) {
            iArr[0] = (int) (iArr[0] * f);
            iArr[1] = (int) (iArr[1] * f);
        }
        if (iArr[0] <= 0) {
            iArr[0] = 5;
        }
        if (iArr[1] <= 0) {
            iArr[1] = 5;
        }
        return iArr;
    }

    public Rect a(CellLayout cellLayout, int i, int i2, int i3, int i4) {
        Rect rect = new Rect();
        cellLayout.b(i, i2, i3, i4, rect);
        return rect;
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void a(m.a aVar, com.android.launcher3.dragndrop.d dVar) {
        if (this.Kz != null && this.Kz.tF != null) {
            ((CellLayout) this.Kz.tF.getParent().getParent()).c(this.Kz.tF);
        }
        if (this.Lc != null) {
            this.Lc.generateDragOutline(this.mCanvas);
        }
        av(false);
        this.pD.jI();
        this.pD.kg();
        this.pD.jK();
        InstallShortcutReceiver.W(4);
        if (!dVar.VL || aVar.wn == this) {
            this.Ky = false;
            mM();
            if (aVar.wl.ze == 4) {
                l lVar = aVar.wn;
            }
        }
        if (AbstractFloatingView.c(this.pD) == null) {
            if (aVar.wn == this && ns()) {
                return;
            }
            this.pD.jP();
        }
    }

    public void mC() {
        this.Ky = true;
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void hk() {
        if (!this.Ky) {
            h(true, this.Ku != null);
        }
        if (this.KA >= 0) {
            y(this.KA);
            this.KA = -1L;
        }
        av(false);
        this.pD.ae(false);
        InstallShortcutReceiver.a(4, getContext());
        this.KL = null;
        this.Lc = null;
        this.Kz = null;
        this.Ku = null;
        this.pD.jJ();
    }

    protected void mD() {
        this.FN = 1;
        k gT = this.pD.gT();
        setWillNotDraw(false);
        setClipChildren(false);
        setClipToPadding(false);
        setMinScale(this.KR);
        mE();
        this.Lq = gT.vy * 0.55f;
        na();
    }

    @Override // com.android.launcher3.PagedView
    public void u(View view) {
        super.u(view);
        if (bf.Jv) {
            this.Gr.setAccessibilityDelegate(new com.android.launcher3.accessibility.e());
        }
    }

    private int getDefaultPage() {
        int v = v(bf.ak(this.pD));
        if (v != 0 || !nF() || getChildCount() <= 0) {
            return v;
        }
        bgl.w(TAG, "getDefaultPage error homeId=" + bf.ak(this.pD) + ", defaultPage=" + v);
        return 1;
    }

    private void mE() {
        this.Kt = new LayoutTransition();
        this.Kt.enableTransitionType(3);
        this.Kt.enableTransitionType(1);
        this.Kt.disableTransitionType(2);
        this.Kt.disableTransitionType(0);
        setLayoutTransition(this.Kt);
    }

    void mF() {
        setLayoutTransition(this.Kt);
    }

    void mG() {
        setLayoutTransition(null);
    }

    @Override // com.android.launcher3.PagedView, android.view.ViewGroup.OnHierarchyChangeListener
    public void onChildViewAdded(View view, View view2) {
        if (!(view2 instanceof CellLayout)) {
            throw new IllegalArgumentException("A Workspace can only have CellLayout children.");
        }
        CellLayout cellLayout = (CellLayout) view2;
        cellLayout.setOnInterceptTouchListener(this);
        cellLayout.setClickable(true);
        cellLayout.setImportantForAccessibility(2);
        super.onChildViewAdded(view, view2);
    }

    public boolean mH() {
        return this.Gj != 0;
    }

    public void mI() {
        mG();
        if (ni()) {
            mL();
        }
        View findViewById = findViewById(ba.j.search_container_workspace);
        if (findViewById != null) {
            ((ViewGroup) findViewById.getParent()).removeView(findViewById);
        }
        removeAllViews();
        this.Kw.clear();
        this.Kv.clear();
        B(findViewById);
        mF();
    }

    public void s(long j) {
        int indexOf = this.Kw.indexOf(-201L);
        if (indexOf < 0) {
            indexOf = this.Kw.size();
        }
        e(j, indexOf);
    }

    public void t(long j) {
        e(j, getChildCount());
    }

    public CellLayout e(long j, int i) {
        if (this.Kv.containsKey(j)) {
            throw new RuntimeException("Screen id " + j + " already exists!");
        }
        CellLayout cellLayout = (CellLayout) LayoutInflater.from(getContext()).inflate(ba.m.workspace_screen, (ViewGroup) this, false);
        cellLayout.setOnLongClickListener(this.mLongClickListener);
        cellLayout.setOnClickListener(this.pD);
        cellLayout.setSoundEffectsEnabled(false);
        if (ns()) {
            cellLayout.setBackgroundAlpha(1.0f);
        }
        int i2 = this.pD.gT().vm;
        cellLayout.setPadding(i2, 0, i2, this.pD.gT().vn);
        this.Kv.put(j, cellLayout);
        this.Kw.add(i, Long.valueOf(j));
        addView(cellLayout, i);
        return cellLayout;
    }

    public boolean mJ() {
        return this.Kv.get(1000L) != null;
    }

    public void mK() {
        CellLayout cellLayout = (CellLayout) LayoutInflater.from(getContext()).inflate(ba.m.workspace_screen, (ViewGroup) this, false);
        cellLayout.hp();
        cellLayout.hs();
        cellLayout.ht();
        this.Kv.put(-301L, cellLayout);
        this.Kw.add(0, -301L);
        cellLayout.setPadding(0, 0, 0, 0);
        v(cellLayout);
        setCurrentPage(getCurrentPage() + 1);
    }

    public void mL() {
        CellLayout u = u(-301L);
        if (u == null) {
            throw new RuntimeException("Expected custom content screen to exist");
        }
        this.Kv.remove(-301L);
        this.Kw.remove((Object) (-301L));
        removeView(u);
        if (this.KF != null) {
            this.KF.p(0.0f);
            this.KF.onHide();
        }
        this.KF = null;
        setCurrentPage(getCurrentPage() - 1);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void a(View view, Launcher.a aVar, String str) {
        if (v(-301L) < 0) {
            throw new RuntimeException("Expected custom content screen to exist");
        }
        CellLayout u = u(-301L);
        CellLayout.LayoutParams layoutParams = new CellLayout.LayoutParams(0, 0, u.getCountX(), u.getCountY());
        layoutParams.tW = false;
        layoutParams.tV = true;
        if (view instanceof w) {
            ((w) view).setInsets(this.wg);
        }
        if (view.getParent() instanceof ViewGroup) {
            ((ViewGroup) view.getParent()).removeView(view);
        }
        u.removeAllViews();
        view.setFocusable(true);
        view.setOnKeyListener(new r());
        view.setOnFocusChangeListener(this.pD.AF.qZ());
        u.a(view, 0, 0, layoutParams, true);
        this.KI = str;
        this.KF = aVar;
    }

    public void mM() {
        boolean z;
        this.Kx = null;
        boolean z2 = false;
        if (this.Ku != null) {
            z = this.Ku.getChildCount() == 1;
            if (indexOfChild((CellLayout) this.Ku.getParent()) == getChildCount() - 1) {
                z2 = true;
            }
        } else {
            z = false;
        }
        if ((z && z2) || this.Kv.containsKey(-201L)) {
            return;
        }
        t(-201L);
    }

    public boolean mO() {
        if (this.Kv.containsKey(-201L)) {
            return false;
        }
        t(-201L);
        return true;
    }

    protected void mP() {
        if (this.pD.jG() || mR() || this.Kw.size() == 0) {
            return;
        }
        long longValue = this.Kw.get(this.Kw.size() - 1).longValue();
        if (longValue == -301) {
            return;
        }
        CellLayout cellLayout = this.Kv.get(longValue);
        if (cellLayout.getShortcutsAndWidgets().getChildCount() != 0 || cellLayout.ho() || cellLayout.hw()) {
            return;
        }
        this.Kv.remove(longValue);
        this.Kw.remove(Long.valueOf(longValue));
        this.Kv.put(-201L, cellLayout);
        this.Kw.add(-201L);
        LauncherModel.a(this.pD, this.Kw);
    }

    public void h(boolean z, boolean z2) {
        a(z, (Runnable) null, 0, z2);
    }

    public void a(final boolean z, final Runnable runnable, int i, final boolean z2) {
        if (this.pD.jG()) {
            return;
        }
        if (i > 0) {
            postDelayed(new Runnable() { // from class: com.android.launcher3.Workspace.19
                @Override // java.lang.Runnable
                public void run() {
                    Workspace.this.a(z, runnable, 0, z2);
                }
            }, i);
            return;
        }
        if (!mR()) {
            if (runnable != null) {
                runnable.run();
                return;
            }
            return;
        }
        if (getNextPage() == this.Kw.indexOf(-201L)) {
            u(getNextPage() - 1, 400);
            b(400, 150, runnable, z2);
        } else {
            u(getNextPage(), 0);
            b(0, 150, runnable, z2);
        }
    }

    protected void b(int i, int i2, final Runnable runnable, final boolean z) {
        PropertyValuesHolder ofFloat = PropertyValuesHolder.ofFloat("alpha", 0.0f);
        PropertyValuesHolder ofFloat2 = PropertyValuesHolder.ofFloat("backgroundAlpha", 0.0f);
        final CellLayout cellLayout = this.Kv.get(-201L);
        this.Kx = new Runnable() { // from class: com.android.launcher3.Workspace.20
            @Override // java.lang.Runnable
            public void run() {
                if (Workspace.this.mR()) {
                    Workspace.this.Kv.remove(-201L);
                    Workspace.this.Kw.remove((Object) (-201L));
                    Workspace.this.removeView(cellLayout);
                    boolean z2 = z;
                    Workspace.this.mZ();
                }
            }
        };
        ObjectAnimator ofPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(cellLayout, ofFloat, ofFloat2);
        ofPropertyValuesHolder.setDuration(i2);
        ofPropertyValuesHolder.setStartDelay(i);
        ofPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.Workspace.21
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (Workspace.this.Kx != null) {
                    Workspace.this.Kx.run();
                }
                if (runnable != null) {
                    runnable.run();
                }
            }
        });
        ofPropertyValuesHolder.start();
    }

    public boolean mR() {
        return this.Kv.containsKey(-201L) && getChildCount() - nj() > 1;
    }

    public long mS() {
        if (this.pD.jG()) {
            return -1L;
        }
        CellLayout cellLayout = this.Kv.get(-201L);
        this.Kv.remove(-201L);
        this.Kw.remove((Object) (-201L));
        long j = al.e.a(getContext().getContentResolver(), al.e.ES).getLong("value");
        this.Kv.put(j, cellLayout);
        this.Kw.add(Long.valueOf(j));
        LauncherModel.a(this.pD, this.Kw);
        return j;
    }

    public long mT() {
        return this.pD.jG() ? -1L : -1L;
    }

    public CellLayout u(long j) {
        return this.Kv.get(j);
    }

    public long c(CellLayout cellLayout) {
        int indexOfValue = this.Kv.indexOfValue(cellLayout);
        if (indexOfValue != -1) {
            return this.Kv.keyAt(indexOfValue);
        }
        return -1L;
    }

    public int v(long j) {
        return indexOfChild(this.Kv.get(j));
    }

    public long ax(int i) {
        if (i < 0 || i >= this.Kw.size()) {
            return -1L;
        }
        return this.Kw.get(i).longValue();
    }

    public ArrayList<Long> getScreenOrder() {
        return this.Kw;
    }

    public void mU() {
        if (this.pD.jG()) {
            return;
        }
        if (lB()) {
            this.Lb = true;
            return;
        }
        int nextPage = getNextPage();
        ArrayList arrayList = new ArrayList();
        int size = this.Kv.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            long keyAt = this.Kv.keyAt(i2);
            CellLayout valueAt = this.Kv.valueAt(i2);
            if (keyAt >= 0 && valueAt.getShortcutsAndWidgets().getChildCount() == 0 && keyAt != bf.ak(getContext()) && !valueAt.hw()) {
                arrayList.add(Long.valueOf(keyAt));
            }
        }
        int nj = nj() + 1;
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            Long l = (Long) it.next();
            CellLayout cellLayout = this.Kv.get(l.longValue());
            this.Kv.remove(l.longValue());
            this.Kw.remove(l);
            if (getChildCount() > nj) {
                if (indexOfChild(cellLayout) < nextPage) {
                    i++;
                }
                removeView(cellLayout);
            } else {
                this.Kx = null;
                this.Kv.put(-201L, cellLayout);
                this.Kw.add(-201L);
            }
        }
        if (!arrayList.isEmpty()) {
            LauncherModel.a(this.pD, this.Kw);
        }
        if (i >= 0) {
            setCurrentPage(nextPage - i);
        }
    }

    public void a(View view, aa aaVar) {
        int i;
        int i2;
        int i3 = aaVar.tN;
        int i4 = aaVar.tO;
        if (aaVar.tH == -101) {
            int i5 = (int) aaVar.tG;
            int U = this.pD.ju().U(i5);
            i2 = this.pD.ju().V(i5);
            i = U;
        } else {
            i = i3;
            i2 = i4;
        }
        a(view, aaVar.tH, aaVar.tG, i, i2, aaVar.spanX, aaVar.spanY);
    }

    public void b(View view, aa aaVar) {
        a(view, aaVar.tH, aaVar.tG, aaVar.tN, aaVar.tO, aaVar.spanX, aaVar.spanY);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void a(View view, long j, long j2, int i, int i2, int i3, int i4) {
        CellLayout u;
        CellLayout.LayoutParams layoutParams;
        if (j == -100 && u(j2) == null) {
            Log.e(TAG, "Skipping child, screenId " + j2 + " not found");
            new Throwable().printStackTrace();
            return;
        }
        if (j2 == -201) {
            throw new RuntimeException("Screen id should not be EXTRA_EMPTY_SCREEN_ID");
        }
        if (j == -101) {
            u = this.pD.ju().getLayout();
            view.setOnKeyListener(new s());
            if (view instanceof FolderIcon) {
                ((FolderIcon) view).setTextVisible(false);
            }
        } else {
            if (view instanceof FolderIcon) {
                ((FolderIcon) view).setTextVisible(true);
            }
            u = u(j2);
            view.setOnKeyListener(new u());
        }
        CellLayout cellLayout = u;
        ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
        if (layoutParams2 == null || !(layoutParams2 instanceof CellLayout.LayoutParams)) {
            layoutParams = new CellLayout.LayoutParams(i, i2, i3, i4);
        } else {
            layoutParams = (CellLayout.LayoutParams) layoutParams2;
            layoutParams.tN = i;
            layoutParams.tO = i2;
            layoutParams.tS = i3;
            layoutParams.tT = i4;
        }
        if (i3 < 0 && i4 < 0) {
            layoutParams.tU = false;
        }
        int d2 = this.pD.d((aa) view.getTag());
        boolean z = view instanceof Folder;
        boolean z2 = !z;
        if (cellLayout == null || !cellLayout.a(view, -1, d2, layoutParams, z2)) {
            Log.e(TAG, "Failed to add to item at (" + layoutParams.tN + "," + layoutParams.tO + ") to CellLayout");
        }
        if (!z) {
            view.setHapticFeedbackEnabled(false);
            view.setOnLongClickListener(this.mLongClickListener);
        }
        if (view instanceof m) {
            this.zS.b((m) view);
        }
    }

    @Override // android.view.View.OnTouchListener
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouch(View view, MotionEvent motionEvent) {
        return C(view);
    }

    private boolean C(View view) {
        return (nn() && (nm() || indexOfChild(view) == this.FN)) ? false : true;
    }

    public boolean mV() {
        return this.KY;
    }

    public boolean mW() {
        return !this.KY || this.LL > 0.5f;
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        this.pD.onWindowVisibilityChanged(i);
    }

    @Override // com.android.launcher3.PagedView, android.view.ViewGroup, android.view.View
    public boolean dispatchUnhandledMove(View view, int i) {
        if (nm() || !mW()) {
            return false;
        }
        return super.dispatchUnhandledMove(view, i);
    }

    @Override // com.android.launcher3.PagedView, android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction() & 255;
        if (action != 6) {
            switch (action) {
                case 0:
                    this.Lr = motionEvent.getX();
                    this.Ls = motionEvent.getY();
                    this.Kr = System.currentTimeMillis();
                    break;
            }
            return super.onInterceptTouchEvent(motionEvent);
        }
        if (this.Gj == 0 && ((CellLayout) getChildAt(this.FN)) != null) {
            n(motionEvent);
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // com.android.launcher3.PagedView, android.view.View
    public boolean onGenericMotionEvent(MotionEvent motionEvent) {
        if (ax(getCurrentPage()) != -301 || this.KF == null || this.KF.kp()) {
            return super.onGenericMotionEvent(motionEvent);
        }
        return false;
    }

    protected void mX() {
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            ShortcutAndWidgetContainer shortcutsAndWidgets = ((CellLayout) getChildAt(i)).getShortcutsAndWidgets();
            int childCount2 = shortcutsAndWidgets.getChildCount();
            for (int i2 = 0; i2 < childCount2; i2++) {
                View childAt = shortcutsAndWidgets.getChildAt(i2);
                if ((childAt instanceof LauncherAppWidgetHostView) && (childAt.getTag() instanceof af)) {
                    af afVar = (af) childAt.getTag();
                    LauncherAppWidgetHostView launcherAppWidgetHostView = (LauncherAppWidgetHostView) childAt;
                    if (launcherAppWidgetHostView.ab(this.pD.getOrientation())) {
                        this.pD.a((View) launcherAppWidgetHostView, (aa) afVar, false);
                        this.pD.b(afVar);
                    }
                }
            }
        }
    }

    @Override // com.android.launcher3.PagedView
    protected void g(MotionEvent motionEvent) {
        if (mW()) {
            float x = motionEvent.getX() - this.Lr;
            float abs = Math.abs(x);
            float abs2 = Math.abs(motionEvent.getY() - this.Ls);
            if (Float.compare(abs, 0.0f) == 0) {
                return;
            }
            float atan = (float) Math.atan(abs2 / abs);
            if (abs > this.mTouchSlop || abs2 > this.mTouchSlop) {
                lK();
            }
            boolean z = this.Kr - this.Ks > Kq;
            boolean z2 = !this.mIsRtl ? x <= 0.0f : x >= 0.0f;
            boolean z3 = ax(getCurrentPage()) == -301;
            if (z2 && z3 && z) {
                return;
            }
            if ((!z3 || this.KF == null || this.KF.kp()) && atan <= Lu) {
                if (atan > Lt) {
                    super.a(motionEvent, (((float) Math.sqrt((atan - Lt) / Lt)) * Lv) + 1.0f);
                } else {
                    super.g(motionEvent);
                }
            }
        }
    }

    @Override // com.android.launcher3.PagedView
    protected void lC() {
        super.lC();
        av(false);
    }

    @Override // com.android.launcher3.PagedView
    protected void lD() {
        super.lD();
        av(false);
        if (this.zS.isDragging() && nm()) {
            this.zS.ps();
        }
        if (this.Lg != null && !this.KY) {
            this.Lg.run();
            this.Lg = null;
        }
        if (this.Lh != null) {
            this.Lh.run();
            this.Lh = null;
        }
        if (this.Lb) {
            this.Lb = false;
        }
    }

    @Override // com.android.launcher3.PagedView
    protected void kq() {
        super.kq();
        this.LQ = true;
    }

    @Override // com.android.launcher3.PagedView
    protected void kr() {
        super.kr();
        this.LQ = false;
        if (this.LR) {
            this.LR = false;
            this.LP.kr();
        }
    }

    @Override // com.android.launcher3.PagedView
    protected void B(float f) {
        super.B(f);
    }

    public void setLauncherOverlay(Launcher.b bVar) {
        this.LP = bVar;
        this.LR = false;
        E(0.0f);
    }

    private boolean mY() {
        return this.LP != null && ((this.mIsRtl && getUnboundedScrollX() > this.FQ) || (!this.mIsRtl && getUnboundedScrollX() < 0));
    }

    @Override // com.android.launcher3.PagedView
    protected void lP() {
        if (mY()) {
            this.Gn = false;
            as(0);
        } else {
            super.lP();
        }
    }

    @Override // android.view.View
    protected void onScrollChanged(int i, int i2, int i3, int i4) {
        super.onScrollChanged(i, i2, i3, i4);
        if (!(this.KY || (getLayoutTransition() != null && getLayoutTransition().isRunning()))) {
            mZ();
        }
        nh();
        nl();
        no();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mZ() {
        if (this.Gr != null) {
            if (!this.Ma) {
                this.Gr.setAnimateEnable(false);
            }
            this.Gr.setScroll(getScrollX(), lI());
            if (this.Ma) {
                return;
            }
            this.Ma = true;
            this.Gr.setAnimateEnable(true);
        }
    }

    @Override // com.android.launcher3.PagedView
    protected void A(float f) {
        boolean z = false;
        boolean z2 = (f <= 0.0f && (!ni() || this.mIsRtl)) || (f >= 0.0f && !(ni() && this.mIsRtl));
        boolean z3 = this.LP != null && ((f <= 0.0f && !this.mIsRtl) || (f >= 0.0f && this.mIsRtl));
        if (this.LP != null && this.LS != 0.0f && ((f >= 0.0f && !this.mIsRtl) || (f <= 0.0f && this.mIsRtl))) {
            z = true;
        }
        if (z3) {
            if (!this.LR && this.LQ) {
                this.LR = true;
                this.LP.kq();
            }
            this.LS = Math.abs(f / getViewportWidth());
            this.LP.a(this.LS, this.mIsRtl);
        } else if (z2) {
            w(f);
        }
        if (z) {
            this.LP.a(0.0f, this.mIsRtl);
        }
    }

    @Override // com.android.launcher3.PagedView
    protected boolean ap(int i) {
        return Float.compare(Math.abs(this.LW), 0.0f) == 0 && super.ap(i);
    }

    public void E(float f) {
        if (Float.compare(f, 1.0f) == 0) {
            if (!this.LU) {
                this.pD.gV().c(3, 3, 1, 0);
            }
            this.LU = true;
        } else if (Float.compare(f, 0.0f) == 0) {
            if (this.LU) {
                this.pD.gV().c(3, 4, 1, -1);
            }
            this.LU = false;
        }
        float min = Math.min(1.0f, Math.max(f - 0.0f, 0.0f) / 1.0f);
        float interpolation = 1.0f - this.Mb.getInterpolation(min);
        float measuredWidth = this.pD.jq().getMeasuredWidth() * min * 1.0f;
        if (this.mIsRtl) {
            measuredWidth = -measuredWidth;
        }
        this.LW = measuredWidth;
        a(Direction.X, measuredWidth, interpolation);
        setHotseatTranslationAndAlpha(Direction.X, measuredWidth, interpolation);
    }

    public void setWorkspaceYTranslationAndAlpha(float f, float f2) {
        a(Direction.Y, f, f2);
    }

    protected void a(Direction direction, float f, float f2) {
        Property property = direction.viewProperty;
        this.KV[direction.ordinal()] = f2;
        float f3 = this.KV[0] * this.KV[1];
        View childAt = getChildAt(getCurrentPage());
        if (childAt != null) {
            property.set(childAt, Float.valueOf(f));
            childAt.setAlpha(f3);
        }
        if (Float.compare(f, 0.0f) == 0) {
            for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
                View childAt2 = getChildAt(childCount);
                property.set(childAt2, Float.valueOf(f));
                childAt2.setAlpha(f3);
            }
        }
    }

    public void setHotseatTranslationAndAlpha(Direction direction, float f, float f2) {
        Property property = direction.viewProperty;
        if (direction != Direction.Y || !this.pD.gT().ih()) {
            property.set(this.Gr, Float.valueOf(f));
        }
        property.set(this.pD.ju(), Float.valueOf(f));
        f(f2, direction.ordinal());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f(float f, int i) {
        this.KW[i] = f;
        float f2 = this.KW[0] * this.KW[1] * this.KW[2];
        float f3 = this.KW[0] * this.KW[2];
        this.pD.ju().setAlpha(f2);
        this.Gr.setAlpha(f3);
    }

    public ValueAnimator F(float f) {
        if (Float.compare(f, this.KW[2]) == 0) {
            return ValueAnimator.ofFloat(0.0f, 0.0f);
        }
        ValueAnimator ofFloat = ValueAnimator.ofFloat(this.KW[2], f);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.Workspace.22
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                Workspace.this.f(((Float) valueAnimator.getAnimatedValue()).floatValue(), 2);
            }
        });
        boolean isEnabled = ((AccessibilityManager) this.pD.getSystemService("accessibility")).isEnabled();
        ofFloat.addUpdateListener(new com.android.launcher3.c(this.pD.ju(), isEnabled));
        ofFloat.addUpdateListener(new com.android.launcher3.c(this.Gr, isEnabled));
        return ofFloat;
    }

    @Override // com.android.launcher3.PagedView
    protected void ak(int i) {
        super.ak(i);
        if (i != this.FN) {
            this.pD.gV().c(3, i < this.FN ? 4 : 3, 1, i);
        }
        if (ni() && getNextPage() == 0 && !this.KG) {
            this.KG = true;
            if (this.KF != null) {
                this.KF.ag(false);
                this.Ks = System.currentTimeMillis();
                return;
            }
            return;
        }
        if (ni() && getNextPage() != 0 && this.KG) {
            this.KG = false;
            if (this.KF != null) {
                this.KF.onHide();
            }
        }
    }

    protected Launcher.a getCustomContentCallbacks() {
        return this.KF;
    }

    protected void na() {
        final Context applicationContext = getContext().getApplicationContext();
        bf.THREAD_POOL_EXECUTOR.execute(new Runnable() { // from class: com.android.launcher3.-$$Lambda$Workspace$pQBbMTHYTW4bAPR6tFReE07TYVg
            @Override // java.lang.Runnable
            public final void run() {
                Workspace.this.al(applicationContext);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void al(Context context) {
        boolean z = this.LZ;
        y U = ad.U(context);
        if (!z) {
            Point point = U.yY;
            this.Io.suggestDesiredDimensions(point.x, point.y);
            return;
        }
        Point point2 = U.yX;
        if (point2.x <= 0 || point2.y <= 0) {
            return;
        }
        this.Io.suggestDesiredDimensions(point2.x, point2.y);
        post(new Runnable() { // from class: com.android.launcher3.-$$Lambda$Workspace$vIVtJaO5Hyt8sEE_AEmsin-Jlko
            @Override // java.lang.Runnable
            public final void run() {
                Workspace.this.nI();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void nI() {
        this.Le.tm();
    }

    private void nb() {
        this.LZ = com.mimikko.common.utils.h.a(getContext(), com.mimikko.common.settings.b.bKR, false);
    }

    public void nc() {
        nb();
        na();
    }

    public void nd() {
        this.Le.aR(true);
    }

    public void ne() {
        if (this.Le.ti()) {
            this.Lf = true;
            requestLayout();
        }
    }

    protected void a(int i, Runnable runnable) {
        a(i, 950, runnable);
    }

    protected void a(int i, int i2, Runnable runnable) {
        if (this.Lh != null) {
            this.Lh.run();
        }
        this.Lh = runnable;
        u(i, i2);
    }

    public void w(long j) {
        a(j, (Runnable) null);
    }

    protected void a(long j, Runnable runnable) {
        a(v(j), runnable);
    }

    @Override // com.android.launcher3.PagedView, android.view.View
    public void computeScroll() {
        super.computeScroll();
        if (this.LZ) {
            this.Le.tm();
        }
    }

    public void nf() {
        ap(false);
    }

    @Override // com.android.launcher3.PagedView
    protected void a(MotionEvent motionEvent, float f) {
        if (mV()) {
            return;
        }
        super.a(motionEvent, f);
    }

    @Override // android.view.View
    public void announceForAccessibility(CharSequence charSequence) {
        if (this.pD.jM()) {
            return;
        }
        super.announceForAccessibility(charSequence);
    }

    public void ng() {
        if (this.Gm || mH()) {
            return;
        }
        ar(this.FN);
    }

    private void nh() {
        if (nm() || this.KY) {
            return;
        }
        int scrollX = getScrollX() + (getViewportWidth() / 2);
        for (int nj = nj(); nj < getChildCount(); nj++) {
            CellLayout cellLayout = (CellLayout) getChildAt(nj);
            if (cellLayout != null) {
                float abs = 1.0f - Math.abs(a(scrollX, cellLayout, nj));
                if (this.Ld) {
                    cellLayout.getShortcutsAndWidgets().setAlpha(abs);
                } else {
                    cellLayout.getShortcutsAndWidgets().setImportantForAccessibility(abs > 0.0f ? 0 : 4);
                }
            }
        }
    }

    public boolean ni() {
        return this.Kw.size() > 0 && this.Kw.get(0).longValue() == -301;
    }

    public int nj() {
        return ni() ? 1 : 0;
    }

    public boolean nk() {
        return ni() && getNextPage() == 0;
    }

    private void nl() {
        float f;
        float f2;
        if (ni()) {
            int indexOf = this.Kw.indexOf(-301L);
            int scrollX = (getScrollX() - am(indexOf)) - an(indexOf);
            float am = am(indexOf + 1) - am(indexOf);
            float f3 = am - scrollX;
            float f4 = f3 / am;
            if (this.mIsRtl) {
                f2 = Math.min(0.0f, f3);
            } else {
                f2 = Math.max(0.0f, f3);
            }
            f = Math.max(0.0f, f4);
        } else {
            f = 0.0f;
            f2 = 0.0f;
        }
        if (Float.compare(f, this.KH) == 0) {
            return;
        }
        CellLayout cellLayout = this.Kv.get(-301L);
        if (f > 0.0f && cellLayout.getVisibility() != 0 && !nm()) {
            cellLayout.setVisibility(0);
        }
        this.KH = f;
        if (this.KX == State.NORMAL) {
            this.pD.jq().setBackgroundAlpha(f != 1.0f ? f * 0.8f : 0.0f);
        }
        if (this.pD.ju() != null) {
            this.pD.ju().setTranslationX(f2);
        }
        if (this.Gr != null) {
            this.Gr.setTranslationX(f2);
        }
        if (this.KF != null) {
            this.KF.p(f);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        IBinder windowToken = getWindowToken();
        this.Le.a(windowToken);
        computeScroll();
        this.zS.a(windowToken);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.Le.a(null);
    }

    protected void onResume() {
        this.Le.onResume();
    }

    @Override // com.android.launcher3.PagedView, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        if (this.Lf) {
            this.Le.aR(false);
            this.Lf = false;
        }
        if (this.mFirstLayout && this.FN >= 0 && this.FN < getChildCount() && this.LZ) {
            this.Le.tm();
            this.Le.tt();
        }
        super.onLayout(z, i, i2, i3, i4);
        nh();
    }

    @Override // android.view.ViewGroup
    public int getDescendantFocusability() {
        if (nm()) {
            return 393216;
        }
        return super.getDescendantFocusability();
    }

    public boolean nm() {
        return this.KX != State.NORMAL;
    }

    public boolean nn() {
        return this.KX == State.NORMAL || this.KX == State.SPRING_LOADED;
    }

    protected void av(boolean z) {
        boolean z2 = true;
        boolean z3 = this.KX == State.OVERVIEW || this.KY;
        if (!z && !z3 && !this.KZ && !lB()) {
            z2 = false;
        }
        if (z2 != this.La) {
            this.La = z2;
            if (this.La) {
                no();
                return;
            }
            for (int i = 0; i < getPageCount(); i++) {
                ((CellLayout) getChildAt(i)).U(false);
            }
        }
    }

    private void no() {
        if (this.La) {
            int childCount = getChildCount();
            float viewportOffsetX = getViewportOffsetX();
            float viewportWidth = getViewportWidth() + viewportOffsetX;
            float scaleX = getScaleX();
            if (scaleX < 1.0f && scaleX > 0.0f) {
                float measuredWidth = getMeasuredWidth() / 2;
                viewportOffsetX = measuredWidth - ((measuredWidth - viewportOffsetX) / scaleX);
                viewportWidth = ((viewportWidth - measuredWidth) / scaleX) + measuredWidth;
            }
            int i = -1;
            int i2 = -1;
            for (int nj = nj(); nj < childCount; nj++) {
                float left = (r7.getLeft() + ah(nj).getTranslationX()) - getScrollX();
                if (left <= viewportWidth && left + r7.getMeasuredWidth() >= viewportOffsetX) {
                    if (i2 == -1) {
                        i2 = nj;
                    }
                    i = nj;
                }
            }
            if (this.LV) {
                i2 = bf.c(getCurrentPage() - 1, nj(), i);
                i = bf.c(getCurrentPage() + 1, i2, getPageCount() - 1);
            }
            if (i2 == i) {
                if (i < childCount - 1) {
                    i++;
                } else if (i2 > 0) {
                    i2--;
                }
            }
            int nj2 = nj();
            while (nj2 < childCount) {
                ((CellLayout) ah(nj2)).U(i2 <= nj2 && nj2 <= i);
                nj2++;
            }
        }
    }

    public void np() {
        av(true);
        if (getWindowToken() != null) {
            int childCount = getChildCount();
            for (int i = 0; i < childCount; i++) {
                ((CellLayout) getChildAt(i)).hn();
            }
        }
        av(false);
    }

    protected void n(MotionEvent motionEvent) {
        int[] iArr = this.KN;
        getLocationOnScreen(iArr);
        int actionIndex = motionEvent.getActionIndex();
        iArr[0] = iArr[0] + ((int) motionEvent.getX(actionIndex));
        iArr[1] = iArr[1] + ((int) motionEvent.getY(actionIndex));
        this.Io.sendWallpaperCommand(getWindowToken(), motionEvent.getAction() == 1 ? "android.wallpaper.tap" : "android.wallpaper.secondaryTap", iArr[0], iArr[1], 0, null);
    }

    public void a(DragPreviewProvider dragPreviewProvider) {
        this.Lc = dragPreviewProvider;
    }

    public void nq() {
        this.pD.jq().pu();
    }

    @Override // com.android.launcher3.PagedView
    protected void a(int[] iArr) {
        b(iArr);
    }

    private void b(int[] iArr) {
        int nj = nj();
        int childCount = getChildCount() - 1;
        iArr[0] = Math.max(0, Math.min(nj + (nF() ? 1 : 0), getChildCount() - 1));
        iArr[1] = Math.max(0, childCount);
    }

    @Override // com.android.launcher3.PagedView
    public void lU() {
        super.lU();
        mG();
    }

    @Override // com.android.launcher3.PagedView
    public void lW() {
        if (this.pD.jG()) {
            super.lW();
            return;
        }
        ArrayList arrayList = (ArrayList) this.Kw.clone();
        ArrayList arrayList2 = new ArrayList(arrayList);
        this.Kw.clear();
        int childCount = getChildCount();
        int i = 0;
        for (int i2 = 0; i2 < childCount; i2++) {
            long c2 = c((CellLayout) getChildAt(i2));
            this.Kw.add(Long.valueOf(c2));
            arrayList2.remove(Long.valueOf(c2));
        }
        if (!arrayList2.isEmpty()) {
            bjm.d(TAG, "removed screen is=" + arrayList2);
            Iterator it = arrayList2.iterator();
            while (it.hasNext()) {
                this.Kv.remove(((Long) it.next()).longValue());
            }
        }
        while (true) {
            if (i >= arrayList.size()) {
                break;
            }
            if (!this.Kw.get(i).equals(arrayList.get(i))) {
                nr();
                this.pD.gV().rf();
                break;
            }
            i++;
        }
        LauncherModel.a(this.pD, this.Kw);
        mF();
        super.lW();
    }

    protected void nr() {
        if (this.pD instanceof MimikkoLauncher) {
            azo.a((Activity) this.pD, ((MimikkoLauncher) this.pD).aiB().getDeleteImage());
        }
    }

    public boolean ns() {
        return this.KX == State.OVERVIEW;
    }

    public void ay(int i) {
        this.LX.ay(i);
    }

    public int getOverviewModeTranslationY() {
        k gT = this.pD.gT();
        int ig = gT.ig();
        int normalChildHeight = (int) (this.KR * getNormalChildHeight());
        Rect e2 = gT.e(KM);
        int i = this.wg.top + e2.top;
        int viewportHeight = (getViewportHeight() - this.wg.bottom) - e2.bottom;
        int i2 = this.wg.top + this.KS;
        return (-(i + (((viewportHeight - i) - normalChildHeight) / 2))) + i2 + (((((getViewportHeight() - this.wg.bottom) - ig) - i2) - normalChildHeight) / 5);
    }

    public float getSpringLoadedTranslationY() {
        k gT = this.pD.gT();
        if (gT.ih() || getChildCount() == 0) {
            return 0.0f;
        }
        float normalChildHeight = gT.vs * getNormalChildHeight();
        float f = this.wg.top + gT.wf;
        float viewportHeight = f + ((((((getViewportHeight() - this.wg.bottom) - gT.e(KM).bottom) - gT.vt) - f) - normalChildHeight) / 2.0f);
        float height = getHeight() / 2;
        return (viewportHeight - ((getTop() + height) - ((height - getNormalChildTop()) * gT.vs))) / gT.vs;
    }

    private int getNormalChildTop() {
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = getChildAt(i);
            if (childAt instanceof CellLayout) {
                CellLayout cellLayout = (CellLayout) childAt;
                if (!((PagedView.LayoutParams) cellLayout.getLayoutParams()).GV) {
                    return childAt.getTop();
                }
                if (cellLayout.getFixedPaddingTop() > 0) {
                    return childAt.getTop() + cellLayout.getFixedPaddingTop();
                }
            }
        }
        return 0;
    }

    float getOverviewModeShrinkFactor() {
        return this.KR;
    }

    public Animator b(State state, boolean z, gl glVar) {
        State state2 = this.KX;
        this.KX = state;
        AnimatorSet a2 = this.LX.a(state2, state, z, glVar);
        boolean z2 = !state2.shouldUpdateWidget && state.shouldUpdateWidget;
        nt();
        if (z2) {
            this.pD.kf();
        }
        aw(this.KX.hasMultipleVisiblePages);
        e eVar = new e();
        if (z) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            ofFloat.addUpdateListener(eVar);
            a2.play(ofFloat);
            a2.addListener(eVar);
        } else {
            eVar.onAnimationStart(null);
            eVar.onAnimationEnd(null);
        }
        return a2;
    }

    public State getState() {
        return this.KX;
    }

    public void nt() {
        if (!bf.Jv || this.pD.gU() == null || this.pD.gU().nK()) {
            return;
        }
        int pageCount = getPageCount();
        for (int nj = nj(); nj < pageCount; nj++) {
            a((CellLayout) ah(nj), nj);
        }
        setImportantForAccessibility((this.KX == State.NORMAL || this.KX == State.OVERVIEW) ? 0 : 4);
    }

    private void a(CellLayout cellLayout, int i) {
        if (this.KX == State.OVERVIEW) {
            cellLayout.setImportantForAccessibility(1);
            cellLayout.getShortcutsAndWidgets().setImportantForAccessibility(4);
            cellLayout.setContentDescription(aB(i));
            if (bf.Jv) {
                if (this.LY == null) {
                    this.LY = new com.android.launcher3.accessibility.f(this);
                }
                cellLayout.setAccessibilityDelegate(this.LY);
                return;
            }
            return;
        }
        int i2 = this.KX == State.NORMAL ? 0 : 4;
        cellLayout.setImportantForAccessibility(2);
        cellLayout.getShortcutsAndWidgets().setImportantForAccessibility(i2);
        cellLayout.setContentDescription(null);
        cellLayout.setAccessibilityDelegate(null);
    }

    public void aw(boolean z) {
        this.KY = true;
        this.LL = 0.0f;
        if (z) {
            this.LV = true;
        }
        invalidate();
        av(false);
        nx();
    }

    public void nu() {
        this.KY = false;
        av(false);
        nw();
        this.LV = false;
        this.LL = 1.0f;
    }

    void nv() {
        setCustomContentVisibility(this.KX == State.NORMAL ? 0 : 4);
    }

    void setCustomContentVisibility(int i) {
        if (ni()) {
            this.Kv.get(-301L).setVisibility(i);
        }
        CellLayout servicePage = getServicePage();
        if (servicePage != null) {
            servicePage.setVisibility(i);
        }
    }

    void nw() {
        boolean z = this.KX == State.NORMAL;
        if (z && ni()) {
            this.Kv.get(-301L).setVisibility(0);
        }
        CellLayout servicePage = getServicePage();
        if (!z || servicePage == null) {
            return;
        }
        mG();
        servicePage.setVisibility(0);
        mF();
    }

    void nx() {
        boolean z = this.KX != State.NORMAL;
        if (z && ni()) {
            mG();
            this.Kv.get(-301L).setVisibility(4);
            mF();
        }
        CellLayout servicePage = getServicePage();
        if (!z || servicePage == null) {
            return;
        }
        mG();
        servicePage.setVisibility(4);
        mF();
    }

    public void a(CellLayout.a aVar, com.android.launcher3.dragndrop.d dVar) {
        View view = aVar.tF;
        this.Kz = aVar;
        view.setVisibility(4);
        this.KA = aVar.tG;
        if (dVar.VL) {
            this.zS.a(new com.android.launcher3.accessibility.a(this, 2) { // from class: com.android.launcher3.Workspace.23
                @Override // com.android.launcher3.accessibility.a
                protected void aC(boolean z) {
                    super.aC(z);
                    c(Workspace.this.pD.ju().getLayout(), z);
                    Workspace.this.setOnClickListener(z ? null : Workspace.this.pD);
                }
            });
        }
        a(view, this, dVar);
    }

    public void a(View view, l lVar, com.android.launcher3.dragndrop.d dVar) {
        Object tag = view.getTag();
        if (!(tag instanceof aa)) {
            throw new IllegalStateException("Drag started with a view that has no tag set. This will cause a crash (issue 11627249) down the line. View: " + view + "  tag: " + view.getTag());
        }
        a(view, lVar, (aa) tag, new DragPreviewProvider(view), dVar);
    }

    /* JADX WARN: Removed duplicated region for block: B:6:0x007b  */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0089  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public DragView a(View view, l lVar, aa aaVar, DragPreviewProvider dragPreviewProvider, com.android.launcher3.dragndrop.d dVar) {
        int i;
        Point point;
        PopupContainerWithArrow e2;
        view.clearFocus();
        view.setPressed(false);
        this.Lc = dragPreviewProvider;
        Bitmap createDragBitmap = dragPreviewProvider.createDragBitmap(this.mCanvas);
        int i2 = dragPreviewProvider.previewPadding / 2;
        float scaleAndPosition = dragPreviewProvider.getScaleAndPosition(createDragBitmap, this.KN);
        int i3 = this.KN[0];
        int i4 = this.KN[1];
        k gT = this.pD.gT();
        boolean z = view instanceof BubbleTextView;
        Rect rect = null;
        if (z) {
            Rect rect2 = new Rect();
            ((BubbleTextView) view).b(rect2);
            i4 += rect2.top;
            rect = rect2;
            point = new Point(-i2, i2);
        } else if (view instanceof FolderIcon) {
            int i5 = gT.vG;
            point = new Point(-i2, i2 - view.getPaddingTop());
            rect = new Rect(0, view.getPaddingTop(), view.getWidth(), i5);
        } else if (dragPreviewProvider instanceof com.android.launcher3.shortcuts.c) {
            point = new Point(-i2, i2);
        } else {
            i = i4;
            point = null;
            if (z) {
                ((BubbleTextView) view).hc();
            }
            if (view.getParent() instanceof ShortcutAndWidgetContainer) {
                this.Ku = (ShortcutAndWidgetContainer) view.getParent();
            }
            if (z && !dVar.VL && (e2 = PopupContainerWithArrow.e((BubbleTextView) view)) != null) {
                dVar.VN = e2.sh();
                this.pD.gV().rg();
            }
            DragView a2 = this.zS.a(createDragBitmap, i3, i, lVar, aaVar, point, rect, scaleAndPosition, dVar);
            a2.setIntrinsicIconScaleFactor(lVar.getIntrinsicIconScaleFactor());
            createDragBitmap.recycle();
            return a2;
        }
        i = i4;
        if (z) {
        }
        if (view.getParent() instanceof ShortcutAndWidgetContainer) {
        }
        if (z) {
            dVar.VN = e2.sh();
            this.pD.gV().rg();
        }
        DragView a22 = this.zS.a(createDragBitmap, i3, i, lVar, aaVar, point, rect, scaleAndPosition, dVar);
        a22.setIntrinsicIconScaleFactor(lVar.getIntrinsicIconScaleFactor());
        createDragBitmap.recycle();
        return a22;
    }

    private boolean ny() {
        return (!mV() || this.LL > 0.25f) && nn();
    }

    @Override // com.android.launcher3.m
    public boolean d(m.a aVar) {
        CellLayout cellLayout;
        int i;
        int i2;
        int i3;
        int i4;
        CellLayout cellLayout2 = this.KL;
        if (aVar.wn == this) {
            cellLayout = cellLayout2;
        } else {
            if (cellLayout2 == null || !ny()) {
                return false;
            }
            this.KO = aVar.a(this.KO);
            if (this.pD.k(cellLayout2)) {
                a(this.pD.ju(), this.KO);
            } else {
                a(cellLayout2, this.KO);
            }
            if (this.Kz != null) {
                CellLayout.a aVar2 = this.Kz;
                int i5 = aVar2.spanX;
                i2 = aVar2.spanY;
                i = i5;
            } else {
                i = aVar.wl.spanX;
                i2 = aVar.wl.spanY;
            }
            if (aVar.wl instanceof com.android.launcher3.widget.b) {
                i3 = ((com.android.launcher3.widget.b) aVar.wl).zf;
                i4 = ((com.android.launcher3.widget.b) aVar.wl).zg;
            } else {
                i3 = i;
                i4 = i2;
            }
            this.KC = a((int) this.KO[0], (int) this.KO[1], i3, i4, cellLayout2, this.KC);
            float a2 = cellLayout2.a(this.KO[0], this.KO[1], this.KC);
            if (this.Lo && a(aVar.wl, cellLayout2, this.KC, a2, true)) {
                return true;
            }
            if (this.Lp && a(aVar.wl, cellLayout2, this.KC, a2)) {
                return true;
            }
            cellLayout = cellLayout2;
            this.KC = cellLayout2.a((int) this.KO[0], (int) this.KO[1], i3, i4, i, i2, (View) null, this.KC, new int[2], 4);
            if (!(this.KC[0] >= 0 && this.KC[1] >= 0)) {
                D(cellLayout);
                return false;
            }
        }
        if (c(cellLayout) == -201) {
            mS();
        }
        return true;
    }

    boolean a(aa aaVar, CellLayout cellLayout, int[] iArr, float f, boolean z) {
        if (f > this.Lq) {
            return false;
        }
        return a(aaVar, cellLayout.i(iArr[0], iArr[1]), z);
    }

    boolean a(aa aaVar, View view, boolean z) {
        if (view != null) {
            CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
            if (layoutParams.tR && (layoutParams.tP != layoutParams.tN || layoutParams.tQ != layoutParams.tO)) {
                return false;
            }
        }
        boolean z2 = this.Kz != null && view == this.Kz.tF;
        if (view == null || z2 || (z && !this.Lo)) {
            return false;
        }
        return (view.getTag() instanceof bb) && (aaVar.ze == 0 || aaVar.ze == 1 || aaVar.ze == 6);
    }

    boolean a(aa aaVar, CellLayout cellLayout, int[] iArr, float f) {
        if (f > this.Lq) {
            return false;
        }
        return a(aaVar, cellLayout.i(iArr[0], iArr[1]));
    }

    boolean a(aa aaVar, View view) {
        if (view != null) {
            CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
            if (layoutParams.tR && (layoutParams.tP != layoutParams.tN || layoutParams.tQ != layoutParams.tO)) {
                return false;
            }
        }
        return (view instanceof FolderIcon) && ((FolderIcon) view).g(aaVar);
    }

    protected boolean a(View view, long j, CellLayout cellLayout, int[] iArr, float f, boolean z, DragView dragView, Runnable runnable) {
        boolean z2;
        if (f > this.Lq) {
            return false;
        }
        View i = cellLayout.i(iArr[0], iArr[1]);
        if (this.Kz != null) {
            CellLayout F = F(this.Kz.tF);
            if (this.Kz.tN == iArr[0] && this.Kz.tO == iArr[1] && F == cellLayout) {
                z2 = true;
                if (i != null || z2 || !this.Lo) {
                    return false;
                }
                this.Lo = false;
                long c2 = c(cellLayout);
                boolean z3 = i.getTag() instanceof bb;
                boolean z4 = view.getTag() instanceof bb;
                if (!z3 || !z4) {
                    return false;
                }
                bb bbVar = (bb) view.getTag();
                bb bbVar2 = (bb) i.getTag();
                if (!z) {
                    F(this.Kz.tF).removeView(this.Kz.tF);
                }
                Rect rect = new Rect();
                float a2 = this.pD.jq().a(i, rect);
                cellLayout.removeView(i);
                FolderIcon a3 = this.pD.a(cellLayout, j, c2, iArr[0], iArr[1]);
                bbVar2.tN = -1;
                bbVar2.tO = -1;
                bbVar.tN = -1;
                bbVar.tO = -1;
                if (dragView != null) {
                    a3.setFolderBackground(this.Lm);
                    this.Lm = new com.android.launcher3.folder.f();
                    a3.a(bbVar2, i, bbVar, dragView, rect, a2, runnable);
                } else {
                    a3.J(i);
                    a3.g(bbVar2);
                    a3.g(bbVar);
                }
                return true;
            }
        }
        z2 = false;
        if (i != null) {
        }
        return false;
    }

    protected boolean a(View view, CellLayout cellLayout, int[] iArr, float f, m.a aVar, boolean z) {
        if (f > this.Lq) {
            return false;
        }
        View i = cellLayout.i(iArr[0], iArr[1]);
        if (!this.Lp) {
            return false;
        }
        this.Lp = false;
        if (i instanceof FolderIcon) {
            FolderIcon folderIcon = (FolderIcon) i;
            if (folderIcon.g(aVar.wl)) {
                folderIcon.e(aVar);
                if (!z) {
                    F(this.Kz.tF).removeView(this.Kz.tF);
                }
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:85:0x01bf, code lost:
    
        if (r5[r6] != r9.spanY) goto L90;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:138:0x029e  */
    /* JADX WARN: Removed duplicated region for block: B:143:0x01d7  */
    /* JADX WARN: Removed duplicated region for block: B:145:0x0175  */
    /* JADX WARN: Removed duplicated region for block: B:73:0x0165  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x01af  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x01dc  */
    /* JADX WARN: Type inference failed for: r11v1 */
    /* JADX WARN: Type inference failed for: r11v16 */
    /* JADX WARN: Type inference failed for: r11v17 */
    /* JADX WARN: Type inference failed for: r11v2, types: [boolean, int] */
    @Override // com.android.launcher3.m
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void e(m.a aVar) {
        View view;
        m.a aVar2;
        boolean z;
        ?? r11;
        boolean z2;
        int i;
        boolean z3;
        boolean z4;
        boolean z5;
        int i2;
        int i3;
        boolean z6;
        char c2;
        boolean z7;
        long j;
        CellLayout cellLayout;
        boolean z8;
        View view2;
        View view3;
        aa aaVar;
        CellLayout cellLayout2;
        aa aaVar2;
        final LauncherAppWidgetHostView launcherAppWidgetHostView;
        AppWidgetProviderInfo appWidgetInfo;
        this.KO = aVar.a(this.KO);
        CellLayout cellLayout3 = this.KL;
        if (cellLayout3 != null) {
            if (this.pD.k(cellLayout3)) {
                a(this.pD.ju(), this.KO);
            } else {
                a(cellLayout3, this.KO);
            }
        }
        if (aVar.wn != this) {
            a(new int[]{(int) this.KO[0], (int) this.KO[1]}, cellLayout3, aVar);
        } else if (this.Kz != null) {
            View view4 = this.Kz.tF;
            if (cellLayout3 == null || aVar.cancelled) {
                view = view4;
                aVar2 = aVar;
                z = true;
                r11 = 0;
                z2 = false;
                i = -1;
                z3 = false;
                z4 = false;
            } else {
                boolean z9 = F(view4) != cellLayout3;
                boolean k = this.pD.k(cellLayout3);
                long j2 = k ? -101L : -100L;
                long c3 = this.KC[0] < 0 ? this.Kz.tG : c(cellLayout3);
                int i4 = this.Kz != null ? this.Kz.spanX : 1;
                int i5 = this.Kz != null ? this.Kz.spanY : 1;
                int i6 = i5;
                int i7 = i4;
                this.KC = a((int) this.KO[0], (int) this.KO[1], i4, i5, cellLayout3, this.KC);
                float a2 = cellLayout3.a(this.KO[0], this.KO[1], this.KC);
                if (a(view4, j2, cellLayout3, this.KC, a2, false, aVar.wk, null) || a(view4, cellLayout3, this.KC, a2, aVar, false)) {
                    return;
                }
                aa aaVar3 = aVar.wl;
                int i8 = aaVar3.spanX;
                int i9 = aaVar3.spanY;
                if (aaVar3.zf > 0 && aaVar3.zg > 0) {
                    i8 = aaVar3.zf;
                    i9 = aaVar3.zg;
                }
                int i10 = i9;
                z3 = aaVar3.tG == c3 && aaVar3.tH == j2 && aaVar3.tN == this.KC[0] && aaVar3.tO == this.KC[1];
                z4 = z3 && this.KY;
                if (mW() || z4) {
                    i2 = i7;
                    i3 = i6;
                } else {
                    i2 = i7;
                    i3 = i6;
                    if (!cellLayout3.b(this.KC[0], this.KC[1], i2, i3)) {
                        z6 = true;
                        int[] iArr = new int[2];
                        if (!z6) {
                            int[] iArr2 = this.KC;
                            c2 = 1;
                            this.KC[1] = -1;
                            iArr2[0] = -1;
                            j = c3;
                            cellLayout = cellLayout3;
                            z7 = false;
                        } else {
                            c2 = 1;
                            z7 = false;
                            j = c3;
                            cellLayout = cellLayout3;
                            this.KC = cellLayout3.a((int) this.KO[0], (int) this.KO[1], i8, i10, i2, i3, view4, this.KC, iArr, 2);
                        }
                        z8 = this.KC[z7 ? 1 : 0] < 0 && this.KC[c2] >= 0;
                        if (z8) {
                            view2 = view4;
                        } else {
                            View view5 = view4;
                            boolean z10 = view5 instanceof AppWidgetHostView;
                            view2 = view5;
                            if (z10) {
                                if (iArr[z7 ? 1 : 0] == aaVar3.spanX) {
                                    view2 = view5;
                                }
                                aaVar3.spanX = iArr[z7 ? 1 : 0];
                                aaVar3.spanY = iArr[c2];
                                AppWidgetResizeFrame.a((AppWidgetHostView) view5, this.pD, iArr[z7 ? 1 : 0], iArr[c2]);
                                z2 = true;
                                view3 = view5;
                                if (z8) {
                                    long j3 = j;
                                    if (ax(this.FN) == j3 || k) {
                                        i = -1;
                                    } else {
                                        int v = v(j3);
                                        ar(v);
                                        i = v;
                                    }
                                    aa aaVar4 = (aa) view3.getTag();
                                    if (z9) {
                                        CellLayout F = F(view3);
                                        if (F != null) {
                                            F.removeView(view3);
                                        }
                                        aaVar = aaVar4;
                                        cellLayout2 = cellLayout;
                                        aaVar2 = aaVar3;
                                        a(view3, j2, j3, this.KC[z7 ? 1 : 0], this.KC[c2], aaVar4.spanX, aaVar4.spanY);
                                    } else {
                                        aaVar = aaVar4;
                                        cellLayout2 = cellLayout;
                                        aaVar2 = aaVar3;
                                    }
                                    CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view3.getLayoutParams();
                                    int i11 = this.KC[z7 ? 1 : 0];
                                    layoutParams.tP = i11;
                                    layoutParams.tN = i11;
                                    z = true;
                                    int i12 = this.KC[1];
                                    layoutParams.tQ = i12;
                                    layoutParams.tO = i12;
                                    aa aaVar5 = aaVar2;
                                    layoutParams.tS = aaVar5.spanX;
                                    layoutParams.tT = aaVar5.spanY;
                                    layoutParams.tU = true;
                                    if (j2 == -101 || !(view3 instanceof LauncherAppWidgetHostView) || (appWidgetInfo = (launcherAppWidgetHostView = (LauncherAppWidgetHostView) view3).getAppWidgetInfo()) == null || appWidgetInfo.resizeMode == 0) {
                                        aVar2 = aVar;
                                    } else {
                                        aVar2 = aVar;
                                        if (!aVar2.wo) {
                                            final CellLayout cellLayout4 = cellLayout2;
                                            this.Lg = new Runnable() { // from class: com.android.launcher3.Workspace.24
                                                @Override // java.lang.Runnable
                                                public void run() {
                                                    if (Workspace.this.lB()) {
                                                        return;
                                                    }
                                                    Workspace.this.pD.jq().a(launcherAppWidgetHostView, cellLayout4);
                                                }
                                            };
                                        }
                                    }
                                    this.pD.jz().a(aaVar, j2, j3, layoutParams.tN, layoutParams.tO, aaVar5.spanX, aaVar5.spanY);
                                    r11 = z7;
                                    view = view3;
                                } else {
                                    CellLayout cellLayout5 = cellLayout;
                                    z = true;
                                    aVar2 = aVar;
                                    if (!z6) {
                                        D(cellLayout5);
                                    }
                                    CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) view3.getLayoutParams();
                                    this.KC[z7 ? 1 : 0] = layoutParams2.tN;
                                    this.KC[1] = layoutParams2.tO;
                                    ((CellLayout) view3.getParent().getParent()).b(view3);
                                    i = -1;
                                    r11 = z7;
                                    view = view3;
                                }
                            }
                        }
                        z2 = false;
                        view3 = view2;
                        if (z8) {
                        }
                    }
                }
                z6 = false;
                int[] iArr3 = new int[2];
                if (!z6) {
                }
                if (this.KC[z7 ? 1 : 0] < 0) {
                }
                if (z8) {
                }
                z2 = false;
                view3 = view2;
                if (z8) {
                }
            }
            CellLayout cellLayout6 = (CellLayout) view.getParent().getParent();
            Runnable runnable = new Runnable() { // from class: com.android.launcher3.Workspace.25
                @Override // java.lang.Runnable
                public void run() {
                    Workspace.this.KZ = false;
                    Workspace.this.av(false);
                }
            };
            this.KZ = z;
            if (!aVar2.wk.pz()) {
                aVar2.wq = r11;
                view.setVisibility(r11);
            } else {
                if (z4) {
                    this.pD.jC().a(this.Lg, view, this.LX.MS);
                    this.pD.jR();
                    this.pD.jw().hk();
                    cellLayout6.a(view);
                    return;
                }
                aa aaVar6 = (aa) view.getTag();
                if (aaVar6.ze != 4 && aaVar6.ze != 5 && aaVar6.ze != 8214 && aaVar6.ze != 8215) {
                    z = false;
                }
                if (z) {
                    a(aaVar6, cellLayout6, aVar2.wk, runnable, z2 ? 2 : 0, view, false);
                } else {
                    this.pD.jq().a(aVar2.wk, view, i < 0 ? -1 : 300, runnable, this);
                }
            }
            cellLayout6.a(view);
            z5 = z3;
            if (aVar2.wr != null || z5) {
            }
            aVar2.wr.aG(ba.q.item_moved);
            return;
        }
        aVar2 = aVar;
        z5 = false;
        if (aVar2.wr != null) {
        }
    }

    public void D(View view) {
        boolean z = false;
        if (this.pD.k(view)) {
            Hotseat ju = this.pD.ju();
            if (this.KC != null && !this.pD.gT().uT.Z(ju.p(this.KC[0], this.KC[1]))) {
                z = true;
            }
            if (z) {
                return;
            }
            ax(true);
            return;
        }
        ax(false);
    }

    private void ax(boolean z) {
        Toast.makeText(this.pD, this.pD.getString(z ? ba.q.hotseat_out_of_space : ba.q.out_of_space), 0).show();
    }

    public void h(Rect rect) {
        CellLayout cellLayout = (CellLayout) getChildAt(getNextPage());
        if (cellLayout == null) {
            return;
        }
        ShortcutAndWidgetContainer shortcutsAndWidgets = cellLayout.getShortcutsAndWidgets();
        this.KN[0] = getViewportOffsetX() + getPaddingLeft() + shortcutsAndWidgets.getLeft();
        this.KN[1] = cellLayout.getTop() + shortcutsAndWidgets.getTop();
        float b2 = this.pD.jq().b(this, this.KN);
        rect.set(this.KN[0], this.KN[1], (int) (this.KN[0] + (shortcutsAndWidgets.getMeasuredWidth() * b2)), (int) (this.KN[1] + (b2 * shortcutsAndWidgets.getMeasuredHeight())));
    }

    @Override // com.android.launcher3.m
    public void a(m.a aVar) {
        this.Lo = false;
        this.Lp = false;
        this.KL = null;
        this.KO = aVar.a(this.KO);
        a(aVar, this.KO[0], this.KO[1]);
    }

    @Override // com.android.launcher3.m
    public void c(m.a aVar) {
        this.KL = this.KJ;
        if (this.LF == 1) {
            this.Lo = true;
        } else if (this.LF == 2) {
            this.Lp = true;
        }
        setCurrentDropLayout(null);
        setCurrentDragOverlappingLayout(null);
        this.KQ.cancel();
    }

    protected void a(String str, int i, int i2) {
        a(this, str, i, i2);
        for (int i3 = 0; i3 < getChildCount(); i3++) {
            a(getChildAt(i3), str, i, i2);
        }
    }

    private void a(View view, String str, int i, int i2) {
        Object tag = view.getTag(ba.j.drag_event_parity);
        int intValue = (tag == null ? 0 : ((Integer) tag).intValue()) + i;
        view.setTag(ba.j.drag_event_parity, Integer.valueOf(intValue));
        if (intValue != i2) {
            Log.e(TAG, str + ": Drag contract violated: " + intValue);
        }
    }

    public void setCurrentDropLayout(CellLayout cellLayout) {
        if (this.KJ != null) {
            this.KJ.hE();
            this.KJ.hI();
        }
        this.KJ = cellLayout;
        if (this.KJ != null) {
            this.KJ.hH();
        }
        ay(true);
        nz();
        v(-1, -1);
    }

    public void setCurrentDragOverlappingLayout(CellLayout cellLayout) {
        if (this.KK != null) {
            this.KK.setIsDragOverlapping(false);
        }
        this.KK = cellLayout;
        if (this.KK != null) {
            this.KK.setIsDragOverlapping(true);
        }
        this.pD.jq().px();
    }

    public CellLayout getCurrentDragOverlappingLayout() {
        return this.KK;
    }

    void v(int i, int i2) {
        if (i == this.KD && i2 == this.KE) {
            return;
        }
        this.KD = i;
        this.KE = i2;
        setDragMode(0);
    }

    void setDragMode(int i) {
        if (i != this.LF) {
            if (i == 0) {
                nA();
                ay(false);
                nz();
            } else if (i == 2) {
                ay(true);
                nz();
            } else if (i == 1) {
                nA();
                ay(true);
            } else if (i == 3) {
                nA();
                nz();
            }
            this.LF = i;
        }
    }

    private void nz() {
        if (this.Lm != null) {
            this.Lm.qL();
        }
        this.Lk.a(null);
        this.Lk.gF();
    }

    private void nA() {
        if (this.Ln != null) {
            this.Ln.hI();
            this.Ln = null;
        }
    }

    private void ay(boolean z) {
        if (z) {
            this.Ll.a(null);
            this.Ll.gF();
        }
        this.LG = -1;
        this.LH = -1;
    }

    void a(View view, float[] fArr) {
        fArr[0] = fArr[0] - view.getLeft();
        fArr[1] = fArr[1] - view.getTop();
    }

    public boolean w(int i, int i2) {
        this.KN[0] = i;
        this.KN[1] = i2;
        this.pD.jq().a(this, this.KN, true);
        Hotseat ju = this.pD.ju();
        return this.KN[0] >= ju.getLeft() && this.KN[0] <= ju.getRight() && this.KN[1] >= ju.getTop() && this.KN[1] <= ju.getBottom();
    }

    void a(Hotseat hotseat, float[] fArr) {
        this.KN[0] = (int) fArr[0];
        this.KN[1] = (int) fArr[1];
        this.pD.jq().a(this, this.KN, true);
        this.pD.jq().c(hotseat.getLayout(), this.KN);
        fArr[0] = this.KN[0];
        fArr[1] = this.KN[1];
    }

    void b(View view, float[] fArr) {
        fArr[0] = fArr[0] + view.getLeft();
        fArr[1] = fArr[1] + view.getTop();
    }

    public boolean h(m.a aVar) {
        return (aVar.wl instanceof af) || (aVar.wl instanceof com.android.launcher3.widget.b);
    }

    @Override // com.android.launcher3.m
    public void b(m.a aVar) {
        aa aaVar;
        int i;
        int i2;
        if (ny() && (aaVar = aVar.wl) != null) {
            if (aaVar.spanX < 0 || aaVar.spanY < 0) {
                throw new RuntimeException("Improper spans found");
            }
            this.KO = aVar.a(this.KO);
            View view = this.Kz == null ? null : this.Kz.tF;
            if (a(aVar, this.KO[0], this.KO[1])) {
                if (this.pD.k(this.KJ)) {
                    this.KQ.cancel();
                } else {
                    this.KQ.f(this.KJ);
                }
            }
            if (this.KJ != null) {
                if (this.pD.k(this.KJ)) {
                    a(this.pD.ju(), this.KO);
                } else {
                    a(this.KJ, this.KO);
                }
                int i3 = aaVar.spanX;
                int i4 = aaVar.spanY;
                if (aaVar.zf > 0 && aaVar.zg > 0) {
                    i3 = aaVar.zf;
                    i4 = aaVar.zg;
                }
                int i5 = i3;
                int i6 = i4;
                this.KC = a((int) this.KO[0], (int) this.KO[1], i5, i6, this.KJ, this.KC);
                int i7 = this.KC[0];
                int i8 = this.KC[1];
                v(this.KC[0], this.KC[1]);
                a(this.KJ, this.KC, this.KJ.a(this.KO[0], this.KO[1], this.KC), aVar);
                boolean b2 = this.KJ.b((int) this.KO[0], (int) this.KO[1], aaVar.spanX, aaVar.spanY, view, this.KC);
                if (!b2) {
                    this.KJ.a(view, this.Lc, this.KC[0], this.KC[1], aaVar.spanX, aaVar.spanY, false, aVar);
                } else if ((this.LF == 0 || this.LF == 3) && !this.Ll.gG() && (this.LG != i7 || this.LH != i8)) {
                    this.KJ.a((int) this.KO[0], (int) this.KO[1], i5, i6, aaVar.spanX, aaVar.spanY, view, this.KC, new int[2], 0);
                    i = 2;
                    i2 = 1;
                    this.Ll.a(new d(this.KO, i5, i6, aaVar.spanX, aaVar.spanY, aVar, view));
                    this.Ll.o(350L);
                    if ((this.LF == i2 && this.LF != i && b2) || this.KJ == null) {
                        return;
                    }
                    this.KJ.hE();
                }
                i2 = 1;
                i = 2;
                if (this.LF == i2) {
                }
                this.KJ.hE();
            }
        }
    }

    protected boolean a(m.a aVar, float f, float f2) {
        CellLayout layout = (this.pD.ju() == null || h(aVar) || !w(aVar.x, aVar.y)) ? null : this.pD.ju().getLayout();
        int nextPage = getNextPage();
        if (layout == null && !lB()) {
            this.KP[0] = Math.min(f, aVar.x);
            this.KP[1] = aVar.y;
            layout = b((this.mIsRtl ? 1 : -1) + nextPage, this.KP);
        }
        if (layout == null && !lB()) {
            this.KP[0] = Math.max(f, aVar.x);
            this.KP[1] = aVar.y;
            layout = b((this.mIsRtl ? -1 : 1) + nextPage, this.KP);
        }
        if (layout == null && nextPage >= nj() && nextPage < getPageCount()) {
            layout = (CellLayout) getChildAt(nextPage);
        }
        if (layout == this.KJ || layout == null || !layout.hr()) {
            return false;
        }
        setCurrentDropLayout(layout);
        setCurrentDragOverlappingLayout(layout);
        return true;
    }

    public CellLayout b(int i, float[] fArr) {
        if (i < nj() || i >= getPageCount()) {
            return null;
        }
        CellLayout cellLayout = (CellLayout) getChildAt(i);
        a(cellLayout, fArr);
        if (fArr[0] < 0.0f || fArr[0] > cellLayout.getWidth() || fArr[1] < 0.0f || fArr[1] > cellLayout.getHeight()) {
            return null;
        }
        return cellLayout;
    }

    private void a(CellLayout cellLayout, int[] iArr, float f, m.a aVar) {
        if (f > this.Lq) {
            return;
        }
        View i = this.KJ.i(this.KC[0], this.KC[1]);
        aa aaVar = aVar.wl;
        boolean a2 = a(aaVar, i, false);
        if (this.LF == 0 && a2 && !this.Lk.gG()) {
            b bVar = new b(cellLayout, iArr[0], iArr[1]);
            if (!aVar.wo) {
                this.Lk.a(bVar);
                this.Lk.o(0L);
            } else {
                bVar.a(this.Lk);
            }
            if (aVar.wr != null) {
                aVar.wr.c(com.android.launcher3.accessibility.h.a(i, getContext()));
                return;
            }
            return;
        }
        boolean a3 = a(aaVar, i);
        if (a3 && this.LF == 0) {
            this.Ln = (FolderIcon) i;
            this.Ln.h(aaVar);
            if (cellLayout != null) {
                cellLayout.hA();
            }
            setDragMode(2);
            if (aVar.wr != null) {
                aVar.wr.c(com.android.launcher3.accessibility.h.a(i, getContext()));
                return;
            }
            return;
        }
        if (this.LF == 2 && !a3) {
            setDragMode(0);
        }
        if (this.LF != 1 || a2) {
            return;
        }
        setDragMode(0);
    }

    class b implements aq {
        final CellLayout ME;
        final com.android.launcher3.folder.f MF = new com.android.launcher3.folder.f();
        final int tN;
        final int tO;

        public b(CellLayout cellLayout, int i, int i2) {
            this.ME = cellLayout;
            this.tN = i;
            this.tO = i2;
            BubbleTextView bubbleTextView = (BubbleTextView) cellLayout.i(i, i2);
            this.MF.a(Workspace.this.pD, (View) null, bubbleTextView.getMeasuredWidth(), bubbleTextView.getPaddingTop());
            this.MF.aaO = false;
        }

        @Override // com.android.launcher3.aq
        public void a(com.android.launcher3.a aVar) {
            Workspace.this.Lm = this.MF;
            Workspace.this.Lm.b(this.ME, this.tN, this.tO);
            this.ME.hA();
            Workspace.this.setDragMode(1);
        }
    }

    class d implements aq {
        final float[] MG;
        final m.a MH;
        final int spanX;
        final int spanY;
        final View tY;
        final int zf;
        final int zg;

        public d(float[] fArr, int i, int i2, int i3, int i4, m.a aVar, View view) {
            this.MG = fArr;
            this.zf = i;
            this.zg = i2;
            this.spanX = i3;
            this.spanY = i4;
            this.tY = view;
            this.MH = aVar;
        }

        @Override // com.android.launcher3.aq
        public void a(com.android.launcher3.a aVar) {
            int[] iArr = new int[2];
            Workspace.this.KC = Workspace.this.a((int) Workspace.this.KO[0], (int) Workspace.this.KO[1], this.zf, this.zg, Workspace.this.KJ, Workspace.this.KC);
            Workspace.this.LG = Workspace.this.KC[0];
            Workspace.this.LH = Workspace.this.KC[1];
            Workspace.this.KC = Workspace.this.KJ.a((int) Workspace.this.KO[0], (int) Workspace.this.KO[1], this.zf, this.zg, this.spanX, this.spanY, this.tY, Workspace.this.KC, iArr, 1);
            if (Workspace.this.KC[0] < 0 || Workspace.this.KC[1] < 0) {
                Workspace.this.KJ.hE();
            } else {
                Workspace.this.setDragMode(3);
            }
            Workspace.this.KJ.a(this.tY, Workspace.this.Lc, Workspace.this.KC[0], Workspace.this.KC[1], iArr[0], iArr[1], (iArr[0] == this.spanX && iArr[1] == this.spanY) ? false : true, this.MH);
        }
    }

    @Override // com.android.launcher3.m
    public void c(Rect rect) {
        this.pD.jq().a(this, rect);
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x00b7  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0142  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x015a  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0149  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0115  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01d4  */
    /* JADX WARN: Removed duplicated region for block: B:82:0x0228  */
    /* JADX WARN: Removed duplicated region for block: B:85:0x02a0  */
    /* JADX WARN: Removed duplicated region for block: B:87:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x0253  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(int[] iArr, CellLayout cellLayout, m.a aVar) {
        aa aaVar;
        View a2;
        aa aaVar2;
        aa aaVar3;
        View view;
        Runnable runnable;
        char c2;
        CellLayout cellLayout2;
        av avVar;
        char c3;
        boolean z;
        final aa aaVar4;
        aa aaVar5;
        AppWidgetHostView appWidgetHostView;
        long j;
        av avVar2;
        boolean z2;
        boolean z3;
        AppWidgetHostView appWidgetHostView2;
        int i;
        bb oV;
        Runnable runnable2 = new Runnable() { // from class: com.android.launcher3.Workspace.2
            @Override // java.lang.Runnable
            public void run() {
                Workspace.this.pD.a(true, 500, (Runnable) null);
            }
        };
        if ((aVar.wl instanceof com.android.launcher3.widget.a) && (oV = ((com.android.launcher3.widget.a) aVar.wl).afh.oV()) != null) {
            aVar.wl = oV;
        }
        aa aaVar6 = aVar.wl;
        int i2 = aaVar6.spanX;
        int i3 = aaVar6.spanY;
        if (this.Kz != null) {
            i2 = this.Kz.spanX;
            i3 = this.Kz.spanY;
        }
        int i4 = i2;
        int i5 = i3;
        final long j2 = this.pD.k(cellLayout) ? -101L : -100L;
        long c4 = c(cellLayout);
        if (!this.pD.k(cellLayout) && c4 != ax(this.FN) && this.KX != State.SPRING_LOADED) {
            a(c4, (Runnable) null);
        }
        if (aaVar6 instanceof av) {
            av avVar3 = (av) aaVar6;
            if (avVar3.ze == 1) {
                avVar = avVar3;
                c3 = 1;
                this.KC = a(iArr[0], iArr[1], i4, i5, cellLayout, this.KC);
                float a3 = cellLayout.a(this.KO[0], this.KO[1], this.KC);
                if (a(aVar.wl, cellLayout, this.KC, a3, true) || a(aVar.wl, cellLayout, this.KC, a3)) {
                    z = false;
                    aaVar4 = aVar.wl;
                    if (z) {
                        aaVar5 = aaVar6;
                        appWidgetHostView = null;
                        j = c4;
                        avVar2 = avVar;
                        z2 = false;
                    } else {
                        int i6 = aaVar4.spanX;
                        int i7 = aaVar4.spanY;
                        if (aaVar4.zf > 0 && aaVar4.zg > 0) {
                            i6 = aaVar4.zf;
                            i7 = aaVar4.zg;
                        }
                        int[] iArr2 = new int[2];
                        aaVar5 = aaVar6;
                        appWidgetHostView = null;
                        j = c4;
                        avVar2 = avVar;
                        this.KC = cellLayout.a((int) this.KO[0], (int) this.KO[c3], i6, i7, aaVar6.spanX, aaVar6.spanY, (View) null, this.KC, iArr2, 3);
                        boolean z4 = (iArr2[0] == aaVar4.spanX && iArr2[1] == aaVar4.spanY) ? false : true;
                        aaVar4.spanX = iArr2[0];
                        aaVar4.spanY = iArr2[1];
                        z2 = z4;
                    }
                    final av avVar4 = avVar2;
                    av avVar5 = avVar2;
                    final long j3 = j;
                    aa aaVar7 = aaVar5;
                    Runnable runnable3 = new Runnable() { // from class: com.android.launcher3.Workspace.3
                        @Override // java.lang.Runnable
                        public void run() {
                            Workspace.this.mC();
                            Workspace.this.pD.a(avVar4, j2, j3, Workspace.this.KC, aaVar4.spanX, aaVar4.spanY);
                        }
                    };
                    z3 = avVar5.ze != 4 || avVar5.ze == 5;
                    appWidgetHostView2 = !z3 ? ((com.android.launcher3.widget.b) avVar5).aoD : appWidgetHostView;
                    if (appWidgetHostView2 != null && z2) {
                        AppWidgetResizeFrame.a(appWidgetHostView2, this.pD, aaVar4.spanX, aaVar4.spanY);
                    }
                    if (z3) {
                        com.android.launcher3.widget.b bVar = (com.android.launcher3.widget.b) avVar5;
                        if (bVar.aoC != null && bVar.pG().pH()) {
                            i = 1;
                            a(aaVar7, cellLayout, aVar.wk, runnable3, i, (View) appWidgetHostView2, true);
                            return;
                        }
                    }
                    i = 0;
                    a(aaVar7, cellLayout, aVar.wk, runnable3, i, (View) appWidgetHostView2, true);
                    return;
                }
            } else {
                avVar = avVar3;
                c3 = 1;
            }
            z = true;
            aaVar4 = aVar.wl;
            if (z) {
            }
            final av avVar42 = avVar2;
            av avVar52 = avVar2;
            final long j32 = j;
            aa aaVar72 = aaVar5;
            Runnable runnable32 = new Runnable() { // from class: com.android.launcher3.Workspace.3
                @Override // java.lang.Runnable
                public void run() {
                    Workspace.this.mC();
                    Workspace.this.pD.a(avVar42, j2, j32, Workspace.this.KC, aaVar4.spanX, aaVar4.spanY);
                }
            };
            if (avVar52.ze != 4) {
            }
            if (!z3) {
            }
            if (appWidgetHostView2 != null) {
                AppWidgetResizeFrame.a(appWidgetHostView2, this.pD, aaVar4.spanX, aaVar4.spanY);
            }
            if (z3) {
            }
            i = 0;
            a(aaVar72, cellLayout, aVar.wk, runnable32, i, (View) appWidgetHostView2, true);
            return;
        }
        int i8 = aaVar6.ze;
        if (i8 != 6) {
            switch (i8) {
                case 0:
                case 1:
                    break;
                case 2:
                    aaVar2 = aaVar6;
                    a2 = FolderIcon.a(ba.m.folder_icon, this.pD, cellLayout, (q) aaVar6);
                    break;
                default:
                    throw new IllegalStateException("Unknown item type: " + aaVar6.ze);
            }
            if (iArr != null) {
                this.KC = a(iArr[0], iArr[1], i4, i5, cellLayout, this.KC);
                float a4 = cellLayout.a(this.KO[0], this.KO[1], this.KC);
                aVar.wp = runnable2;
                if (a(a2, j2, cellLayout, this.KC, a4, true, aVar.wk, aVar.wp)) {
                    return;
                }
                if (a(a2, cellLayout, this.KC, a4, aVar, true)) {
                    return;
                }
            }
            if (iArr == null) {
                cellLayout2 = cellLayout;
                aaVar3 = aaVar2;
                view = a2;
                c2 = 1;
                runnable = runnable2;
                this.KC = cellLayout2.a((int) this.KO[0], (int) this.KO[1], 1, 1, 1, 1, (View) null, this.KC, (int[]) null, 3);
            } else {
                aaVar3 = aaVar2;
                view = a2;
                runnable = runnable2;
                c2 = 1;
                cellLayout2 = cellLayout;
                cellLayout2.a(this.KC, 1, 1);
            }
            this.pD.jz().b(aaVar3, j2, c4, this.KC[0], this.KC[c2]);
            Runnable runnable4 = runnable;
            View view2 = view;
            a(view, j2, c4, this.KC[0], this.KC[c2], aaVar3.spanX, aaVar3.spanY);
            cellLayout2.a(view2);
            cellLayout.getShortcutsAndWidgets().A(view2);
            if (aVar.wk == null) {
                setFinalTransitionTransform(cellLayout2);
                this.pD.jq().a(aVar.wk, view2, runnable4, this);
                d(cellLayout2);
                return;
            }
            return;
        }
        if (aaVar6.tH == -1 && (aaVar6 instanceof com.android.launcher3.e)) {
            aaVar = ((com.android.launcher3.e) aaVar6).gI();
            aVar.wl = aaVar;
        } else {
            aaVar = aaVar6;
        }
        a2 = this.pD.a(cellLayout, (bb) aaVar);
        aaVar2 = aaVar;
        if (iArr != null) {
        }
        if (iArr == null) {
        }
        this.pD.jz().b(aaVar3, j2, c4, this.KC[0], this.KC[c2]);
        Runnable runnable42 = runnable;
        View view22 = view;
        a(view, j2, c4, this.KC[0], this.KC[c2], aaVar3.spanX, aaVar3.spanY);
        cellLayout2.a(view22);
        cellLayout.getShortcutsAndWidgets().A(view22);
        if (aVar.wk == null) {
        }
    }

    public Bitmap b(aa aaVar, View view) {
        int[] a2 = this.pD.jt().a(aaVar, false, true);
        int visibility = view.getVisibility();
        view.setVisibility(0);
        int makeMeasureSpec = View.MeasureSpec.makeMeasureSpec(a2[0], 1073741824);
        int makeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(a2[1], 1073741824);
        Bitmap createBitmap = Bitmap.createBitmap(a2[0], a2[1], Bitmap.Config.ARGB_8888);
        this.mCanvas.setBitmap(createBitmap);
        view.measure(makeMeasureSpec, makeMeasureSpec2);
        view.layout(0, 0, a2[0], a2[1]);
        view.draw(this.mCanvas);
        this.mCanvas.setBitmap(null);
        view.setVisibility(visibility);
        return createBitmap;
    }

    private void a(int[] iArr, float[] fArr, DragView dragView, CellLayout cellLayout, aa aaVar, int[] iArr2, boolean z) {
        Rect a2 = a(cellLayout, iArr2[0], iArr2[1], aaVar.spanX, aaVar.spanY);
        if (aaVar.ze == 4) {
            k gT = this.pD.gT();
            bf.a(a2, gT.we.x, gT.we.y);
        }
        iArr[0] = a2.left;
        iArr[1] = a2.top;
        setFinalTransitionTransform(cellLayout);
        float a3 = this.pD.jq().a(cellLayout, iArr, true);
        d(cellLayout);
        if (z) {
            double d2 = iArr[0];
            double measuredWidth = (dragView.getMeasuredWidth() - (a2.width() * a3)) / 2.0f;
            double ceil = Math.ceil(cellLayout.getUnusedHorizontalSpace() / 2.0f);
            Double.isNaN(measuredWidth);
            Double.isNaN(d2);
            iArr[0] = (int) (d2 - (measuredWidth - ceil));
            iArr[1] = (int) (iArr[1] - ((dragView.getMeasuredHeight() - (a2.height() * a3)) / 2.0f));
            fArr[0] = ((a2.width() * 1.0f) / dragView.getMeasuredWidth()) * a3;
            fArr[1] = ((a2.height() * 1.0f) / dragView.getMeasuredHeight()) * a3;
            return;
        }
        float initialScale = dragView.getInitialScale() * a3;
        float f = initialScale - 1.0f;
        iArr[0] = (int) (iArr[0] + ((dragView.getWidth() * f) / 2.0f));
        iArr[1] = (int) (iArr[1] + ((f * dragView.getHeight()) / 2.0f));
        fArr[1] = initialScale;
        fArr[0] = initialScale;
        if (dragView.getDragRegion() != null) {
            iArr[0] = (int) (iArr[0] + (r2.left * a3));
            iArr[1] = (int) (iArr[1] + (a3 * r2.top));
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0091  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00ad  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void a(aa aaVar, CellLayout cellLayout, DragView dragView, final Runnable runnable, int i, final View view, boolean z) {
        int i2;
        Rect rect = new Rect();
        this.pD.jq().b(dragView, rect);
        int[] iArr = new int[2];
        float[] fArr = new float[2];
        a(iArr, fArr, dragView, cellLayout, aaVar, this.KC, !(aaVar instanceof com.android.launcher3.widget.a));
        int integer = this.pD.getResources().getInteger(ba.k.config_dropAnimMaxDuration) + bas.cza;
        boolean z2 = aaVar.ze == 4 || aaVar.ze == 5;
        if ((i == 2 || z) && view != null) {
            dragView.setCrossFadeBitmap(b(aaVar, view));
            dragView.ba((int) (integer * 0.8f));
        } else if (z2 && z) {
            i2 = 1;
            float min = Math.min(fArr[0], fArr[1]);
            fArr[1] = min;
            fArr[0] = min;
            DragLayer jq = this.pD.jq();
            if (i != 4) {
                this.pD.jq().a(dragView, iArr, 0.0f, 0.1f, 0.1f, 0, runnable, integer);
                return;
            } else {
                jq.a(dragView, rect.left, rect.top, iArr[0], iArr[i2], 1.0f, 1.0f, 1.0f, fArr[0], fArr[i2], new Runnable() { // from class: com.android.launcher3.Workspace.4
                    @Override // java.lang.Runnable
                    public void run() {
                        if (view != null) {
                            view.setVisibility(0);
                        }
                        if (runnable != null) {
                            runnable.run();
                        }
                    }
                }, i == i2 ? 2 : 0, integer, this);
                return;
            }
        }
        i2 = 1;
        DragLayer jq2 = this.pD.jq();
        if (i != 4) {
        }
    }

    public void setFinalTransitionTransform(CellLayout cellLayout) {
        if (mV()) {
            this.LK = getScaleX();
            setScaleX(this.LX.nJ());
            setScaleY(this.LX.nJ());
        }
    }

    public void d(CellLayout cellLayout) {
        if (mV()) {
            setScaleX(this.LK);
            setScaleY(this.LK);
        }
    }

    public bi getStateTransitionAnimation() {
        return this.LX;
    }

    public CellLayout.a getDragInfo() {
        return this.Kz;
    }

    public int getCurrentPageOffsetFromCustomContent() {
        return getNextPage() - nj();
    }

    int[] a(int i, int i2, int i3, int i4, CellLayout cellLayout, int[] iArr) {
        return cellLayout.b(i, i2, i3, i4, iArr);
    }

    protected void setup(com.android.launcher3.dragndrop.b bVar) {
        this.KQ = new com.android.launcher3.dragndrop.i(this.pD);
        this.zS = bVar;
        av(false);
    }

    @Override // com.android.launcher3.l
    public void a(final View view, final m.a aVar, final boolean z, final boolean z2) {
        CellLayout c2;
        if (this.LN) {
            final CellLayout.a aVar2 = this.Kz;
            this.LM = new Runnable() { // from class: com.android.launcher3.Workspace.5
                @Override // java.lang.Runnable
                public void run() {
                    Workspace.this.Kz = aVar2;
                    Workspace.this.a(view, aVar, z, z2);
                    Workspace.this.LM = null;
                }
            };
            return;
        }
        boolean z3 = this.LM != null;
        if (z2 && (!z3 || this.LO)) {
            if (view != this && this.Kz != null) {
                E(this.Kz.tF);
            }
        } else if (this.Kz != null && (c2 = this.pD.c(this.Kz.tH, this.Kz.tG)) != null) {
            c2.a(this.Kz.tF);
        }
        if ((aVar.cancelled || (z3 && !this.LO)) && this.Kz != null && this.Kz.tF != null) {
            this.Kz.tF.setVisibility(0);
        }
        this.Kz = null;
        if (z) {
            return;
        }
        if (AbstractFloatingView.c(this.pD) == null) {
            this.pD.a(z2, 500, this.Lg);
        }
        this.Lg = null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void E(View view) {
        if (view == 0) {
            return;
        }
        CellLayout F = F(view);
        if (F != null) {
            F.removeView(view);
        }
        if (view instanceof m) {
            this.zS.c((m) view);
        }
    }

    public void nB() {
        a(false, new c() { // from class: com.android.launcher3.Workspace.6
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if (!(view instanceof FolderIcon)) {
                    return false;
                }
                ((FolderIcon) view).removeListeners();
                return false;
            }
        });
    }

    @Override // com.android.launcher3.UninstallDropTarget.b
    public void mw() {
        this.LN = true;
    }

    @Override // com.android.launcher3.UninstallDropTarget.a
    public void au(boolean z) {
        this.LN = false;
        this.LO = z;
        if (this.LM != null) {
            this.LM.run();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchRestoreInstanceState(SparseArray<Parcelable> sparseArray) {
        this.LI = sparseArray;
    }

    public void az(int i) {
        if (this.LI != null) {
            this.LJ.add(Integer.valueOf(i));
            CellLayout cellLayout = (CellLayout) getChildAt(i);
            if (cellLayout != null) {
                cellLayout.b(this.LI);
            }
        }
    }

    public void nC() {
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            if (!this.LJ.contains(Integer.valueOf(i))) {
                az(i);
            }
        }
        this.LJ.clear();
        this.LI = null;
    }

    @Override // com.android.launcher3.PagedView
    public void lR() {
        if (!nm() && !this.KY) {
            super.lR();
        }
        Folder g = Folder.g(this.pD);
        if (g != null) {
            g.qd();
        }
    }

    @Override // com.android.launcher3.PagedView
    public void lS() {
        if (!nm() && !this.KY) {
            super.lS();
        }
        Folder g = Folder.g(this.pD);
        if (g != null) {
            g.qd();
        }
    }

    protected CellLayout F(View view) {
        Iterator<CellLayout> it = getWorkspaceAndHotseatCellLayouts().iterator();
        while (it.hasNext()) {
            CellLayout next = it.next();
            if (next.getShortcutsAndWidgets().indexOfChild(view) > -1) {
                return next;
            }
        }
        return null;
    }

    protected ArrayList<CellLayout> getWorkspaceAndHotseatCellLayouts() {
        ArrayList<CellLayout> arrayList = new ArrayList<>();
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            arrayList.add((CellLayout) getChildAt(i));
        }
        if (this.pD.ju() != null) {
            arrayList.add(this.pD.ju().getLayout());
        }
        return arrayList;
    }

    protected ArrayList<ShortcutAndWidgetContainer> getAllShortcutAndWidgetContainers() {
        ArrayList<ShortcutAndWidgetContainer> arrayList = new ArrayList<>();
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            arrayList.add(((CellLayout) getChildAt(i)).getShortcutsAndWidgets());
        }
        if (this.pD.ju() != null) {
            arrayList.add(this.pD.ju().getLayout().getShortcutsAndWidgets());
        }
        return arrayList;
    }

    public View x(final long j) {
        return a(new c() { // from class: com.android.launcher3.Workspace.7
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                return aaVar != null && aaVar.id == j;
            }
        });
    }

    public View p(final Object obj) {
        return a(new c() { // from class: com.android.launcher3.Workspace.8
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                return aaVar == obj;
            }
        });
    }

    public LauncherAppWidgetHostView aA(final int i) {
        return (LauncherAppWidgetHostView) a(new c() { // from class: com.android.launcher3.Workspace.9
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                return (aaVar instanceof af) && ((af) aaVar).Cl == i;
            }
        });
    }

    public View a(final c cVar) {
        final View[] viewArr = new View[1];
        a(false, new c() { // from class: com.android.launcher3.Workspace.10
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if (!cVar.evaluate(aaVar, view)) {
                    return false;
                }
                viewArr[0] = view;
                return true;
            }
        });
        return viewArr[0];
    }

    protected void nD() {
        a(false, new c() { // from class: com.android.launcher3.Workspace.11
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if (!(view instanceof m)) {
                    return false;
                }
                Workspace.this.zS.c((m) view);
                return false;
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void b(com.android.launcher3.util.k kVar) {
        View view;
        Iterator<CellLayout> it = getWorkspaceAndHotseatCellLayouts().iterator();
        while (it.hasNext()) {
            CellLayout next = it.next();
            ShortcutAndWidgetContainer shortcutsAndWidgets = next.getShortcutsAndWidgets();
            com.android.launcher3.util.n nVar = new com.android.launcher3.util.n();
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < shortcutsAndWidgets.getChildCount(); i++) {
                View childAt = shortcutsAndWidgets.getChildAt(i);
                if (childAt.getTag() instanceof aa) {
                    aa aaVar = (aa) childAt.getTag();
                    arrayList.add(aaVar);
                    nVar.put(aaVar.id, childAt);
                }
            }
            Iterator<aa> it2 = kVar.b(arrayList).iterator();
            while (it2.hasNext()) {
                aa next2 = it2.next();
                View view2 = (View) nVar.get(next2.id);
                if (view2 != 0) {
                    next.removeViewInLayout(view2);
                    if (view2 instanceof m) {
                        this.zS.c((m) view2);
                    }
                } else if (next2.tH >= 0 && (view = (View) nVar.get(next2.tH)) != null) {
                    q qVar = (q) view.getTag();
                    qVar.iw();
                    qVar.c((bb) next2, false);
                }
            }
        }
    }

    protected void a(boolean z, c cVar) {
        ArrayList<ShortcutAndWidgetContainer> allShortcutAndWidgetContainers = getAllShortcutAndWidgetContainers();
        int size = allShortcutAndWidgetContainers.size();
        for (int i = 0; i < size; i++) {
            ShortcutAndWidgetContainer shortcutAndWidgetContainer = allShortcutAndWidgetContainers.get(i);
            int childCount = shortcutAndWidgetContainer.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = shortcutAndWidgetContainer.getChildAt(i2);
                aa aaVar = (aa) childAt.getTag();
                if (z && (aaVar instanceof q) && (childAt instanceof FolderIcon)) {
                    FolderIcon folderIcon = (FolderIcon) childAt;
                    if (cVar.evaluate(aaVar, folderIcon)) {
                        return;
                    }
                    ArrayList<View> itemsInReadingOrder = folderIcon.getFolder().getItemsInReadingOrder();
                    int size2 = itemsInReadingOrder.size();
                    for (int i3 = 0; i3 < size2; i3++) {
                        View view = itemsInReadingOrder.get(i3);
                        if (cVar.evaluate((aa) view.getTag(), view)) {
                            return;
                        }
                    }
                } else if (cVar.evaluate(aaVar, childAt)) {
                    return;
                }
            }
        }
    }

    protected void h(ArrayList<bb> arrayList) {
        int size = arrayList.size();
        final HashSet hashSet = new HashSet(size);
        final HashSet hashSet2 = new HashSet();
        for (int i = 0; i < size; i++) {
            bb bbVar = arrayList.get(i);
            hashSet.add(bbVar);
            hashSet2.add(Long.valueOf(bbVar.tH));
        }
        a(true, new c() { // from class: com.android.launcher3.Workspace.12
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if ((aaVar instanceof bb) && (view instanceof BubbleTextView) && hashSet.contains(aaVar)) {
                    bb bbVar2 = (bb) aaVar;
                    BubbleTextView bubbleTextView = (BubbleTextView) view;
                    Drawable icon = bubbleTextView.getIcon();
                    bubbleTextView.a(bbVar2, bbVar2.mr() != ((icon instanceof PreloadIconDrawable) && ((PreloadIconDrawable) icon).hasNotCompleted()));
                }
                return false;
            }
        });
        a(false, new c() { // from class: com.android.launcher3.Workspace.13
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if ((aaVar instanceof q) && hashSet2.contains(Long.valueOf(aaVar.id))) {
                    ((q) aaVar).Z(false);
                }
                return false;
            }
        });
    }

    public void c(final Set<com.android.launcher3.util.u> set) {
        final com.android.launcher3.util.u uVar = new com.android.launcher3.util.u(null, null);
        final HashSet hashSet = new HashSet();
        a(true, new c() { // from class: com.android.launcher3.Workspace.14
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if (!(aaVar instanceof bb) || !(view instanceof BubbleTextView) || !uVar.v(aaVar) || !set.contains(uVar)) {
                    return false;
                }
                ((BubbleTextView) view).a(aaVar, true);
                hashSet.add(Long.valueOf(aaVar.tH));
                return false;
            }
        });
        a(false, new c() { // from class: com.android.launcher3.Workspace.15
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if (!(aaVar instanceof q) || !hashSet.contains(Long.valueOf(aaVar.id)) || !(view instanceof FolderIcon)) {
                    return false;
                }
                gu guVar = new gu();
                Iterator<bb> it = ((q) aaVar).wW.iterator();
                while (it.hasNext()) {
                    guVar.b(Workspace.this.pD.jf().p(it.next()));
                }
                ((FolderIcon) view).setBadgeInfo(guVar);
                return false;
            }
        });
    }

    public void f(String str, UserHandle userHandle) {
        HashSet hashSet = new HashSet(1);
        hashSet.add(str);
        com.android.launcher3.util.k c2 = com.android.launcher3.util.k.c(hashSet, userHandle);
        this.pD.jz().e(c2);
        b(c2);
    }

    public void c(final HashSet<aa> hashSet) {
        a(true, new c() { // from class: com.android.launcher3.Workspace.16
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if ((aaVar instanceof bb) && (view instanceof BubbleTextView) && hashSet.contains(aaVar)) {
                    ((BubbleTextView) view).S(false);
                } else if ((view instanceof PendingAppWidgetHostView) && (aaVar instanceof af) && hashSet.contains(aaVar)) {
                    ((PendingAppWidgetHostView) view).mj();
                }
                return false;
            }
        });
    }

    public void i(final ArrayList<af> arrayList) {
        AppWidgetProviderInfo appWidgetInfo;
        if (arrayList.isEmpty()) {
            return;
        }
        a aVar = new a(arrayList, this.pD.jx());
        af afVar = arrayList.get(0);
        if (afVar.ac(1)) {
            appWidgetInfo = com.android.launcher3.compat.b.am(this.pD).c(afVar.Cm, afVar.yl);
        } else {
            appWidgetInfo = com.android.launcher3.compat.b.am(this.pD).getAppWidgetInfo(afVar.Cl);
        }
        if (appWidgetInfo != null) {
            aVar.run();
        } else {
            a(false, new c() { // from class: com.android.launcher3.Workspace.17
                @Override // com.android.launcher3.Workspace.c
                public boolean evaluate(aa aaVar, View view) {
                    if (!(view instanceof PendingAppWidgetHostView) || !arrayList.contains(aaVar)) {
                        return false;
                    }
                    ((af) aaVar).Co = 100;
                    ((PendingAppWidgetHostView) view).mj();
                    return false;
                }
            });
        }
    }

    protected void az(boolean z) {
        int defaultPage = getDefaultPage();
        if (!nm() && getNextPage() != defaultPage) {
            if (z) {
                ar(defaultPage);
            } else {
                setCurrentPage(defaultPage);
            }
        }
        View childAt = getChildAt(defaultPage);
        if (childAt != null) {
            childAt.requestFocus();
        }
    }

    protected void ab(boolean z) {
        if (ni()) {
            int v = v(-301L);
            if (z) {
                ar(v);
            } else {
                setCurrentPage(v);
            }
            View childAt = getChildAt(v);
            if (childAt != null) {
                childAt.requestFocus();
            }
        }
        nq();
    }

    protected void aA(boolean z) {
        CellLayout servicePage = getServicePage();
        if (servicePage != null) {
            int indexOfChild = indexOfChild(servicePage);
            if (z) {
                ar(indexOfChild);
            } else {
                setCurrentPage(indexOfChild);
            }
            View childAt = getChildAt(indexOfChild);
            if (childAt != null) {
                childAt.requestFocus();
            }
        }
    }

    protected void aB(boolean z) {
        CellLayout servantPage = getServantPage();
        if (servantPage != null) {
            int indexOfChild = indexOfChild(servantPage);
            if (z) {
                ar(indexOfChild);
            } else {
                setCurrentPage(indexOfChild);
            }
            View childAt = getChildAt(indexOfChild);
            if (childAt != null) {
                childAt.requestFocus();
            }
        }
    }

    @Override // com.android.launcher3.PagedView
    protected String getPageIndicatorDescription() {
        return getResources().getString(ba.q.all_apps_button_label);
    }

    @Override // com.android.launcher3.PagedView
    protected String getCurrentPageDescription() {
        if (ni() && getNextPage() == 0) {
            return this.KI;
        }
        return aB(this.FP != -1 ? this.FP : this.FN);
    }

    private String aB(int i) {
        int nj = nj();
        int childCount = getChildCount() - nj;
        int indexOf = this.Kw.indexOf(-201L);
        if (indexOf >= 0 && childCount > 1) {
            if (i == indexOf) {
                return getContext().getString(ba.q.workspace_new_page);
            }
            childCount--;
        }
        if (childCount == 0) {
            return getContext().getString(ba.q.all_apps_home_button_label);
        }
        return getContext().getString(ba.q.workspace_scroll_format, Integer.valueOf((i + 1) - nj), Integer.valueOf(childCount));
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
        fVar.afm = aaVar.tN;
        fVar.afn = aaVar.tO;
        fVar.alG = getCurrentPage();
        fVar2.containerType = 1;
        if (aaVar.tH == -101) {
            fVar.zh = aaVar.zh;
            fVar2.containerType = 2;
        } else if (aaVar.tH >= 0) {
            fVar2.containerType = 3;
        }
    }

    private class a implements ae.a, Runnable {
        private final ae MA;
        private final ArrayList<af> Mz;
        private final Handler mHandler = new Handler();
        private boolean MB = true;

        a(ArrayList<af> arrayList, ae aeVar) {
            this.Mz = arrayList;
            this.MA = aeVar;
            this.MA.a(this);
            this.mHandler.postDelayed(this, ResumeUtils.dka);
        }

        @Override // java.lang.Runnable
        public void run() {
            this.MA.b(this);
            this.mHandler.removeCallbacks(this);
            if (this.MB) {
                this.MB = false;
                Workspace.this.a(false, new c() { // from class: com.android.launcher3.Workspace.a.1
                    @Override // com.android.launcher3.Workspace.c
                    public boolean evaluate(aa aaVar, View view) {
                        if ((view instanceof PendingAppWidgetHostView) && a.this.Mz.contains(aaVar)) {
                            Workspace.this.pD.a(view, aaVar, false);
                            Workspace.this.pD.b((af) aaVar);
                        }
                        return false;
                    }
                });
            }
        }

        @Override // com.android.launcher3.ae.a
        public void kf() {
            run();
        }
    }

    private class e extends AnimatorListenerAdapter implements ValueAnimator.AnimatorUpdateListener {
        private e() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            Workspace.this.LL = valueAnimator.getAnimatedFraction();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            if (Workspace.this.KX == State.SPRING_LOADED) {
                Workspace.this.mZ();
            }
            Workspace.this.LL = 0.0f;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            Workspace.this.nu();
        }
    }

    public void nE() {
        a(false, new c() { // from class: com.android.launcher3.Workspace.18
            @Override // com.android.launcher3.Workspace.c
            public boolean evaluate(aa aaVar, View view) {
                if (view instanceof FolderIcon) {
                    bjm.d("workspace notifyFolderIconTypeChanged");
                    ((FolderIcon) view).qq();
                }
                Workspace.this.invalidate();
                return false;
            }
        });
    }

    protected boolean nF() {
        return getServicePage() != null;
    }

    protected int nG() {
        return v(-1001L);
    }

    public boolean nH() {
        return nF() && getNextPage() == nG();
    }

    @Override // com.android.launcher3.PagedView, android.view.View
    public void scrollTo(int i, int i2) {
        if (nF() && nm() && i < am(1)) {
            return;
        }
        super.scrollTo(i, i2);
    }

    public void e(@NonNull CellLayout cellLayout) {
        ArrayList arrayList = new ArrayList();
        ShortcutAndWidgetContainer shortcutsAndWidgets = cellLayout.getShortcutsAndWidgets();
        for (int i = 0; i < shortcutsAndWidgets.getChildCount(); i++) {
            View childAt = shortcutsAndWidgets.getChildAt(i);
            if (childAt.getTag() instanceof aa) {
                arrayList.add((aa) childAt.getTag());
            }
        }
        long c2 = c(cellLayout);
        int v = v(c2);
        this.Kv.remove(c2);
        this.Kw.remove(Long.valueOf(c2));
        removeView(cellLayout);
        if (v < 0) {
            return;
        }
        if (v >= getChildCount() && v > 0) {
            v--;
        }
        ar(v);
        LauncherModel.a(this.pD, this.Kw);
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            aa aaVar = (aa) it.next();
            if (aaVar instanceof af) {
                this.pD.a((View) null, aaVar, true);
            }
        }
        if (!arrayList.isEmpty()) {
            this.pD.jz().a(arrayList);
        }
        if (ns() && !mJ() && this.Kv.containsKey(-200L)) {
            CellLayout cellLayout2 = this.Kv.get(-200L);
            if (cellLayout2 instanceof MimikkoCellLayout) {
                ((MimikkoCellLayout) cellLayout2).setState(MimikkoCellLayout.State.EDIT_ADD_SERVANT);
            }
        }
    }

    public void y(long j) {
        bjm.d(TAG, "stripTargetEmptyScreen screenId=" + j);
        if (j == 1000 || j < 0 || u(j) == null || j == bf.ak(getContext())) {
            return;
        }
        CellLayout u = u(j);
        if (u.getShortcutsAndWidgets().getChildCount() > 0) {
            return;
        }
        int v = v(j);
        int nextPage = getNextPage();
        this.Kv.remove(j);
        this.Kw.remove(Long.valueOf(j));
        removeView(u);
        if (v < nextPage) {
            nextPage--;
        } else if (v == nextPage && v >= getChildCount() && v > 0) {
            nextPage--;
        }
        ar(nextPage);
        LauncherModel.a(this.pD, this.Kw);
    }

    @Override // com.android.launcher3.PagedView, android.view.ViewGroup, android.view.ViewParent
    public boolean requestChildRectangleOnScreen(View view, Rect rect, boolean z) {
        int ai = ai(indexOfChild(view));
        if (ai == nG()) {
            return false;
        }
        if (ai == this.FN && this.FR.isFinished()) {
            return false;
        }
        ar(ai);
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void b(@NonNull final c cVar) {
        final ArrayList<Pair> arrayList = new ArrayList();
        a(true, new c() { // from class: com.android.launcher3.-$$Lambda$Workspace$oJ3fU2Ew1ErnrcVzfN4OLmxkACg
            @Override // com.android.launcher3.Workspace.c
            public final boolean evaluate(aa aaVar, View view) {
                boolean a2;
                a2 = Workspace.a(Workspace.c.this, arrayList, aaVar, view);
                return a2;
            }
        });
        for (Pair pair : arrayList) {
            this.pD.a((View) pair.second, (aa) pair.first, true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(c cVar, List list, aa aaVar, View view) {
        if (!cVar.evaluate(aaVar, view)) {
            return false;
        }
        list.add(new Pair(aaVar, view));
        return false;
    }
}
