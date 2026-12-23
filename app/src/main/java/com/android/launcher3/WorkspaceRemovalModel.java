package com.android.launcher3;

import android.content.Context;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.model.BgDataModel;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Synchronizes the loaded native model after one ordinary removal is durable. */
final class WorkspaceRemovalModel {
    private WorkspaceRemovalModel() {}

    static boolean apply(LauncherModel model, LauncherModel.Callbacks owner, Context context,
            long screen, Map<Long, WorkspacePageRemovalStore.Row> expected, List<Long> previousOrder) {
        // The worker owns mutations. Preserve LauncherModel.startLoader's lock order when
        // a UI thread tries to take a new snapshot of workspace data.
        synchronized (model.mLock) {
            if (model.getCallback() != owner || !model.isModelLoaded()
                    || model.mIsLoaderTaskRunning) return false;
            BgDataModel data = LauncherModel.sBgDataModel;
            synchronized (data) {
                if (screen <= 0 || !data.workspaceScreens.equals(previousOrder)
                        || !data.workspaceScreens.contains(screen)) return false;

                List<ItemInfo> children = new ArrayList<>();
                List<ItemInfo> roots = new ArrayList<>();
                for (ItemInfo item : data.itemsIdMap) {
                    boolean onPage = item.container == Favorites.CONTAINER_DESKTOP
                            && item.screenId == screen;
                    WorkspacePageRemovalStore.Row parent = expected.get(item.container);
                    boolean inFolder = parent != null && parent.type == Favorites.ITEM_TYPE_FOLDER;
                    WorkspacePageRemovalStore.Row row = expected.get(item.id);
                    if (onPage || inFolder) {
                        if (row == null || !row.equals(WorkspacePageRemoval.row(item))) return false;
                        (onPage ? roots : children).add(item);
                    } else if (row != null) return false;
                }
                if (children.size() + roots.size() != expected.size()) return false;

                try {
                    data.removeItem(context, children);
                    data.removeItem(context, roots);
                    data.workspaceScreens.remove(Long.valueOf(screen));
                    return true;
                } catch (RuntimeException unavailable) {
                    return false; // The committed store remains authoritative; rebind from it.
                }
            }
        }
    }
}
