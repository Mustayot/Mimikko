/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ayg
 * 原始类名 : MimikkoSearchBarPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ayg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.ImageView;
import android.widget.TextView;
import com.android.launcher3.ExtendedEditText;
import com.android.launcher3.Launcher;
import com.android.launcher3.allapps.search.a;
import com.android.launcher3.ba;
import com.android.launcher3.discovery.AppDiscoveryUpdateState;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppRecyclerView;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoSearchBar;
import java.util.ArrayList;

/* compiled from: MimikkoSearchBarPresenter.java */
/* loaded from: classes.dex */
public class MimikkoSearchBarPresenter implements TextWatcher, TextView.OnEditorActionListener, ExtendedEditText.a, a.InterfaceC0013a {
    private com.android.launcher3.allapps.search.d QB;
    private InputMethodManager QC;
    private int clO;
    private com.mimikko.mimikkoui.launcher3.customization.allapps.c clh;
    private com.mimikko.mimikkoui.launcher3.customization.allapps.d clw;
    private MimikkoAllAppRecyclerView clx;
    private com.mimikko.mimikkoui.launcher3.customization.a cmU;
    private MimikkoSearchBar.a cmV;
    private String cmW;
    private String cmX;
    private String cmY;
    private String cmZ;
    private String cna;
    private View cnb;
    private ImageView cnc;
    private ImageView cnd;
    private ImageView cne;
    private ExtendedEditText cnf;
    private Drawable cng;
    private Drawable cnh;
    private Drawable cni;
    private Drawable cnj;
    private Drawable cnk;
    private Drawable cnl;
    private Drawable cnm;
    private Drawable cnn;
    private Context mContext;
    private String mQuery;

    @Override // com.android.launcher3.allapps.search.a.InterfaceC0013a
    public void a(@Nullable com.android.launcher3.discovery.b bVar, @NonNull AppDiscoveryUpdateState appDiscoveryUpdateState) {
    }

    @Override // android.text.TextWatcher
    public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    @Override // android.text.TextWatcher
    public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    public ayg(View view) {
        this.cnb = view;
    }

    public void initialize() {
        this.cnc = (ImageView) this.cnb.findViewById(ba.j.left_icon);
        this.cnd = (ImageView) this.cnb.findViewById(ba.j.right_icon);
        this.cne = (ImageView) this.cnb.findViewById(ba.j.batch_add_icon);
        this.cne.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$ayg$JF1pg4MUoErTekrTYdfhO7-MRJ0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ayg.this.bm(view);
            }
        });
        this.cnd.setOnClickListener(new View.OnClickListener() { // from class: def.-$$Lambda$ayg$s9MMhaEbOEE2ZoKN0PuqNpb_hnA
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ayg.this.bl(view);
            }
        });
        this.cnf = (ExtendedEditText) this.cnb.findViewById(ba.j.mimikko_search_box);
        this.cnf.addTextChangedListener(this);
        this.cnf.setOnEditorActionListener(this);
        this.cnf.setOnBackKeyListener(this);
        this.cmU = (com.mimikko.mimikkoui.launcher3.customization.a) Launcher.S(this.cnb.getContext());
        this.mContext = this.cmU.getActivity().getApplication();
        this.QC = (InputMethodManager) this.cnf.getContext().getSystemService("input_method");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bm(View view) {
        if (ayr.alr().als() <= 0) {
            bht.ad(this.cmU.getActivity(), this.cmU.getActivity().getString(ba.q.mimikko_batch_add_no_space_hint));
        } else {
            this.clO = 16;
            com.mimikko.common.utils.eventbus.a.XT().h(atf.bIg, (Object) 16);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bl(View view) {
        if (this.cmV == null) {
            return;
        }
        int i = this.clO;
        if (i == 1) {
            com.mimikko.common.utils.eventbus.a.XT().h(atf.bIg, (Object) 4);
            return;
        }
        if (i == 4) {
            this.cmV.ajy();
        } else if (i == 8) {
            this.cmV.ajx();
        } else {
            if (i != 16) {
                return;
            }
            this.cmV.ajz();
        }
    }

    public void b(com.mimikko.mimikkoui.launcher3.customization.allapps.c cVar, MimikkoAllAppRecyclerView mimikkoAllAppRecyclerView) {
        this.clx = mimikkoAllAppRecyclerView;
        this.clh = cVar;
        this.clw = (com.mimikko.mimikkoui.launcher3.customization.allapps.d) mimikkoAllAppRecyclerView.getAdapter();
        this.QB = new com.android.launcher3.allapps.search.b(this.clh);
        Resources resources = this.mContext.getResources();
        this.cmW = resources.getString(ba.q.mimikko_search_bar_normal_hint);
        this.cmX = resources.getString(ba.q.mimikko_search_bar_batch_add_apps_hint);
        this.cmZ = resources.getString(ba.q.mimikko_search_bar_add_folder);
        this.cmY = resources.getString(ba.q.mimikko_search_bar_hide_apps_hint);
        this.cna = resources.getString(ba.q.mimikko_search_bar_add_folder_hint);
        this.cng = resources.getDrawable(ba.h.mimikko_search_box_bg);
        this.cnh = bgo.getDrawable(this.mContext, ba.h.ic_line_all_apps_batch_add);
        this.cni = bgo.getDrawable(this.mContext, ba.h.ic_line_all_apps_create_folder);
        this.cnj = bgo.getDrawable(this.mContext, ba.h.ic_app_list_batch_add);
        this.cnl = bgo.getDrawable(this.mContext, ba.h.ic_line_all_apps_confrim);
        this.cnm = bgo.getDrawable(this.mContext, ba.h.ic_line_all_apps_search);
        this.cnn = bgo.getDrawable(this.mContext, ba.h.ic_search_bar_batch_add_icon);
        this.cnk = bgo.getDrawable(this.mContext, ba.h.ic_line_all_apps_hide);
    }

    @Override // android.text.TextWatcher
    public void afterTextChanged(Editable editable) {
        this.mQuery = editable.toString();
        if (this.clO == 16) {
            return;
        }
        if (this.mQuery.isEmpty()) {
            this.QB.aG(true);
            oy();
        } else {
            this.QB.aG(false);
            this.QB.a(this.mQuery, this);
        }
    }

    @Override // android.widget.TextView.OnEditorActionListener
    public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
        if (i != 3) {
            return false;
        }
        String charSequence = textView.getText().toString();
        if (charSequence.isEmpty()) {
            return false;
        }
        return this.cmU.a(textView, com.android.launcher3.util.t.q(this.cmU.getActivity(), charSequence), null);
    }

    @Override // com.android.launcher3.ExtendedEditText.a
    public boolean iv() {
        if (!com.android.launcher3.bf.b(this.cnf.getEditableText().toString()).isEmpty()) {
            return false;
        }
        reset();
        return true;
    }

    @Override // com.android.launcher3.allapps.search.a.InterfaceC0013a
    public void oy() {
        if (this.clh.j(null)) {
            this.clx.nS();
        }
        this.clw.lh(1);
    }

    @Override // com.android.launcher3.allapps.search.a.InterfaceC0013a
    public void e(String str, ArrayList<com.android.launcher3.util.b> arrayList) {
        if (arrayList != null) {
            this.clh.j(arrayList);
            this.clw.lh(2);
            this.clx.nS();
            this.clw.aE(str);
        }
    }

    public void ahv() {
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    public void ajG() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    protected void ou() {
        this.QC.hideSoftInputFromWindow(this.cnf.getWindowToken(), 0);
    }

    protected void ajH() {
        View focusSearch = this.cnf.focusSearch(avd.bTV);
        if (focusSearch != null) {
            focusSearch.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* renamed from: ajI, reason: merged with bridge method [inline-methods] */
    public void ajO() {
        this.cnc.setBackground(this.cnm);
        this.cne.setBackground(this.cnn);
        this.cne.setVisibility(0);
        dK(false);
        this.cnf.setBackground(this.cng);
        this.cnf.setHint(this.cmW);
        this.cnf.setImeOptions(3);
        this.cnf.setText((CharSequence) null);
        this.cnd.setBackground(this.cnj);
        ou();
    }

    protected void ajJ() {
        dK(false);
    }

    protected void ajK() {
        this.cnc.setBackground(this.cnh);
        this.cne.setBackground(this.cnn);
        this.cne.setVisibility(4);
        dK(true);
        this.cnf.setBackground(null);
        this.cnf.setHint(ajN());
        this.cnd.setBackground(this.cnl);
    }

    protected void ajL() {
        this.cnc.setBackground(this.cnk);
        this.cne.setBackground(this.cnn);
        this.cne.setVisibility(4);
        dK(true);
        this.cnf.setHint(this.cmY);
        this.cnf.setBackground(null);
        this.cnd.setBackground(this.cnl);
    }

    protected void ajM() {
        this.cnc.setBackground(this.cni);
        this.cne.setBackground(this.cnn);
        this.cne.setVisibility(4);
        dK(false);
        this.cnf.setText(this.cmZ);
        this.cnf.setHint(this.cna);
        this.cnf.setBackground(this.cng);
        this.cnf.setImeOptions(6);
        this.cnd.setBackground(this.cnl);
    }

    protected void dK(boolean z) {
        this.cnf.setNeedBlockTouchEvent(z);
    }

    public void reset() {
        ajH();
        oy();
        this.cnf.setText("");
        this.mQuery = null;
        ou();
    }

    public void ot() {
        if (TextUtils.isEmpty(this.mQuery)) {
            return;
        }
        this.QB.aG(false);
        this.QB.a(this.mQuery, this);
    }

    public void lp(int i) {
        ((ViewGroup.MarginLayoutParams) this.cnc.getLayoutParams()).topMargin = i;
        ((ViewGroup.MarginLayoutParams) this.cnd.getLayoutParams()).topMargin = i;
        ((ViewGroup.MarginLayoutParams) this.cnf.getLayoutParams()).topMargin = i;
        ((ViewGroup.MarginLayoutParams) this.cne.getLayoutParams()).topMargin = i;
    }

    public void setVisibility(int i) {
        this.cnf.setVisibility(i);
    }

    public void setSearchBarMode(int i) {
        this.clO = i;
        if (i == 4) {
            ajK();
        }
        if (i == 8) {
            ajL();
            return;
        }
        if (i == 16) {
            ajM();
            return;
        }
        switch (i) {
            case 1:
                this.cnb.postDelayed(new Runnable() { // from class: def.-$$Lambda$ayg$UAxD7QUrCavuZY2IXTQFnmIVdLQ
                    @Override // java.lang.Runnable
                    public final void run() {
                        ayg.this.ajO();
                    }
                }, 200L);
                break;
            case 2:
                ajJ();
                break;
        }
    }

    public void setRightIconClickCallback(MimikkoSearchBar.a aVar) {
        this.cmV = aVar;
    }

    public String getNewFolderTitle() {
        String obj = this.cnf.getText().toString();
        return TextUtils.isEmpty(obj) ? this.cmZ : obj;
    }

    public boolean ajw() {
        return this.clO == 1;
    }

    private String ajN() {
        return String.format(this.cmX, Integer.valueOf(ayr.alr().als()));
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIi, XW = EventThread.MAIN_THREAD)
    public void lq(int i) {
        if (this.clO != 4) {
            return;
        }
        this.cnf.setHint(String.format(this.cmX, Integer.valueOf(i)));
    }
}
