package com.android.launcher3;

import android.appwidget.AppWidgetHostView;
import android.content.ComponentName;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.android.launcher3.ba;
import def.gt;
import java.util.ArrayList;

/* compiled from: DeviceProfile.java */
/* loaded from: classes.dex */
public class k {
    public static final boolean uS = false;
    private static final float vd = 0.14f;
    private static final float ve = 2.0f;
    public gt rF;
    public final y uT;
    public final boolean uU;
    public final boolean uV;
    public final boolean uW;
    public final boolean uX;
    public final boolean uY;
    public final int uZ;
    public int vA;
    public int vB;
    public int vC;
    public int vD;
    public int vE;
    public int vF;
    public int vG;
    public int vH;
    public int vI;
    public int vJ;
    public int vK;
    public int vL;
    public int vM;
    public int vN;
    public int vO;
    public int vP;
    public int vQ;
    public int vR;
    public int vS;
    public int vT;
    public int vU;
    public int vV;
    public int vW;
    public int vX;
    public int vY;
    public int vZ;
    public final int va;
    public final int vb;
    public final int vc;
    private final int vf;
    private final int vg;
    private final int vh;
    private final int vi;
    private final float vj;
    private int vk;
    private final int vl;
    public final int vm;
    public final int vn;
    public final int vo;
    public final Rect vp;
    private final int vq;
    private final int vr;
    public float vs;
    public final int vt;
    private int vu;
    private final int vv;
    private final int vw;
    private final int vx;
    public int vy;
    public int vz;
    public int wa;
    public int wb;
    public int wc;
    public float wd;
    public int wf;
    public final PointF we = new PointF(1.0f, 1.0f);
    private Rect wg = new Rect();
    private ArrayList<a> mListeners = new ArrayList<>();

    /* compiled from: DeviceProfile.java */
    public interface a {
        void gY();
    }

    public k(Context context, y yVar, Point point, Point point2, int i, int i2, boolean z) {
        int dimensionPixelSize;
        this.uT = yVar;
        this.uY = z;
        Resources resources = context.getResources();
        DisplayMetrics displayMetrics = resources.getDisplayMetrics();
        this.uU = resources.getBoolean(ba.e.is_tablet);
        this.uV = resources.getBoolean(ba.e.is_large_tablet);
        this.uW = (this.uU || this.uV) ? false : true;
        this.uX = resources.getBoolean(ba.e.hotseat_transpose_layout_with_orientation);
        Context e = e(context, ih() ? 2 : 1);
        Resources resources2 = e.getResources();
        this.vp = AppWidgetHostView.getDefaultPaddingForWidget(e, new ComponentName(e.getPackageName(), getClass().getName()), null);
        this.vo = resources2.getDimensionPixelSize(ba.g.dynamic_grid_edge_margin);
        this.vl = ih() ? 0 : this.vo;
        this.vm = resources2.getDimensionPixelSize(ba.g.dynamic_grid_cell_layout_padding);
        this.vn = resources2.getDimensionPixelSize(ba.g.dynamic_grid_cell_layout_bottom_padding);
        this.vu = resources2.getDimensionPixelSize(ba.g.dynamic_grid_min_page_indicator_size);
        this.vv = resources2.getDimensionPixelSize(ba.g.dynamic_grid_page_indicator_land_left_nav_bar_gutter_width);
        this.vw = resources2.getDimensionPixelSize(ba.g.dynamic_grid_page_indicator_land_right_nav_bar_gutter_width);
        this.vx = resources2.getDimensionPixelSize(ba.g.all_apps_caret_workspace_offset);
        this.vq = resources2.getDimensionPixelSize(ba.g.dynamic_grid_workspace_page_spacing);
        this.vr = resources2.getDimensionPixelSize(ba.g.dynamic_grid_workspace_top_padding);
        this.vf = resources2.getDimensionPixelSize(ba.g.dynamic_grid_overview_min_icon_zone_height);
        this.vg = resources2.getDimensionPixelSize(ba.g.dynamic_grid_overview_max_icon_zone_height);
        this.vh = resources2.getDimensionPixelSize(ba.g.dynamic_grid_overview_bar_item_width);
        this.vi = resources2.getDimensionPixelSize(ba.g.dynamic_grid_overview_bar_spacer_width);
        this.vj = resources2.getInteger(ba.k.config_dynamic_grid_overview_icon_zone_percentage) / 100.0f;
        this.vB = resources2.getDimensionPixelSize(ba.g.dynamic_grid_icon_drawable_padding);
        this.wf = resources2.getDimensionPixelSize(ba.g.dynamic_grid_drop_target_size);
        this.vt = resources2.getDimensionPixelSize(ba.g.dynamic_grid_min_spring_loaded_space);
        this.vE = resources2.getDimensionPixelSize(ba.g.dynamic_grid_cell_padding_x);
        this.vQ = resources2.getDimensionPixelSize(ba.g.dynamic_grid_hotseat_top_padding);
        this.vR = resources2.getDimensionPixelSize(ba.g.dynamic_grid_hotseat_bottom_padding);
        this.vT = resources2.getDimensionPixelSize(ba.g.dynamic_grid_hotseat_land_left_nav_bar_right_padding);
        this.vV = resources2.getDimensionPixelSize(ba.g.dynamic_grid_hotseat_land_right_nav_bar_right_padding);
        this.vS = resources2.getDimensionPixelSize(ba.g.dynamic_grid_hotseat_land_left_nav_bar_left_padding);
        this.vU = resources2.getDimensionPixelSize(ba.g.dynamic_grid_hotseat_land_right_nav_bar_left_padding);
        if (ih()) {
            dimensionPixelSize = bf.a(yVar.yO, displayMetrics);
        } else {
            dimensionPixelSize = resources2.getDimensionPixelSize(ba.g.dynamic_grid_hotseat_size) + this.vQ + this.vR;
        }
        this.vP = dimensionPixelSize;
        this.uZ = i;
        this.va = i2;
        if (z) {
            this.vb = point2.x;
            this.vc = point.y;
        } else {
            this.vb = point.x;
            this.vc = point2.y;
        }
        this.wc = resources2.getDimensionPixelSize(ba.g.mimikko_all_apps_radio_icon_size);
        a(displayMetrics, resources2);
        Float.compare(Math.max(this.uZ, this.va) / Math.min(this.uZ, this.va), 2.0f);
        L(e);
        this.rF = new gt(e, this.vy);
    }

    k a(Context context, Point point) {
        point.set(Math.min(this.vb, point.x), Math.min(this.vc, point.y));
        k kVar = new k(context, this.uT, point, point, point.x, point.y, this.uY);
        kVar.hZ();
        kVar.we.set(kVar.ic().x / ic().x, kVar.ic().y / ic().y);
        return kVar;
    }

    public void a(a aVar) {
        if (this.mListeners.contains(aVar)) {
            return;
        }
        this.mListeners.add(aVar);
    }

    public void b(a aVar) {
        if (this.mListeners.contains(aVar)) {
            this.mListeners.remove(aVar);
        }
    }

    public Rect getInsets() {
        return this.wg;
    }

    private void hZ() {
        this.vz = 0;
        this.vA = 0;
        this.vD = this.vy;
        this.vW = this.wa + this.wb + bf.D(this.wd) + (this.wb * (ih() ? 2 : 1) * 2);
    }

    private void L(Context context) {
        this.vZ = ((int) (this.vy * (1.0f - (context.getResources().getInteger(ba.k.config_allAppsButtonPaddingPercent) / 100.0f)))) - context.getResources().getDimensionPixelSize(ba.g.all_apps_button_scale_down);
    }

    private void a(DisplayMetrics displayMetrics, Resources resources) {
        a(1.0f, resources, displayMetrics);
        float f = this.vD * this.uT.numRows;
        float f2 = this.vc - id().y;
        if (f > f2) {
            a(f2 / f, resources, displayMetrics);
        }
        c(displayMetrics, resources);
        b(displayMetrics, resources);
    }

    private void b(DisplayMetrics displayMetrics, Resources resources) {
        this.vk = bf.a(65.0f, displayMetrics);
    }

    private void a(float f, Resources resources, DisplayMetrics displayMetrics) {
        this.vy = (int) (bf.a(ih() ? this.uT.yP : this.uT.yO, displayMetrics) * f * this.uT.yT);
        this.vz = (int) (bf.b(this.uT.yS, displayMetrics) * f * this.uT.yU);
        this.vA = (int) (this.vB * f);
        this.vD = this.vy + this.vA + bf.D(this.vz);
        int i = (ic().y - this.vD) / 2;
        if (this.vA > i && !ih() && !im()) {
            this.vD -= this.vA - i;
            this.vA = i;
        }
        this.vC = this.vy + this.vA;
        this.wd = this.vz;
        this.wa = this.vy;
        this.wb = this.vA;
        this.vW = ic().y;
        if (ih()) {
            hZ();
        }
        if (ih()) {
            this.vP = this.vy;
        }
        this.vO = this.vy;
        if (!ih()) {
            this.vs = Math.min(resources.getInteger(ba.k.config_workspaceSpringLoadShrinkPercentage) / 100.0f, 1.0f - ((this.wf + this.vt) / (((this.vc - this.vP) - this.vu) - this.vr)));
        } else {
            this.vs = resources.getInteger(ba.k.config_workspaceSpringLoadShrinkPercentage) / 100.0f;
        }
        this.vG = this.vy;
        this.vF = (this.vG - this.vy) / 2;
        this.vH = resources.getDimensionPixelSize(ba.g.folder_preview_padding);
        this.vI = resources.getDimensionPixelSize(ba.g.folder_preview_items_padding);
    }

    private void c(DisplayMetrics displayMetrics, Resources resources) {
        int dimensionPixelSize = resources.getDimensionPixelSize(ba.g.folder_label_padding_top) + resources.getDimensionPixelSize(ba.g.folder_label_padding_bottom) + bf.D(resources.getDimension(ba.g.folder_label_text_size));
        a(1.0f, displayMetrics, resources);
        int i = this.vo;
        float min = Math.min(((this.vb - id().x) - i) / (this.vJ * this.uT.numFolderColumns), ((this.vc - id().y) - i) / ((this.vK * this.uT.numFolderRows) + dimensionPixelSize));
        if (min < 1.0f) {
            a(min, displayMetrics, resources);
        }
    }

    private void a(float f, DisplayMetrics displayMetrics, Resources resources) {
        this.vL = (int) (bf.a(this.uT.yO, displayMetrics) * f * this.uT.yT);
        this.vM = (int) (resources.getDimensionPixelSize(ba.g.folder_child_text_size) * f * this.uT.yU);
        int D = bf.D(this.vM);
        int dimensionPixelSize = (int) (resources.getDimensionPixelSize(ba.g.folder_cell_x_padding) * f);
        this.vJ = this.vL + (dimensionPixelSize * 2);
        this.vK = this.vL + (((int) (resources.getDimensionPixelSize(ba.g.folder_cell_y_padding) * f)) * 2) + D;
        this.vN = Math.max(0, ((this.vK - this.vL) - D) / 3);
    }

    public void d(Rect rect) {
        this.wg.set(rect);
    }

    public void ia() {
        int i = this.uT.numColumns;
        this.vY = i;
        this.vX = i;
    }

    public Point ib() {
        int i;
        if (ih()) {
            return new Point(this.wf, this.vc - (this.vo * 2));
        }
        if (this.uU) {
            i = (((ij() - (this.vo * 2)) - (this.uT.numColumns * this.vC)) / ((this.uT.numColumns + 1) * 2)) + this.vo;
        } else {
            i = this.vl - this.vp.right;
        }
        return new Point(this.vb - (i * 2), this.wf);
    }

    public Point ic() {
        Point point = new Point();
        Point id = id();
        point.x = n((this.vb - id.x) - (this.vm * 2), this.uT.numColumns);
        point.y = o((this.vc - id.y) - this.vn, this.uT.numRows);
        return point;
    }

    public Point id() {
        Rect e = e(null);
        return new Point(e.left + e.right, e.top + e.bottom);
    }

    public Rect e(Rect rect) {
        if (rect == null) {
            rect = new Rect();
        }
        if (ih()) {
            if (this.wg.left > 0) {
                rect.set(this.wg.left + this.vv, 0, ((this.vP + this.vT) + this.vS) - this.wg.left, this.vo);
            } else {
                rect.set(this.vw, 0, this.vP + this.vV + this.vU, this.vo);
            }
        } else {
            int i = this.vP + this.vu;
            if (this.uU) {
                int ij = ij();
                int ik = ik();
                int min = ((int) Math.min(Math.max(0, ij - ((this.uT.numColumns * this.vC) + ((this.uT.numColumns - 1) * this.vC))), ij * vd)) / 2;
                int max = Math.max(0, ((((ik - this.vr) - i) - ((this.uT.numRows * 2) * this.vD)) - this.vQ) - this.vR) / 2;
                rect.set(min, this.vr + max, min, i + max);
            } else {
                rect.set(this.vl, this.vr, this.vl, i);
            }
        }
        return rect;
    }

    public Rect ie() {
        if (ih()) {
            return new Rect(this.wg.left + this.wf + this.vo, this.wg.top, ((this.wg.left + this.vb) - this.vP) - this.vo, this.wg.top + this.vc);
        }
        return new Rect(this.wg.left, this.wg.top + this.wf + this.vo, this.wg.left + this.vb, (((this.wg.top + this.vc) - this.vP) - this.vu) - this.vo);
    }

    /* renamed from: if, reason: not valid java name */
    private int m10if() {
        if (ih() || this.uV) {
            return this.vq;
        }
        return Math.max(this.vq, e(null).left + 1);
    }

    public int ig() {
        return bf.c(this.vk, this.vf, this.vg);
    }

    public static int n(int i, int i2) {
        return i / i2;
    }

    public static int o(int i, int i2) {
        return i / i2;
    }

    public boolean ih() {
        return this.uY && this.uX;
    }

    boolean ii() {
        return ih() || this.uV;
    }

    private int a(ViewGroup viewGroup) {
        int i = 0;
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            if (viewGroup.getChildAt(i2).getVisibility() != 8) {
                i++;
            }
        }
        return i;
    }

    public void b(Launcher launcher, boolean z) {
        boolean ih = ih();
        Point ib = ib();
        DropTargetBar jw = launcher.jw();
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) jw.getLayoutParams();
        layoutParams.width = ib.x;
        layoutParams.height = ib.y;
        layoutParams.topMargin = this.wg.top + this.vo;
        jw.setLayoutParams(layoutParams);
        PagedView pagedView = (PagedView) launcher.findViewById(ba.j.workspace);
        Rect e = e(null);
        pagedView.setPadding(e.left, e.top, e.right, e.bottom);
        pagedView.setPageSpacing(m10if());
        Hotseat hotseat = (Hotseat) launcher.findViewById(ba.j.hotseat);
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) hotseat.getLayoutParams();
        int round = Math.round(((ij() / this.uT.numColumns) - (ij() / this.uT.numHotseatIcons)) / 2.0f);
        if (ih) {
            int i = this.wg.left > 0 ? this.vT : this.vV;
            int i2 = this.wg.left > 0 ? this.vS : this.vU;
            layoutParams2.gravity = 5;
            layoutParams2.width = this.vP + this.wg.left + this.wg.right + i2 + i;
            layoutParams2.height = -1;
            hotseat.getLayout().setPadding(this.wg.left + this.vm + i2, this.wg.top, this.wg.right + this.vm + i, e.bottom + this.vn);
        } else if (this.uU) {
            layoutParams2.gravity = 80;
            layoutParams2.width = -1;
            layoutParams2.height = this.vP + this.wg.bottom;
            hotseat.getLayout().setPadding(e.left + round + this.vm, this.vQ, round + e.right + this.vm, this.vR + this.wg.bottom + this.vn);
        } else {
            layoutParams2.gravity = 80;
            layoutParams2.width = -1;
            layoutParams2.height = this.vP + this.wg.bottom;
            hotseat.getLayout().setPadding(e.left + round + this.vm, this.vQ + ((this.vD - this.vy) / 2), round + e.right + this.vm, this.vR + this.wg.bottom + this.vn);
        }
        hotseat.setLayoutParams(layoutParams2);
        View findViewById = launcher.findViewById(ba.j.page_indicator);
        if (findViewById != null) {
            FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) findViewById.getLayoutParams();
            if (ih()) {
                if (this.wg.left > 0) {
                    layoutParams3.leftMargin = this.wg.left;
                } else {
                    layoutParams3.leftMargin = this.vx;
                }
                layoutParams3.bottomMargin = e.bottom;
            } else {
                layoutParams3.gravity = 81;
                layoutParams3.height = this.vu;
                layoutParams3.bottomMargin = this.vP + this.wg.bottom;
            }
            findViewById.setLayoutParams(layoutParams3);
        }
        ViewGroup jv = launcher.jv();
        if (jv != null) {
            int a2 = a(jv);
            int i3 = (this.vh * a2) + ((a2 - 1) * this.vi);
            FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) jv.getLayoutParams();
            layoutParams4.width = Math.min(this.vb, i3);
            layoutParams4.height = ig();
            layoutParams4.bottomMargin = this.wg.bottom;
            jv.setLayoutParams(layoutParams4);
        }
        if (z) {
            for (int size = this.mListeners.size() - 1; size >= 0; size--) {
                this.mListeners.get(size).gY();
            }
        }
    }

    private int ij() {
        if (this.uY) {
            return Math.max(this.uZ, this.va);
        }
        return Math.min(this.uZ, this.va);
    }

    private int ik() {
        if (this.uY) {
            return Math.min(this.uZ, this.va);
        }
        return Math.max(this.uZ, this.va);
    }

    public int S(int i) {
        switch (i) {
            case 0:
                return this.vD;
            case 1:
                return this.vO;
            case 2:
                return this.vK;
            case 3:
                return this.vD;
            default:
                return 0;
        }
    }

    public final int[] il() {
        if (this.uW && !ih()) {
            return new int[]{0, 0};
        }
        Rect e = e(null);
        return new int[]{e.left - this.wg.left, e.right + this.wg.left};
    }

    public boolean im() {
        return (this == this.uT.yV || this == this.uT.yW) ? false : true;
    }

    public boolean n(float f) {
        return !im() && ((this.wg.left == 0 && (f > ((float) this.vo) ? 1 : (f == ((float) this.vo) ? 0 : -1)) < 0) || (this.wg.right == 0 && (f > ((float) (this.uZ - this.vo)) ? 1 : (f == ((float) (this.uZ - this.vo)) ? 0 : -1)) > 0));
    }

    public int in() {
        return this.vW + (this.wc / 2);
    }

    private static Context e(Context context, int i) {
        Configuration configuration = new Configuration(context.getResources().getConfiguration());
        configuration.orientation = i;
        return context.createConfigurationContext(configuration);
    }
}
