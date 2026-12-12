package com.android.launcher3.accessibility;

import android.annotation.TargetApi;
import android.app.AlertDialog;
import android.appwidget.AppWidgetProviderInfo;
import android.content.DialogInterface;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import com.android.launcher3.AppWidgetResizeFrame;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.CellLayout;
import com.android.launcher3.DeleteDropTarget;
import com.android.launcher3.InfoDropTarget;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherAppWidgetHostView;
import com.android.launcher3.UninstallDropTarget;
import com.android.launcher3.Workspace;
import com.android.launcher3.aa;
import com.android.launcher3.af;
import com.android.launcher3.av;
import com.android.launcher3.ba;
import com.android.launcher3.bb;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.m;
import com.android.launcher3.popup.PopupContainerWithArrow;
import com.android.launcher3.q;
import java.util.ArrayList;
import java.util.List;

@TargetApi(21)
/* loaded from: classes.dex */
public class LauncherAccessibilityDelegate extends View.AccessibilityDelegate implements b.a {
    private static final String TAG = "LauncherAccessibilityDelegate";
    protected final SparseArray<AccessibilityNodeInfo.AccessibilityAction> Nm = new SparseArray<>();
    private a Nn = null;
    final Launcher pD;
    protected static final int REMOVE = ba.j.action_remove;
    protected static final int INFO = ba.j.action_info;
    protected static final int Nh = ba.j.action_uninstall;
    protected static final int Ni = ba.j.action_add_to_workspace;
    protected static final int MOVE = ba.j.action_move;
    protected static final int Nj = ba.j.action_move_to_workspace;
    protected static final int Nk = ba.j.action_resize;
    public static final int Nl = ba.j.action_deep_shortcuts;

    public enum DragType {
        ICON,
        FOLDER,
        WIDGET
    }

    public static class a {
        public DragType Nt;
        public aa Nu;
        public View Nv;
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void a(m.a aVar, com.android.launcher3.dragndrop.d dVar) {
    }

    public LauncherAccessibilityDelegate(Launcher launcher) {
        this.pD = launcher;
        this.Nm.put(REMOVE, new AccessibilityNodeInfo.AccessibilityAction(REMOVE, launcher.getText(ba.q.remove_drop_target_label)));
        this.Nm.put(INFO, new AccessibilityNodeInfo.AccessibilityAction(INFO, launcher.getText(ba.q.app_info_drop_target_label)));
        this.Nm.put(Nh, new AccessibilityNodeInfo.AccessibilityAction(Nh, launcher.getText(ba.q.uninstall_drop_target_label)));
        this.Nm.put(Ni, new AccessibilityNodeInfo.AccessibilityAction(Ni, launcher.getText(ba.q.action_add_to_workspace)));
        this.Nm.put(MOVE, new AccessibilityNodeInfo.AccessibilityAction(MOVE, launcher.getText(ba.q.action_move)));
        this.Nm.put(Nj, new AccessibilityNodeInfo.AccessibilityAction(Nj, launcher.getText(ba.q.action_move_to_workspace)));
        this.Nm.put(Nk, new AccessibilityNodeInfo.AccessibilityAction(Nk, launcher.getText(ba.q.action_resize)));
        this.Nm.put(Nl, new AccessibilityNodeInfo.AccessibilityAction(Nl, launcher.getText(ba.q.action_deep_shortcut)));
    }

    @Override // android.view.View.AccessibilityDelegate
    public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
        a(view, accessibilityNodeInfo, false);
    }

    public void a(View view, AccessibilityNodeInfo accessibilityNodeInfo, boolean z) {
        if (view.getTag() instanceof aa) {
            aa aaVar = (aa) view.getTag();
            if (!z && com.android.launcher3.shortcuts.a.s(aaVar)) {
                accessibilityNodeInfo.addAction(this.Nm.get(Nl));
            }
            if (DeleteDropTarget.b(aaVar)) {
                accessibilityNodeInfo.addAction(this.Nm.get(REMOVE));
            }
            if (UninstallDropTarget.a(view.getContext(), aaVar)) {
                accessibilityNodeInfo.addAction(this.Nm.get(Nh));
            }
            if (InfoDropTarget.a(view.getContext(), aaVar)) {
                accessibilityNodeInfo.addAction(this.Nm.get(INFO));
            }
            if (!z && ((aaVar instanceof bb) || (aaVar instanceof af) || (aaVar instanceof q))) {
                accessibilityNodeInfo.addAction(this.Nm.get(MOVE));
                if (aaVar.tH >= 0) {
                    accessibilityNodeInfo.addAction(this.Nm.get(Nj));
                } else if ((aaVar instanceof af) && !a(view, (af) aaVar).isEmpty()) {
                    accessibilityNodeInfo.addAction(this.Nm.get(Nk));
                }
            }
            if ((aaVar instanceof com.android.launcher3.e) || (aaVar instanceof av)) {
                accessibilityNodeInfo.addAction(this.Nm.get(Ni));
            }
        }
    }

    @Override // android.view.View.AccessibilityDelegate
    public boolean performAccessibilityAction(View view, int i, Bundle bundle) {
        if ((view.getTag() instanceof aa) && a(view, (aa) view.getTag(), i)) {
            return true;
        }
        return super.performAccessibilityAction(view, i, bundle);
    }

    public boolean a(final View view, final aa aaVar, int i) {
        if (i == REMOVE) {
            DeleteDropTarget.a(this.pD, aaVar, view);
            return true;
        }
        if (i == INFO) {
            InfoDropTarget.a(aaVar, this.pD, (UninstallDropTarget.a) null);
            return true;
        }
        if (i == Nh) {
            return UninstallDropTarget.a(this.pD, aaVar);
        }
        if (i == MOVE) {
            c(view, aaVar);
        } else {
            if (i == Ni) {
                final int[] iArr = new int[2];
                final long a2 = a(aaVar, iArr);
                this.pD.a(true, new Runnable() { // from class: com.android.launcher3.accessibility.LauncherAccessibilityDelegate.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (aaVar instanceof com.android.launcher3.e) {
                            bb gI = ((com.android.launcher3.e) aaVar).gI();
                            LauncherAccessibilityDelegate.this.pD.jz().d(gI, -100L, a2, iArr[0], iArr[1]);
                            ArrayList arrayList = new ArrayList();
                            arrayList.add(gI);
                            LauncherAccessibilityDelegate.this.pD.a((List<aa>) arrayList, true);
                        } else if (aaVar instanceof av) {
                            av avVar = (av) aaVar;
                            Workspace jt = LauncherAccessibilityDelegate.this.pD.jt();
                            jt.ar(jt.v(a2));
                            LauncherAccessibilityDelegate.this.pD.a(avVar, -100L, a2, iArr, avVar.spanX, avVar.spanY);
                        }
                        LauncherAccessibilityDelegate.this.aH(ba.q.item_added_to_workspace);
                    }
                });
                return true;
            }
            if (i == Nj) {
                Folder g = Folder.g(this.pD);
                g.close(true);
                bb bbVar = (bb) aaVar;
                g.getInfo().c(bbVar, false);
                int[] iArr2 = new int[2];
                this.pD.jz().c(bbVar, -100L, a(aaVar, iArr2), iArr2[0], iArr2[1]);
                new Handler().post(new Runnable() { // from class: com.android.launcher3.accessibility.LauncherAccessibilityDelegate.2
                    @Override // java.lang.Runnable
                    public void run() {
                        ArrayList arrayList = new ArrayList();
                        arrayList.add(aaVar);
                        LauncherAccessibilityDelegate.this.pD.a((List<aa>) arrayList, true);
                        LauncherAccessibilityDelegate.this.aH(ba.q.item_moved);
                    }
                });
            } else {
                if (i != Nk) {
                    return i == Nl && PopupContainerWithArrow.e((BubbleTextView) view) != null;
                }
                final af afVar = (af) aaVar;
                final ArrayList<Integer> a3 = a(view, afVar);
                CharSequence[] charSequenceArr = new CharSequence[a3.size()];
                for (int i2 = 0; i2 < a3.size(); i2++) {
                    charSequenceArr[i2] = this.pD.getText(a3.get(i2).intValue());
                }
                new AlertDialog.Builder(this.pD).setTitle(ba.q.action_resize).setItems(charSequenceArr, new DialogInterface.OnClickListener() { // from class: com.android.launcher3.accessibility.LauncherAccessibilityDelegate.3
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        LauncherAccessibilityDelegate.this.a(((Integer) a3.get(i3)).intValue(), view, afVar);
                        dialogInterface.dismiss();
                    }
                }).show();
                return true;
            }
        }
        return false;
    }

    private ArrayList<Integer> a(View view, af afVar) {
        ArrayList<Integer> arrayList = new ArrayList<>();
        AppWidgetProviderInfo appWidgetInfo = ((LauncherAppWidgetHostView) view).getAppWidgetInfo();
        if (appWidgetInfo == null) {
            return arrayList;
        }
        CellLayout cellLayout = (CellLayout) view.getParent().getParent();
        if ((appWidgetInfo.resizeMode & 1) != 0) {
            if (cellLayout.b(afVar.tN + afVar.spanX, afVar.tO, 1, afVar.spanY) || cellLayout.b(afVar.tN - 1, afVar.tO, 1, afVar.spanY)) {
                arrayList.add(Integer.valueOf(ba.q.action_increase_width));
            }
            if (afVar.spanX > afVar.zf && afVar.spanX > 1) {
                arrayList.add(Integer.valueOf(ba.q.action_decrease_width));
            }
        }
        if ((appWidgetInfo.resizeMode & 2) != 0) {
            if (cellLayout.b(afVar.tN, afVar.tO + afVar.spanY, afVar.spanX, 1) || cellLayout.b(afVar.tN, afVar.tO - 1, afVar.spanX, 1)) {
                arrayList.add(Integer.valueOf(ba.q.action_increase_height));
            }
            if (afVar.spanY > afVar.zg && afVar.spanY > 1) {
                arrayList.add(Integer.valueOf(ba.q.action_decrease_height));
            }
        }
        return arrayList;
    }

    void a(int i, View view, af afVar) {
        CellLayout.LayoutParams layoutParams = (CellLayout.LayoutParams) view.getLayoutParams();
        CellLayout cellLayout = (CellLayout) view.getParent().getParent();
        cellLayout.c(view);
        if (i == ba.q.action_increase_width) {
            if ((view.getLayoutDirection() == 1 && cellLayout.b(afVar.tN - 1, afVar.tO, 1, afVar.spanY)) || !cellLayout.b(afVar.tN + afVar.spanX, afVar.tO, 1, afVar.spanY)) {
                layoutParams.tN--;
                afVar.tN--;
            }
            layoutParams.tS++;
            afVar.spanX++;
        } else if (i == ba.q.action_decrease_width) {
            layoutParams.tS--;
            afVar.spanX--;
        } else if (i == ba.q.action_increase_height) {
            if (!cellLayout.b(afVar.tN, afVar.tO + afVar.spanY, afVar.spanX, 1)) {
                layoutParams.tO--;
                afVar.tO--;
            }
            layoutParams.tT++;
            afVar.spanY++;
        } else if (i == ba.q.action_decrease_height) {
            layoutParams.tT--;
            afVar.spanY--;
        }
        cellLayout.b(view);
        Rect rect = new Rect();
        AppWidgetResizeFrame.a(this.pD, afVar.spanX, afVar.spanY, rect);
        ((LauncherAppWidgetHostView) view).updateAppWidgetSize(null, rect.left, rect.top, rect.right, rect.bottom);
        view.requestLayout();
        this.pD.jz().m(afVar);
        aD(this.pD.getString(ba.q.widget_resized, new Object[]{Integer.valueOf(afVar.spanX), Integer.valueOf(afVar.spanY)}));
    }

    void aH(int i) {
        aD(this.pD.getResources().getString(i));
    }

    void aD(String str) {
        this.pD.jq().announceForAccessibility(str);
    }

    public boolean nK() {
        return this.Nn != null;
    }

    public a nL() {
        return this.Nn;
    }

    public void a(View view, Rect rect, String str) {
        if (nK()) {
            int[] iArr = new int[2];
            if (rect == null) {
                iArr[0] = view.getWidth() / 2;
                iArr[1] = view.getHeight() / 2;
            } else {
                iArr[0] = rect.centerX();
                iArr[1] = rect.centerY();
            }
            this.pD.jq().b(view, iArr);
            this.pD.jC().c(iArr);
            if (TextUtils.isEmpty(str)) {
                return;
            }
            aD(str);
        }
    }

    public void c(View view, aa aaVar) {
        this.Nn = new a();
        this.Nn.Nu = aaVar;
        this.Nn.Nv = view;
        this.Nn.Nt = DragType.ICON;
        if (aaVar instanceof q) {
            this.Nn.Nt = DragType.FOLDER;
        } else if (aaVar instanceof af) {
            this.Nn.Nt = DragType.WIDGET;
        }
        CellLayout.a aVar = new CellLayout.a(view, aaVar);
        Rect rect = new Rect();
        this.pD.jq().a(view, rect);
        this.pD.jC().E(rect.centerX(), rect.centerY());
        Folder g = Folder.g(this.pD);
        if (g != null && !g.getItemsInReadingOrder().contains(view)) {
            g.close(true);
            g = null;
        }
        this.pD.jC().a(this);
        com.android.launcher3.dragndrop.d dVar = new com.android.launcher3.dragndrop.d();
        dVar.VL = true;
        if (g != null) {
            g.a(aVar.tF, dVar);
        } else {
            this.pD.jt().a(aVar, dVar);
        }
    }

    @Override // com.android.launcher3.dragndrop.b.a
    public void hk() {
        this.pD.jC().b(this);
        this.Nn = null;
    }

    protected long a(aa aaVar, int[] iArr) {
        Workspace jt = this.pD.jt();
        ArrayList<Long> screenOrder = jt.getScreenOrder();
        int currentPage = jt.getCurrentPage();
        long longValue = screenOrder.get(currentPage).longValue();
        boolean a2 = ((CellLayout) jt.ah(currentPage)).a(iArr, aaVar.spanX, aaVar.spanY);
        for (int i = jt.ni(); !a2 && i < screenOrder.size(); i++) {
            longValue = screenOrder.get(i).longValue();
            a2 = ((CellLayout) jt.ah(i)).a(iArr, aaVar.spanX, aaVar.spanY);
        }
        if (a2) {
            return longValue;
        }
        jt.mO();
        long mS = jt.mS();
        if (!jt.u(mS).a(iArr, aaVar.spanX, aaVar.spanY)) {
            Log.wtf(TAG, "Not enough space on an empty screen");
        }
        return mS;
    }
}
