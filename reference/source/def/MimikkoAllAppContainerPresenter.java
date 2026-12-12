/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayf
 * 原始类名 : MimikkoAllAppContainerPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ayf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoSearchBar;
import def.MimikkoAllAppContainerPresenter;
import DoubleSupplier.reactivex.functions.Consumer;
import java.util.List;

/* compiled from: MimikkoAllAppContainerPresenter.java */
/* loaded from: classes.dex */
public class MimikkoAllAppContainerPresenter {
    private com.mimikko.mimikkoui.launcher3.customization.a ckN;
    private aye cmQ;
    private MimikkoAllAppsContainerView.a cmR;
    private MimikkoSearchBar.a cmS = new AnonymousClass1();
    private ayd cml;

    /* compiled from: MimikkoAllAppContainerPresenter.java */
    /* renamed from: def.ayf$1, reason: invalid class name */
    /* loaded from: classes3.dex */
    class AnonymousClass1 implements MimikkoSearchBar.a {
        AnonymousClass1() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void ay(List list) throws Exception {
            ayf.this.cmR.av(list);
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoSearchBar.a
        public void ajx() {
            ayf.this.a((Consumer<List<com.mimikko.mimikkoui.launcher3.customization.apphider.b>>) new Consumer() { // from class: def.-$$Lambda$ayf$1$PiERq-jnd7UPQCGpE3wTxXXHXkY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ayf.AnonymousClass1.this.ay((List) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void ax(List list) throws Exception {
            ayf.this.cmR.aw(list);
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoSearchBar.a
        public void ajy() {
            ayf.this.a((Consumer<List<com.mimikko.mimikkoui.launcher3.customization.apphider.b>>) new Consumer() { // from class: def.-$$Lambda$ayf$1$yv3omdE8AtIl1xR5okxGSEBzBdA
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ayf.AnonymousClass1.this.ax((List) obj);
                }
            });
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoSearchBar.a
        public void ajz() {
            final String newFolderTitle = ayf.this.cml.getNewFolderTitle();
            ayf.this.a((Consumer<List<com.mimikko.mimikkoui.launcher3.customization.apphider.b>>) new Consumer() { // from class: def.-$$Lambda$ayf$1$feptwrfpqfRznQ4-WzF9A030UkI
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ayf.AnonymousClass1.this.c(newFolderTitle, (List) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void c(String str, List list) throws Exception {
            ayf.this.cmR.b(str, list);
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoSearchBar.a
        public void ajA() {
            atr.XL().eA("/apphider/password").cn(ayf.this.ckN.getActivity());
        }
    }

    public ayf(ayd aydVar, com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        this.ckN = aVar;
        this.cml = aydVar;
        this.cmQ = aydVar.getSearchBar();
        this.cmQ.setSearchBarMode(1);
        this.cmQ.setRightIconClickCallback(this.cmS);
        aydVar.setColumnsPerRow(com.mimikko.mimikkoui.launcher3.customization.allapps.e.ajr().ajt());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Consumer<List<com.mimikko.mimikkoui.launcher3.customization.apphider.b>> consumer) {
        this.ckN.ac(false);
        this.cmQ.setSearchBarMode(1);
        this.cml.setAppListMode(1);
        List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> selectedInfos = this.cml.getSelectedInfos();
        if (selectedInfos == null || selectedInfos.size() < 1) {
            return;
        }
        try {
            consumer.accept(selectedInfos);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void setAppListSelectedCallback(MimikkoAllAppsContainerView.a aVar) {
        this.cmR = aVar;
    }

    public void ajF() {
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    public void onDetachedFromWindow() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIg, XW = EventThread.MAIN_THREAD)
    public void lo(int i) {
        if (i == 8) {
            this.cml.setAppListMode(4);
            this.cmQ.setSearchBarMode(8);
            return;
        }
        if (i == 4) {
            this.cml.setAppListMode(12);
            this.cmQ.setSearchBarMode(4);
        } else if (i == 16) {
            this.cml.setAppListMode(4);
            this.cmQ.setSearchBarMode(16);
        } else if (i == 1) {
            this.cml.setAppListMode(1);
            this.cmQ.setSearchBarMode(1);
        }
    }
}
