package com.android.launcher3.folder;

import com.android.launcher3.config.FeatureFlags;

/**
 * Closed preview positions recovered from L3's GridFolderIconLayoutRule.
 * Slots are physical, row-major and independent of how many icons are visible.
 */
final class ClassicFolderPreviewLayoutRule implements FolderIcon.PreviewLayoutRule {
    private static final int SIDE = 3;
    static final int MAX_ITEMS = SIDE * SIDE;

    private final int requestedInset;
    private final int requestedGap;
    private float intrinsicSize = 1;
    private float inset;
    private float stride;
    private float scale = 1;

    ClassicFolderPreviewLayoutRule(int inset, int gap) {
        requestedInset = Math.max(0, inset);
        requestedGap = Math.max(0, gap);
    }

    static boolean usesGrid() {
        return !FeatureFlags.LAUNCHER3_LEGACY_FOLDER_ICON;
    }

    static boolean isPreviewRank(int rank) {
        return rank >= 0 && rank < MAX_ITEMS;
    }

    @Override
    public void init(int availableSpace, float intrinsicIconSize, boolean rtl) {
        // L3 records RTL but leaves the physical slot order unchanged. Only clamp
        // insets on undersized transient measurements, not on a normal preview.
        float side = Math.max(1, availableSpace);
        intrinsicSize = Float.isFinite(intrinsicIconSize) && intrinsicIconSize >= 1
                ? intrinsicIconSize : 1;
        inset = Math.min(requestedInset, (side - 1) / 2);
        float inner = side - 2 * inset;
        float gap = Math.min(requestedGap, (inner - 1) / 2);
        float cell = (inner - 2 * gap) / SIDE;
        stride = cell + gap;
        scale = cell / intrinsicSize;
    }

    @Override
    public PreviewItemDrawingParams computePreviewItemDrawingParams(int index, int numItems,
            PreviewItemDrawingParams params) {
        // Slot nine is the stock drop landing point for an item outside the
        // visible preview. It is not a fourth rendered row.
        int slot = Math.max(0, Math.min(index, MAX_ITEMS));
        float x = inset + (slot % SIDE) * stride;
        float y = inset + (slot / SIDE) * stride;
        if (params == null) return new PreviewItemDrawingParams(x, y, scale, 0);
        params.update(x, y, scale);
        return params;
    }

    @Override public float scaleForItem(int index, int count) { return scale; }
    @Override public float getIconSize() { return intrinsicSize; }
    @Override public int maxNumItems() { return MAX_ITEMS; }
    @Override public boolean clipToBackground() { return true; }
    @Override public boolean hasEnterExitIndices() { return true; }
    @Override public int getExitIndex() { return 0; }
    @Override public int getEnterIndex() { return 0; }
}
