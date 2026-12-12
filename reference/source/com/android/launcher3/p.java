package com.android.launcher3;

import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.CellLayout;
import com.android.launcher3.ba;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.folder.FolderPagedView;
import com.tencent.bugly.beta.tinker.TinkerReport;

/* compiled from: FocusHelper.java */
/* loaded from: classes.dex */
public class p {
    private static final boolean DEBUG = false;
    private static final String TAG = "FocusHelper";

    /* compiled from: FocusHelper.java */
    public static class a implements View.OnKeyListener {
        private final Folder wQ;

        public a(Folder folder) {
            this.wQ = folder;
        }

        @Override // android.view.View.OnKeyListener
        public boolean onKey(View view, int i, KeyEvent keyEvent) {
            boolean bE = com.android.launcher3.util.g.bE(i);
            if (keyEvent.getAction() == 1) {
                return bE;
            }
            if (!(view.getParent() instanceof ShortcutAndWidgetContainer)) {
                return false;
            }
            ShortcutAndWidgetContainer shortcutAndWidgetContainer = (ShortcutAndWidgetContainer) view.getParent();
            CellLayout cellLayout = (CellLayout) shortcutAndWidgetContainer.getParent();
            int indexOfChild = shortcutAndWidgetContainer.indexOfChild(view);
            FolderPagedView folderPagedView = (FolderPagedView) cellLayout.getParent();
            int indexOfChild2 = folderPagedView.indexOfChild(cellLayout);
            int pageCount = folderPagedView.getPageCount();
            boolean b = bf.b(view.getResources());
            int[][] g = com.android.launcher3.util.g.g(cellLayout);
            int a = com.android.launcher3.util.g.a(i, g, indexOfChild, indexOfChild2, pageCount, b);
            if (a == -1) {
                b(i, view);
                return bE;
            }
            View view2 = null;
            switch (a) {
                case com.android.launcher3.util.g.amq /* -10 */:
                case com.android.launcher3.util.g.amp /* -9 */:
                    int i2 = indexOfChild2 + 1;
                    ShortcutAndWidgetContainer a2 = p.a(folderPagedView, i2);
                    if (a2 != null) {
                        folderPagedView.ar(i2);
                        view2 = com.android.launcher3.util.g.a(a2, view, a);
                        break;
                    }
                    break;
                case com.android.launcher3.util.g.amo /* -8 */:
                    int i3 = indexOfChild2 + 1;
                    ShortcutAndWidgetContainer a3 = p.a(folderPagedView, i3);
                    if (a3 != null) {
                        folderPagedView.ar(i3);
                        view2 = a3.i(0, 0);
                        break;
                    }
                    break;
                case com.android.launcher3.util.g.amn /* -7 */:
                    view2 = folderPagedView.getLastItem();
                    break;
                case -6:
                    view2 = cellLayout.i(0, 0);
                    break;
                case -5:
                case -2:
                    int i4 = indexOfChild2 - 1;
                    ShortcutAndWidgetContainer a4 = p.a(folderPagedView, i4);
                    if (a4 != null) {
                        int i5 = ((CellLayout.LayoutParams) view.getLayoutParams()).tO;
                        folderPagedView.ar(i4);
                        view2 = a4.i((a == -5) ^ a4.mq() ? 0 : g.length - 1, i5);
                        break;
                    }
                    break;
                case -4:
                    int i6 = indexOfChild2 - 1;
                    ShortcutAndWidgetContainer a5 = p.a(folderPagedView, i6);
                    if (a5 != null) {
                        folderPagedView.ar(i6);
                        view2 = a5.i(g.length - 1, g[0].length - 1);
                        break;
                    }
                    break;
                case -3:
                    int i7 = indexOfChild2 - 1;
                    ShortcutAndWidgetContainer a6 = p.a(folderPagedView, i7);
                    if (a6 != null) {
                        folderPagedView.ar(i7);
                        view2 = a6.i(0, 0);
                        break;
                    }
                    break;
                default:
                    view2 = shortcutAndWidgetContainer.getChildAt(a);
                    break;
            }
            if (view2 != null) {
                view2.requestFocus();
                p.a(i, view);
            } else {
                b(i, view);
            }
            return bE;
        }

        public void b(int i, View view) {
            if (i == 20) {
                this.wQ.YB.requestFocus();
                p.a(i, view);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x00c1  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x00cf  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x00e2  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0116  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0123  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0165  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static boolean a(View view, int i, KeyEvent keyEvent) {
        int[][] g;
        int i2;
        int[][] a2;
        int childCount;
        int a3;
        int i3 = i;
        boolean bE = com.android.launcher3.util.g.bE(i);
        if (keyEvent.getAction() == 1 || !bE) {
            return bE;
        }
        k gT = Launcher.S(view.getContext()).gT();
        Workspace workspace = (Workspace) view.getRootView().findViewById(ba.j.workspace);
        ShortcutAndWidgetContainer shortcutAndWidgetContainer = (ShortcutAndWidgetContainer) view.getParent();
        CellLayout cellLayout = (CellLayout) shortcutAndWidgetContainer.getParent();
        int nextPage = workspace.getNextPage();
        int childCount2 = workspace.getChildCount();
        int indexOfChild = shortcutAndWidgetContainer.indexOfChild(view);
        int i4 = ((CellLayout.LayoutParams) cellLayout.getShortcutsAndWidgets().getChildAt(indexOfChild).getLayoutParams()).tN;
        CellLayout cellLayout2 = (CellLayout) workspace.getChildAt(nextPage);
        if (cellLayout2 == null) {
            return bE;
        }
        ShortcutAndWidgetContainer shortcutsAndWidgets = cellLayout2.getShortcutsAndWidgets();
        View view2 = null;
        int[][] iArr = (int[][]) null;
        if (i3 == 19 && !gT.ih()) {
            a2 = com.android.launcher3.util.g.a(cellLayout2, cellLayout, gT);
            childCount = indexOfChild + shortcutsAndWidgets.getChildCount();
        } else if (i3 == 21 && gT.ih()) {
            a2 = com.android.launcher3.util.g.a(cellLayout2, cellLayout, gT);
            childCount = indexOfChild + shortcutsAndWidgets.getChildCount();
        } else {
            if (i3 == 22 && gT.ih()) {
                i3 = 93;
                g = iArr;
                shortcutAndWidgetContainer = null;
            } else {
                g = com.android.launcher3.util.g.g(cellLayout);
            }
            i2 = indexOfChild;
            a3 = com.android.launcher3.util.g.a(i3, g, i2, nextPage, childCount2, bf.b(view.getResources()));
            switch (a3) {
                case com.android.launcher3.util.g.amq /* -10 */:
                case com.android.launcher3.util.g.amp /* -9 */:
                    int i5 = nextPage + 1;
                    workspace.ar(i5);
                    CellLayout cellLayout3 = (CellLayout) workspace.ah(i5);
                    if ((cellLayout3 == null || cellLayout3.getShortcutsAndWidgets().getChildAt(0) == null || !((CellLayout.LayoutParams) cellLayout3.getShortcutsAndWidgets().getChildAt(0).getLayoutParams()).tV) ? false : true) {
                        workspace.ah(i5).requestFocus();
                        break;
                    }
                    break;
                case com.android.launcher3.util.g.amo /* -8 */:
                    int i6 = nextPage + 1;
                    shortcutAndWidgetContainer = a(workspace, i6);
                    view2 = shortcutAndWidgetContainer.getChildAt(0);
                    workspace.ar(i6);
                    break;
                case -5:
                case -2:
                    int i7 = nextPage - 1;
                    workspace.ar(i7);
                    CellLayout cellLayout4 = (CellLayout) workspace.ah(i7);
                    if (cellLayout4.getShortcutsAndWidgets() != null && cellLayout4.getShortcutsAndWidgets().getChildAt(0) != null && ((CellLayout.LayoutParams) cellLayout4.getShortcutsAndWidgets().getChildAt(0).getLayoutParams()).tV) {
                        workspace.ah(i7).requestFocus();
                        break;
                    }
                    break;
                case -4:
                    int i8 = nextPage - 1;
                    shortcutAndWidgetContainer = a(workspace, i8);
                    view2 = shortcutAndWidgetContainer.getChildAt(shortcutAndWidgetContainer.getChildCount() - 1);
                    workspace.ar(i8);
                    break;
                case -3:
                    int i9 = nextPage - 1;
                    shortcutAndWidgetContainer = a(workspace, i9);
                    view2 = shortcutAndWidgetContainer.getChildAt(0);
                    workspace.ar(i9);
                    break;
            }
            if (shortcutAndWidgetContainer == shortcutsAndWidgets && a3 >= shortcutsAndWidgets.getChildCount()) {
                a3 -= shortcutsAndWidgets.getChildCount();
            }
            if (shortcutAndWidgetContainer != null) {
                if (view2 == null && a3 >= 0) {
                    view2 = shortcutAndWidgetContainer.getChildAt(a3);
                }
                if (view2 != null) {
                    view2.requestFocus();
                    a(i3, view);
                }
            }
            return bE;
        }
        g = a2;
        i2 = childCount;
        shortcutAndWidgetContainer = shortcutsAndWidgets;
        a3 = com.android.launcher3.util.g.a(i3, g, i2, nextPage, childCount2, bf.b(view.getResources()));
        switch (a3) {
        }
        if (shortcutAndWidgetContainer == shortcutsAndWidgets) {
            a3 -= shortcutsAndWidgets.getChildCount();
        }
        if (shortcutAndWidgetContainer != null) {
        }
        return bE;
    }

    /* JADX WARN: Code restructure failed: missing block: B:27:0x00c5, code lost:
    
        if (r19 == 19) goto L68;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static boolean b(View view, int i, KeyEvent keyEvent) {
        int[][] g;
        boolean bE = com.android.launcher3.util.g.bE(i);
        if (keyEvent.getAction() == 1 || !bE) {
            return bE;
        }
        k gT = Launcher.S(view.getContext()).gT();
        ShortcutAndWidgetContainer shortcutAndWidgetContainer = (ShortcutAndWidgetContainer) view.getParent();
        CellLayout cellLayout = (CellLayout) shortcutAndWidgetContainer.getParent();
        Workspace workspace = (Workspace) cellLayout.getParent();
        ViewGroup viewGroup = (ViewGroup) workspace.getParent();
        View view2 = (ViewGroup) viewGroup.findViewById(ba.j.drop_target_bar);
        Hotseat hotseat = (Hotseat) viewGroup.findViewById(ba.j.hotseat);
        int indexOfChild = shortcutAndWidgetContainer.indexOfChild(view);
        int indexOfChild2 = workspace.indexOfChild(cellLayout);
        int childCount = workspace.getChildCount();
        CellLayout cellLayout2 = (CellLayout) hotseat.getChildAt(0);
        ShortcutAndWidgetContainer shortcutsAndWidgets = cellLayout2.getShortcutsAndWidgets();
        if (i == 20 && !gT.ih()) {
            g = com.android.launcher3.util.g.a(cellLayout, cellLayout2, gT);
        } else if (i == 22 && gT.ih()) {
            g = com.android.launcher3.util.g.a(cellLayout, cellLayout2, gT);
        } else {
            g = com.android.launcher3.util.g.g(cellLayout);
        }
        int a2 = com.android.launcher3.util.g.a(i, g, indexOfChild, indexOfChild2, childCount, bf.b(view.getResources()));
        boolean b = bf.b(view.getResources());
        CellLayout cellLayout3 = (CellLayout) workspace.getChildAt(indexOfChild2);
        switch (a2) {
            case com.android.launcher3.util.g.amq /* -10 */:
            case -2:
                int i2 = a2 == -10 ? indexOfChild2 + 1 : indexOfChild2 - 1;
                int i3 = ((CellLayout.LayoutParams) view.getLayoutParams()).tO;
                ShortcutAndWidgetContainer a3 = a(workspace, i2);
                if (a3 != null) {
                    CellLayout cellLayout4 = (CellLayout) a3.getParent();
                    int a4 = com.android.launcher3.util.g.a(i, com.android.launcher3.util.g.c(cellLayout4, cellLayout4.getCountX(), i3), 100, i2, childCount, bf.b(view.getResources()));
                    if (a4 != -8) {
                        if (a4 == -4) {
                            view2 = a(workspace, cellLayout2, indexOfChild2, b);
                            break;
                        } else {
                            view2 = a3.getChildAt(a4);
                            break;
                        }
                    } else {
                        view2 = b(workspace, cellLayout2, indexOfChild2, b);
                        break;
                    }
                }
                view2 = null;
                break;
            case com.android.launcher3.util.g.amp /* -9 */:
            case -5:
                int i4 = a2 == -5 ? indexOfChild2 - 1 : indexOfChild2 + 1;
                int i5 = ((CellLayout.LayoutParams) view.getLayoutParams()).tO;
                ShortcutAndWidgetContainer a5 = a(workspace, i4);
                if (a5 != null) {
                    int a6 = com.android.launcher3.util.g.a(i, com.android.launcher3.util.g.c((CellLayout) a5.getParent(), -1, i5), 100, i4, childCount, bf.b(view.getResources()));
                    if (a6 != -8) {
                        if (a6 == -4) {
                            view2 = a(workspace, cellLayout2, indexOfChild2, b);
                            break;
                        } else {
                            view2 = a5.getChildAt(a6);
                            break;
                        }
                    } else {
                        view2 = b(workspace, cellLayout2, indexOfChild2, b);
                        break;
                    }
                }
                view2 = null;
                break;
            case com.android.launcher3.util.g.amo /* -8 */:
                view2 = b(workspace, cellLayout2, indexOfChild2, b);
                break;
            case com.android.launcher3.util.g.amn /* -7 */:
                view2 = b(cellLayout3, b);
                if (view2 == null) {
                    view2 = b(cellLayout2, b);
                    break;
                }
                break;
            case -6:
                view2 = a(cellLayout3, b);
                if (view2 == null) {
                    view2 = a(cellLayout2, b);
                    break;
                }
                break;
            case -4:
                view2 = a(workspace, cellLayout2, indexOfChild2, b);
                break;
            case -3:
                int i6 = indexOfChild2 - 1;
                view2 = a((CellLayout) workspace.getChildAt(i6), b);
                if (view2 == null) {
                    view2 = a(cellLayout2, b);
                    workspace.ar(i6);
                    break;
                }
                break;
            case -1:
                break;
            default:
                if (a2 >= 0 && a2 < shortcutAndWidgetContainer.getChildCount()) {
                    view2 = shortcutAndWidgetContainer.getChildAt(a2);
                    break;
                } else {
                    if (shortcutAndWidgetContainer.getChildCount() <= a2 && a2 < shortcutAndWidgetContainer.getChildCount() + shortcutsAndWidgets.getChildCount()) {
                        view2 = shortcutsAndWidgets.getChildAt(a2 - shortcutAndWidgetContainer.getChildCount());
                        break;
                    }
                    view2 = null;
                    break;
                }
                break;
        }
        if (view2 != null) {
            view2.requestFocus();
            a(i, view);
        }
        return bE;
    }

    static ShortcutAndWidgetContainer a(ViewGroup viewGroup, int i) {
        return ((CellLayout) viewGroup.getChildAt(i)).getShortcutsAndWidgets();
    }

    static void a(int i, View view) {
        switch (i) {
            case 19:
            case 92:
            case 122:
                view.playSoundEffect(2);
                break;
            case 20:
            case 93:
            case TinkerReport.KEY_APPLIED_DEXOPT_FORMAT /* 123 */:
                view.playSoundEffect(4);
                break;
            case 21:
                view.playSoundEffect(1);
                break;
            case 22:
                view.playSoundEffect(3);
                break;
        }
    }

    private static View a(Workspace workspace, CellLayout cellLayout, int i, boolean z) {
        int i2 = i - 1;
        if (i2 < 0) {
            return null;
        }
        View b = b((CellLayout) workspace.getChildAt(i2), z);
        if (b != null) {
            return b;
        }
        View b2 = b(cellLayout, z);
        workspace.ar(i2);
        return b2;
    }

    private static View b(Workspace workspace, CellLayout cellLayout, int i, boolean z) {
        int i2 = i + 1;
        if (i2 >= workspace.getPageCount()) {
            return null;
        }
        View a2 = a((CellLayout) workspace.getChildAt(i2), z);
        if (a2 != null) {
            return a2;
        }
        View a3 = a(cellLayout, z);
        workspace.ar(i2);
        return a3;
    }

    private static View a(CellLayout cellLayout, boolean z) {
        int countX = cellLayout.getCountX();
        for (int i = 0; i < cellLayout.getCountY(); i++) {
            int i2 = z ? -1 : 1;
            for (int i3 = z ? countX - 1 : 0; i3 >= 0 && i3 < countX; i3 += i2) {
                View i4 = cellLayout.i(i3, i);
                if (i4 != null && i4.isFocusable()) {
                    return i4;
                }
            }
        }
        return null;
    }

    private static View b(CellLayout cellLayout, boolean z) {
        int countX = cellLayout.getCountX();
        for (int countY = cellLayout.getCountY() - 1; countY >= 0; countY--) {
            int i = z ? 1 : -1;
            for (int i2 = z ? 0 : countX - 1; i2 >= 0 && i2 < countX; i2 += i) {
                View i3 = cellLayout.i(i2, countY);
                if (i3 != null && i3.isFocusable()) {
                    return i3;
                }
            }
        }
        return null;
    }
}
