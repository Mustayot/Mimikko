package com.mimikko.mimikkoui.note.ui.list;

import android.app.Activity;
import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.support.v7.content.res.AppCompatResources;
import android.text.TextUtils;
import def.bas;
import def.bat;
import def.bau;
import def.bav;
import def.bay;
import def.bbb;
import def.bbe;
import def.bgl;
import java.util.Iterator;
import java.util.List;

/* compiled from: NoteListPresenter.java */
/* loaded from: classes2.dex */
public class b {
    private static final String TAG = "NoteListPresenter";
    private static final int cAE = 0;
    private static final int cAF = 1;
    private static final int cAG = 2;
    private static final int cAH = 1;
    private static final int cAI = 2;
    private static final int cys = 3;
    private static final int cyt = 4;
    private List<bau> cAP;
    private a cAQ;
    private bat czX;
    private int cAJ = 1;
    private long cAK = -200;
    private long cAL = -1;
    private long cAM = -1;
    private String cAN = null;
    private bau cAO = null;
    private int mMode = 0;
    private String cjd = null;

    public void onDetach() {
    }

    public b(@NonNull a aVar) {
        this.cAQ = aVar;
    }

    public void onAttach(Context context) {
        this.czX = bat.aof();
        this.cAQ.eh(this.mMode == 1);
        this.cAQ.ei(this.mMode == 2);
        setTitle(bbe.o.note_app_name);
    }

    private void setTitle(@NonNull String str) {
        this.cAQ.setTitle(str);
    }

    private void setTitle(@StringRes int i) {
        setTitle(this.cAQ.aoL().getString(i));
    }

    public void refresh() {
        ml(this.mMode);
    }

    public void j(@NonNull bau bauVar) {
        if (bauVar == null) {
            return;
        }
        if (this.mMode == 1 && this.cAL == -1) {
            this.cAL = bauVar.id;
        }
        if (this.mMode != 2) {
            if ((bas.cyj && bauVar.isLocked()) || (this.mMode == 1 && co(bauVar.parentId))) {
                this.cAQ.a(bauVar, bauVar.isFile() ? 3 : 4);
                return;
            } else if (bauVar.isFile()) {
                q(bauVar);
                return;
            }
        } else if (bauVar.aoh() && bauVar.isLocked() && bas.cyj) {
            this.cAQ.a(bauVar, 4);
            return;
        }
        p(bauVar);
    }

    private boolean co(long j) {
        bau ck = this.czX.ck(j);
        if (ck == null) {
            return false;
        }
        if (ck.isLocked()) {
            return true;
        }
        return co(ck.parentId);
    }

    public boolean k(@NonNull bau bauVar) {
        if (this.mMode != 0 || this.cAQ.aoK()) {
            return false;
        }
        bgl.d(TAG, " onItemLongClick model" + bauVar);
        if (!bauVar.aom()) {
            this.cAQ.mj(bbe.o.note_no_operational_tip);
            return false;
        }
        this.cAQ.dismissDialog();
        this.cAQ.g(bauVar);
        return true;
    }

    public void aoR() {
        ml(this.mMode == 0 ? 1 : 0);
    }

    public void aoS() {
        if (this.mMode == 0) {
            if (this.cAJ == 2 || this.cAJ == 3) {
                this.cAQ.aoH();
            }
        }
    }

    public void gX(@NonNull String str) {
        bau d;
        if (TextUtils.isEmpty(str)) {
            this.cAQ.gW("文件夹名称不能为空~");
            return;
        }
        if (this.cAJ == 2) {
            d = this.czX.c(this.cAK, str);
        } else {
            d = this.czX.d(this.cAK, str);
        }
        this.czX.a(d);
        aoW();
    }

    public void l(@NonNull bau bauVar) {
        this.cAQ.h(bauVar);
    }

    public void b(@NonNull bau bauVar, boolean z) {
        if (z && bauVar.isLocked() && bas.cyj) {
            this.cAQ.a(bauVar, 6);
        } else {
            this.cAM = bauVar.id;
            ml(2);
        }
    }

    public void c(@NonNull bau bauVar, boolean z) {
        if (z && bauVar.isLocked() && bas.cyj) {
            this.cAQ.a(bauVar, 7);
        } else {
            this.cAQ.i(bauVar);
        }
    }

    public void m(@NonNull bau bauVar) {
        if (bauVar.isLocked()) {
            this.cAQ.a(bauVar, 2);
            return;
        }
        if (TextUtils.isEmpty(bay.eV(this.cAQ.aoL()))) {
            if (!this.cAQ.Xq()) {
                this.cAQ.gW("阁下,请先登录...");
                return;
            } else {
                this.cAQ.a(bauVar, 1);
                return;
            }
        }
        n(bauVar);
    }

    public void d(@NonNull bau bauVar, boolean z) {
        boolean c;
        if (z && bauVar.isLocked() && bas.cyj) {
            this.cAQ.a(bauVar, 5);
            return;
        }
        if (bauVar.id == -11) {
            c = this.cAP.remove(bauVar);
            bay.k(this.cAQ.aoL(), true);
        } else {
            c = this.czX.c(bauVar);
        }
        if (c) {
            this.cAQ.f(bauVar);
        } else {
            this.cAQ.gW("删除失败了...");
        }
    }

    public void a(@NonNull bau bauVar, String str) {
        if (TextUtils.isEmpty(str)) {
            this.cAQ.mj(bbe.o.note_dir_name_empty);
        } else {
            if (TextUtils.equals(str, bauVar.title)) {
                return;
            }
            bauVar.title = str;
            this.czX.d(bauVar);
            aoW();
        }
    }

    public void doSearch(@NonNull String str) {
        bgl.d(TAG, " doSearch name " + str);
        if (TextUtils.isEmpty(str)) {
            this.cAQ.aod();
            return;
        }
        this.cjd = str;
        this.cAQ.aoe();
        this.cAQ.be(this.czX.gP(str));
    }

    public void aoT() {
        this.czX.a(this.czX.ck(this.cAM), this.cAK);
        ml(0);
        this.cAM = -1L;
    }

    public void aoU() {
        ml(0);
    }

    public void n(@Nullable bau bauVar) {
        if (bauVar != null) {
            if (bauVar.aol() && bauVar.isLocked()) {
                return;
            }
            bauVar.locked = true;
            this.czX.d(bauVar);
            this.cAQ.mi(bbe.o.note_lock_success);
        }
    }

    public void o(@NonNull bau bauVar) {
        bauVar.locked = false;
        this.czX.d(bauVar);
        this.cAQ.mi(bbe.o.note_unlock_success);
    }

    public void ml(int i) {
        bgl.d(TAG, "changeToModeRefresh mode=" + i);
        this.mMode = i;
        this.cAQ.aoD();
        this.cAQ.ei(false);
        this.cAQ.ek(this.mMode != 2);
        aoV();
        apb();
        apc();
        apa();
        this.cAL = -1L;
        if (this.mMode == 0) {
            aoX();
        } else if (this.mMode == 1) {
            aoY();
        } else if (this.mMode == 2) {
            aoZ();
        }
    }

    public void p(@NonNull bau bauVar) {
        if (bauVar.aoh()) {
            b(bauVar, bauVar.id);
            if (this.cAO != null && bauVar.id == this.cAO.id) {
                this.cAK = this.cAO.parentId;
            } else {
                this.cAK = bauVar.id;
            }
            apa();
            aoW();
        }
    }

    public boolean b(@NonNull bav bavVar) {
        String str = this.cAN;
        J(this.cAQ.aoL(), bavVar.id);
        this.cAQ.a(bavVar);
        return !TextUtils.equals(str, bavVar.id);
    }

    public void aoV() {
        this.cAQ.el(this.mMode == 0);
    }

    public boolean kR() {
        if ((this.cAK == -101 || this.cAK == -100 || this.cAK == -200) && (this.mMode == 1 || this.mMode == 2)) {
            if (this.mMode == 1) {
                ml(0);
            } else {
                this.cAQ.gW("当前文件夹已是最顶级");
            }
            return true;
        }
        if (this.cAO == null) {
            return false;
        }
        if (this.mMode == 1 && this.cAK == this.cAL) {
            this.cAL = -1L;
            this.cAK = -200L;
            this.cAO = null;
            doSearch(this.cjd);
            return true;
        }
        this.cAK = this.cAO.parentId;
        b(this.cAO, this.cAK);
        apa();
        aoW();
        return true;
    }

    public void aoM() {
        if (eP(this.cAQ.aoL())) {
            bgl.d(TAG, "pendingAction: note letter changed, letterId = " + this.cAN);
            this.cAQ.a(this.czX.H(this.cAQ.aoL(), this.cAN));
        }
        apd();
        this.mMode = 0;
    }

    private void aoW() {
        List<bau> cj;
        bau e;
        if (this.mMode == 0 && this.cAK == -200) {
            cj = apf();
        } else {
            cj = this.czX.cj(this.cAK);
        }
        if (this.cAK != -200) {
            if (this.cAK == -100 || this.cAK == -101 || this.cAK == -102) {
                e = bbb.e(this.cAQ.aoL(), this.cAK);
            } else {
                e = this.czX.ck(this.cAK);
            }
            this.cAO = e;
            if (e != null) {
                setTitle(e.title);
            }
        } else {
            this.cAO = null;
            if (this.mMode == 2) {
                setTitle(bbe.o.note_text_selection_mvoe_dir);
            } else if (this.mMode == 1) {
                setTitle(bbe.o.note_app_name_search);
            } else {
                setTitle(bbe.o.note_app_name);
            }
        }
        if (this.mMode == 2 && this.cAM != -1) {
            Iterator<bau> it = cj.iterator();
            while (it.hasNext()) {
                if (it.next().id == this.cAM) {
                    it.remove();
                }
            }
        }
        if (cj.size() <= 0) {
            this.cAQ.aoc();
        }
        this.cAQ.be(cj);
    }

    private void aoX() {
        setTitle(bbe.o.note_app_name);
        this.cjd = null;
        aoW();
    }

    private void aoY() {
        setTitle(bbe.o.note_app_name_search);
        this.cAQ.aod();
        this.cAQ.aoG();
        this.cAQ.gV(this.cjd);
        if (TextUtils.isEmpty(this.cjd)) {
            return;
        }
        doSearch(this.cjd);
    }

    private void aoZ() {
        setTitle(bbe.o.note_text_selection_mvoe_dir);
        this.cjd = null;
        this.cAQ.aoE();
        aoW();
    }

    private void apa() {
        this.cAQ.setNavigationIcon((this.mMode == 0 && this.cAK == -200) ? null : AppCompatResources.getDrawable(this.cAQ.aoL(), bbe.h.ic_note_actionbar_back));
    }

    private void apb() {
        this.cAQ.ej(this.mMode == 0 && (this.cAJ == 2 || this.cAJ == 3));
    }

    private void apc() {
        this.cAQ.mh(this.mMode == 1 ? bbe.h.ic_note_menu_file_list : bbe.h.ic_note_menu_search);
    }

    private void b(@NonNull bau bauVar, long j) {
        bgl.d(TAG, " changeCategory mode = " + bauVar);
        int i = 1;
        if (j != -200) {
            i = bauVar.cate == 0 ? 2 : bauVar.cate == 1 ? 3 : 4;
        }
        bgl.d(TAG, " changeCategory cate = " + i + " mCategory = " + this.cAJ);
        if (i == this.cAJ) {
            return;
        }
        this.cAJ = i;
        apb();
    }

    protected void apd() {
        if (this.cAK == -200 || this.cAK == -101 || this.cAK == -100 || this.cAK == -102 || !co(this.cAK)) {
            return;
        }
        this.cAQ.a(null, 9);
    }

    public void ape() {
        long cp;
        do {
            cp = cp(this.cAK);
            bgl.d(TAG, "onVerifyFailed  parentId = " + cp);
            this.cAK = cp;
        } while (cp != -100);
        refresh();
    }

    private long cp(long j) {
        bau ck = this.czX.ck(j);
        if (ck == null) {
            return -100L;
        }
        if (ck.isLocked()) {
            return ck.parentId;
        }
        return cp(ck.parentId);
    }

    private boolean eP(Context context) {
        boolean z;
        if (this.cAN == null) {
            this.cAN = bay.eQ(context);
            z = true;
        } else {
            z = false;
        }
        bav H = this.czX.H(this.cAQ.aoL(), this.cAN);
        if (H != null && (this.cAQ.isVip() || !H.aoq())) {
            return z;
        }
        J(context, bas.cyH);
        return true;
    }

    private void J(Context context, String str) {
        if (TextUtils.equals(str, this.cAN)) {
            return;
        }
        this.cAN = str;
        bay.J(context, str);
    }

    private List<bau> apf() {
        if (this.cAP == null) {
            this.cAP = bbb.eY(this.cAQ.aoL());
        }
        bau bauVar = null;
        for (bau bauVar2 : this.cAP) {
            bauVar2.childNum = this.czX.cl(bauVar2.id);
            if (bauVar2.id == -11) {
                bauVar = bauVar2;
            }
        }
        if (bauVar != null && bay.eR(this.cAQ.aoL())) {
            this.cAP.remove(bauVar);
        }
        return this.cAP;
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x004b, code lost:
    
        if (r0 == (-200)) goto L24;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x005c, code lost:
    
        if (r0 == (-200)) goto L25;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void q(@Nullable bau bauVar) {
        bgl.d(TAG, " model = " + bauVar);
        long j = bauVar == null ? this.cAK : bauVar.parentId;
        int aoI = bauVar == null ? this.cAQ.aoI() : bauVar.cate;
        long j2 = bauVar == null ? -1L : bauVar.id;
        String str = (aoI == 0 || aoI == 2) ? bas.cyz : bas.cyA;
        long j3 = -100;
        if (this.cAJ == 2) {
            if (aoI == 0) {
            }
            j = -101;
            j3 = j;
        } else if (this.cAJ == 3) {
            if (aoI == 1) {
            }
            j = -100;
            j3 = j;
        } else if (aoI != 0) {
            j3 = -101;
        }
        bay.a((Activity) this.cAQ.aoL(), str, j2, j3);
    }
}
