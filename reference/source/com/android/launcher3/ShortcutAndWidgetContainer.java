package com.android.launcher3;

import android.app.WallpaperManager;
import android.content.Context;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.CellLayout;
import com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.MimikkoSpecAppWidgetHostView;

/* loaded from: classes.dex */
public class ShortcutAndWidgetContainer extends ViewGroup {
    static final String TAG = "ShortcutAndWidgetContainer";
    private final int[] In;
    private final WallpaperManager Io;
    private boolean Ip;
    private Launcher pD;
    private final int sY;
    private int sj;
    private int sk;
    private int sn;

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    public ShortcutAndWidgetContainer(Context context, int i) {
        super(context);
        this.In = new int[2];
        this.Ip = false;
        this.pD = Launcher.S(context);
        this.Io = WallpaperManager.getInstance(context);
        this.sY = i;
    }

    public void setCellDimensions(int i, int i2, int i3, int i4) {
        this.sj = i;
        this.sk = i2;
        this.sn = i3;
    }

    public View i(int i, int i2) {
        int childCount = getChildCount();
        for (int i3 = 0; i3 < childCount; i3++) {
            View childAt = getChildAt(i3);
            CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) childAt.getLayoutParams();
            if (layoutParams.tN <= i && i < layoutParams.tN + layoutParams.tS && layoutParams.tO <= i2 && i2 < layoutParams.tO + layoutParams.tT) {
                return childAt;
            }
        }
        return null;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int childCount = getChildCount();
        setMeasuredDimension(View.MeasureSpec.getSize(i), View.MeasureSpec.getSize(i2));
        for (int i3 = 0; i3 < childCount; i3++) {
            View childAt = getChildAt(i3);
            if (childAt.getVisibility() != 8) {
                A(childAt);
            }
        }
    }

    public void setupLp(View view) {
        CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
        if (view instanceof LauncherAppWidgetHostView) {
            k gT = this.pD.gT();
            layoutParams.a(this.sj, this.sk, mq(), this.sn, gT.we.x, gT.we.y);
        } else {
            layoutParams.a(this.sj, this.sk, mq(), this.sn);
        }
    }

    public void setInvertIfRtl(boolean z) {
        this.Ip = z;
    }

    public int getCellContentHeight() {
        return Math.min(getMeasuredHeight(), this.pD.gT().S(this.sY));
    }

    public void A(View view) {
        CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
        if (!layoutParams.tV) {
            k gT = this.pD.gT();
            if ((view instanceof LauncherAppWidgetHostView) || (view instanceof MimikkoSpecAppWidgetHostView)) {
                layoutParams.a(this.sj, this.sk, mq(), this.sn, gT.we.x, gT.we.y);
            } else {
                layoutParams.a(this.sj, this.sk, mq(), this.sn);
                int max = (int) Math.max(0.0f, (layoutParams.height - getCellContentHeight()) / 2.0f);
                int i = this.sY == 0 ? gT.vE : (int) (gT.vo / 2.0f);
                view.setPadding(i, max, i, 0);
            }
        } else {
            layoutParams.x = 0;
            layoutParams.y = 0;
            layoutParams.width = getMeasuredWidth();
            layoutParams.height = getMeasuredHeight();
        }
        view.measure(View.MeasureSpec.makeMeasureSpec(layoutParams.width, 1073741824), View.MeasureSpec.makeMeasureSpec(layoutParams.height, 1073741824));
    }

    public boolean mq() {
        return this.Ip && bf.b(getResources());
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        int childCount = getChildCount();
        for (int i5 = 0; i5 < childCount; i5++) {
            View childAt = getChildAt(i5);
            if (childAt.getVisibility() != 8) {
                CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) childAt.getLayoutParams();
                if (childAt instanceof LauncherAppWidgetHostView) {
                    LauncherAppWidgetHostView launcherAppWidgetHostView = (LauncherAppWidgetHostView) childAt;
                    k gT = this.pD.gT();
                    float f = gT.we.x;
                    float f2 = gT.we.y;
                    launcherAppWidgetHostView.setScaleToFit(Math.min(f, f2));
                    launcherAppWidgetHostView.setTranslationForCentering((-(layoutParams.width - (layoutParams.width * f))) / 2.0f, (-(layoutParams.height - (layoutParams.height * f2))) / 2.0f);
                }
                int i6 = layoutParams.x;
                int i7 = layoutParams.y;
                childAt.layout(i6, i7, layoutParams.width + i6, layoutParams.height + i7);
                if (layoutParams.tX) {
                    layoutParams.tX = false;
                    int[] iArr = this.In;
                    getLocationOnScreen(iArr);
                    this.Io.sendWallpaperCommand(getWindowToken(), "android.home.drop", iArr[0] + i6 + (layoutParams.width / 2), iArr[1] + i7 + (layoutParams.height / 2), 0, null);
                }
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        super.requestChildFocus(view, view2);
        if (view != null) {
            Rect rect = new Rect();
            view.getDrawingRect(rect);
            requestRectangleOnScreen(rect);
        }
    }

    @Override // android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            getChildAt(i).cancelLongPress();
        }
    }
}
