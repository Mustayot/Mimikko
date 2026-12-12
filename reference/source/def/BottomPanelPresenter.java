/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayu
 * 原始类名 : BottomPanelPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ayu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.view.View;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.launcher3.customization.overpanel.CellBottomPanel;
import com.mimikko.mimikkoui.launcher3.customization.overpanel.b;
import java.util.ArrayList;
import java.util.List;

/* compiled from: BottomPanelPresenter.java */
/* loaded from: classes3.dex */
public class BottomPanelPresenter implements CellBottomPanel.a, ayv {
    private static final int crA = 3;
    public static final int crB = 0;
    public static final int crC = 1;
    public static final int crD = 2;
    public static final int crE = 3;
    public static final int crF = 4;
    public static final int crG = 6;
    public static final int crH = 7;
    public static final int crI = 8;
    public static final int crJ = 11;
    public static final int crK = 9;
    public static final int crL = 10;
    private static final int crz = 6;
    private Context context;
    private CellBottomPanel crM;
    private boolean crN = false;
    private b.a crO = new ArchTaskExecutor.a() { // from class: def.ayu.1
        @Override // com.mimikko.mimikkoui.launcher3.customization.overpanel.b.a
        public void v(View view, int i) {
            if (i == 2) {
                ayu.this.crk.setWidgetButton(view);
            }
        }
    };
    private com.mimikko.mimikkoui.launcher3.customization.a crk;

    @Override // def.ayv
    public void by(int i, int i2) {
    }

    public ayu(Context context, CellBottomPanel cellBottomPanel) {
        this.context = context;
        this.crM = cellBottomPanel;
    }

    @Override // def.ayv
    public void a(com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        this.crk = aVar;
        this.crM.setAdapter(alR());
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.overpanel.CellBottomPanel.a
    public void t(View view, int i) {
        switch (i) {
            case 0:
                atr.XL().eA("/launcher_settings/help/main").cn(this.context);
                break;
            case 2:
                this.crk.onClickAddWidgetButton(view);
                break;
            case 3:
                atr.XL().eA("/launcher_settings/main").cn(this.context);
                break;
            case 4:
                atr.XL().eA("/checkin/sign").cn(this.context);
                break;
            case 6:
                com.mimikko.common.utils.eventbus.a.XT().h(atf.bIg, (Object) 4);
                this.crk.dA(true);
                break;
            case 7:
                com.mimikko.common.utils.eventbus.a.XT().h(atf.bIg, (Object) 16);
                this.crk.dA(true);
                break;
            case 8:
                this.crk.getActivity().startActivity(new Intent("android.settings.SETTINGS"));
                break;
            case 11:
                atr.XL().eA("/apphider/password").cn(this.crk.getActivity());
                break;
        }
    }

    private List<com.mimikko.mimikkoui.launcher3.customization.overpanel.c> alP() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new com.mimikko.mimikkoui.launcher3.customization.overpanel.c(lN(ba.q.bottom_panel_widgets), ba.h.ic_entry_widget, 1, 2));
        arrayList.add(new com.mimikko.mimikkoui.launcher3.customization.overpanel.c(lN(ba.q.bottom_panel_desktop_setting), ba.h.ic_entry_desktop_setting, 2, 3));
        arrayList.add(new com.mimikko.mimikkoui.launcher3.customization.overpanel.c(lN(ba.q.bottom_panel_sign), ba.h.ic_entry_sign, 3, 4));
        arrayList.add(new com.mimikko.mimikkoui.launcher3.customization.overpanel.c(lN(ba.q.bottom_panel_hide_apps), ba.h.ic_bottom_panel_entry_hide_apps, 4, 11));
        arrayList.add(new com.mimikko.mimikkoui.launcher3.customization.overpanel.c(lN(ba.q.bottom_panel_system_setting), ba.h.ic_system_setting_26dp, 5, 8));
        arrayList.add(new com.mimikko.mimikkoui.launcher3.customization.overpanel.c(lN(ba.q.bottom_panel_help), ba.h.ic_top_menu_help_26dp, 6, 0));
        return arrayList;
    }

    private String lN(int i) {
        return this.context.getResources().getString(i);
    }

    private List<com.mimikko.mimikkoui.launcher3.customization.overpanel.c> alQ() {
        throw new UnsupportedOperationException("Not implement !");
    }

    private com.mimikko.mimikkoui.launcher3.customization.overpanel.a alR() {
        com.mimikko.mimikkoui.launcher3.customization.overpanel.b bVar = new com.mimikko.mimikkoui.launcher3.customization.overpanel.b(this.context, this, alP());
        bVar.a(this.crO);
        bVar.bx(3, 6);
        return bVar;
    }
}
