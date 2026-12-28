package com.android.launcher3.allapps;

import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.support.v7.widget.RecyclerView;
import android.util.TypedValue;
import android.view.View;

import com.android.launcher3.AppInfo;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.Launcher;

import java.util.List;

/** Draws each classic section heading beside its first live icon, not as another grid row. */
final class DrawerGridSectionDecoration extends RecyclerView.ItemDecoration {
    private final AlphabeticalAppsList mApps;
    private final Launcher mLauncher;
    private final Paint mPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    DrawerGridSectionDecoration(AlphabeticalAppsList apps, Launcher launcher) {
        mApps = apps;
        mLauncher = launcher;
        mPaint.setTextAlign(Paint.Align.CENTER);
        mPaint.setTextSize(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, 20,
                launcher.getResources().getDisplayMetrics()));
        TypedArray theme = launcher.obtainStyledAttributes(new int[] {android.R.attr.textColorPrimary});
        try {
            mPaint.setColor(theme.getColor(0, Color.WHITE));
        } finally {
            theme.recycle();
        }
    }

    @Override
    public void onDrawOver(Canvas canvas, RecyclerView parent, RecyclerView.State state) {
        if (mApps.hasFilter()) return;
        int gutter = parent.getPaddingStart();
        if (gutter <= 0) return;
        int left = parent.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL
                ? parent.getWidth() - gutter : 0;
        float x = left + gutter * .5f;
        int save = canvas.save();
        canvas.clipRect(left, 0, left + gutter, parent.getHeight());
        List<AlphabeticalAppsList.AdapterItem> items = mApps.getAdapterItems();
        for (int i = 0; i < parent.getChildCount(); i++) {
            View child = parent.getChildAt(i);
            int position = parent.getChildAdapterPosition(child);
            if (!(child instanceof BubbleTextView) || position < 0 || position >= items.size()) continue;
            AlphabeticalAppsList.AdapterItem item = items.get(position);
            if (!item.startsSection || item.sectionName == null || item.sectionName.isEmpty()
                    || !(child.getTag() instanceof AppInfo) || item.appInfo != child.getTag()) continue;
            float centerY = child.getTop() + child.getTranslationY() + child.getPaddingTop()
                    + mLauncher.getDeviceProfile().allAppsIconSizePx * .5f;
            canvas.drawText(item.sectionName, x,
                    centerY - (mPaint.ascent() + mPaint.descent()) * .5f, mPaint);
        }
        canvas.restoreToCount(save);
    }
}
