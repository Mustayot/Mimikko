package com.mimikko.mimikkoui.note.ui.list;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.SystemClock;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.DividerItemDecoration;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.Toolbar;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.note.adapter.NoteListAdapter;
import com.mimikko.mimikkoui.note.base.BaseFragment;
import com.mimikko.mimikkoui.note.ui.pswd.InputPswdLayout;
import com.mimikko.mimikkoui.note.widgets.FloatingButtonMenu;
import com.mimikko.mimikkoui.note.widgets.NoteListCompatToolbar;
import com.mimikko.mimikkoui.note.widgets.NoteSelectorLetterView;
import def.bas;
import def.bau;
import def.bav;
import def.baw;
import def.bay;
import def.bba;
import def.bbb;
import def.bbe;
import def.bfz;
import def.bgg;
import def.bgl;
import def.bgo;
import def.bgx;
import def.bhs;
import def.bht;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class NoteListFragment extends BaseFragment implements Toolbar.OnMenuItemClickListener, BaseQuickAdapter.OnItemClickListener, BaseQuickAdapter.OnItemLongClickListener, a, InputPswdLayout.a {
    private static final String TAG = "NoteListFragment";
    private long cAB;
    private b cAC;
    private FrameLayout cAq;
    private NoteListAdapter cAr;
    private EditText cAs;
    private NoteListCompatToolbar cAt;
    private LinearLayout cAu;
    private LinearLayout cAv;
    private TextView cAw;
    private TextView cAx;
    private FloatingButtonMenu cAy;
    private InputPswdLayout cAz;
    private Dialog mDialog;
    private RecyclerView mRecyclerView;
    private boolean cAA = false;
    private BroadcastReceiver AJ = new BroadcastReceiver() { // from class: com.mimikko.mimikkoui.note.ui.list.NoteListFragment.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            NoteListFragment.this.dismissDialog();
        }
    };

    public boolean Xq() {
        return true;
    }

    protected void a(@NonNull bfz bfzVar) {
    }

    protected void agH() {
    }

    protected void agI() {
    }

    public void agJ() {
    }

    protected void agM() {
    }

    protected void agN() {
    }

    public String getUserId() {
        return null;
    }

    public boolean isVip() {
        return true;
    }

    @Override // android.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        setUserVisibleHint(false);
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected int getLayoutId() {
        return bbe.l.fragment_note_list;
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void bG(@NonNull View view) {
        this.cAt = (NoteListCompatToolbar) view.findViewById(bbe.i.toolbar);
        this.cAt.inflateMenu(bbe.m.menu_note_list);
        this.cAs = (EditText) view.findViewById(bbe.i.search_edit);
        this.cAs.setCompoundDrawablesRelativeWithIntrinsicBounds(bgo.getDrawable(this.mContext, bbe.h.ic_search_20dp), (Drawable) null, (Drawable) null, (Drawable) null);
        bhs.a(this.cAs, ContextCompat.getColor(this.mContext, bbe.f.noteSearchIconTint));
        this.mRecyclerView = (RecyclerView) view.findViewById(bbe.i.recycler_view);
        this.cAu = (LinearLayout) view.findViewById(bbe.i.layout_move);
        this.cAw = (TextView) view.findViewById(bbe.i.tv_note_move);
        this.cAx = (TextView) view.findViewById(bbe.i.tv_note_move_cancle);
        this.cAv = (LinearLayout) view.findViewById(bbe.i.layout_note_list_parent);
        this.cAq = (FrameLayout) view.findViewById(bbe.i.layout_note_list_top_parent);
        this.cAy = (FloatingButtonMenu) view.findViewById(bbe.i.layout_fab_menu);
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void aca() {
        this.cAC = new b(this);
        this.cAC.onAttach(this.mContext);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this.mContext));
        DividerItemDecoration dividerItemDecoration = new DividerItemDecoration(this.mContext, 1);
        dividerItemDecoration.setDrawable(ContextCompat.getDrawable(this.mContext, bbe.h.ic_note_list_divider));
        this.mRecyclerView.addItemDecoration(dividerItemDecoration);
        this.mRecyclerView.setItemAnimator(new DefaultItemAnimator());
        this.cAr = new NoteListAdapter(this.mContext);
        this.mRecyclerView.setAdapter(this.cAr);
        this.cAA = true;
        bgl.d(TAG, "onInitData...");
        if (getUserVisibleHint()) {
            this.cAC.refresh();
        }
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void acf() {
        this.cAt.setOnMenuItemClickListener(this);
        this.cAt.setNavigationOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$fkThphSRODBlSvqdmGskXgHwpzk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NoteListFragment.this.bI(view);
            }
        });
        this.cAs.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$emPZM4q0g82ny8y2l3PtLweo5xE
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                boolean b;
                b = NoteListFragment.this.b(textView, i, keyEvent);
                return b;
            }
        });
        this.cAx.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$sG1kPjh2vUnkP1fOg3GNoKSRPtE
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NoteListFragment.this.aU(view);
            }
        });
        this.cAw.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$9Ty_ywNY0fLC6-6KARS4PP1aP9s
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NoteListFragment.this.aT(view);
            }
        });
        this.cAy.setOnItemClickListener(new FloatingButtonMenu.b() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$ZZgBxF6uTbZaUHN_Z2BYe9jnfas
            @Override // com.mimikko.mimikkoui.note.widgets.FloatingButtonMenu.b
            public final void onCreateNote(int i) {
                NoteListFragment.this.mk(i);
            }
        });
        this.cAr.setOnItemClickListener(this);
        this.cAr.setOnItemLongClickListener(this);
        final int dimensionPixelSize = getResources().getDimensionPixelSize(bbe.g.note_editor_padding);
        bba.a(getActivity(), new bba.a() { // from class: com.mimikko.mimikkoui.note.ui.list.NoteListFragment.2
            @Override // def.bba.a
            public void mf(int i) {
                NoteListFragment.this.cAq.setPadding(NoteListFragment.this.cAq.getPaddingLeft(), NoteListFragment.this.cAq.getPaddingTop(), NoteListFragment.this.cAq.getPaddingRight(), 0);
            }

            @Override // def.bba.a
            public void mg(int i) {
                NoteListFragment.this.cAq.setPadding(NoteListFragment.this.cAq.getPaddingLeft(), NoteListFragment.this.cAq.getPaddingTop(), NoteListFragment.this.cAq.getPaddingRight(), dimensionPixelSize);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        kR();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean b(TextView textView, int i, KeyEvent keyEvent) {
        if (i != 3) {
            return false;
        }
        this.cAC.doSearch(this.cAs.getText().toString().trim());
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        this.cAC.aoU();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aT(View view) {
        this.cAC.aoT();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void mk(int i) {
        this.cAC.q(null);
    }

    @Override // android.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        bgl.d(TAG, "setUserVisibleHint  isVisibleToUser=" + z);
        if (z && this.cAA) {
            this.cAC.refresh();
        }
    }

    @Override // android.app.Fragment
    public void onStart() {
        super.onStart();
        this.mContext.registerReceiver(this.AJ, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"));
    }

    @Override // android.app.Fragment
    public void onStop() {
        super.onStop();
        this.mContext.unregisterReceiver(this.AJ);
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
    public void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        bgl.d(TAG, "onItemClick position=" + i);
        if (isShown()) {
            return;
        }
        if (Math.abs(SystemClock.elapsedRealtime() - this.cAB) < 400) {
            bgl.e(TAG, "onItemClick click to short!");
            return;
        }
        this.cAy.apQ();
        this.cAB = SystemClock.elapsedRealtime();
        this.cAC.j(this.cAr.getItem(i));
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemLongClickListener
    public boolean onItemLongClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        if (isShown()) {
            return false;
        }
        this.cAy.apQ();
        return this.cAC.k(this.cAr.getItem(i));
    }

    @Override // android.support.v7.widget.Toolbar.OnMenuItemClickListener
    public boolean onMenuItemClick(MenuItem menuItem) {
        bgl.d(TAG, "onMenuItemClick item=" + menuItem);
        if (isShown()) {
            return false;
        }
        this.cAy.apQ();
        if (menuItem.getItemId() == bbe.i.menu_search) {
            this.cAC.aoR();
            return true;
        }
        if (menuItem.getItemId() == bbe.i.menu_add_dir) {
            this.cAC.aoS();
            return true;
        }
        if (menuItem.getItemId() == bbe.i.menu_letter) {
            aoP();
            return true;
        }
        if (menuItem.getItemId() != bbe.i.menu_store) {
            return true;
        }
        agH();
        return true;
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void setTitle(String str) {
        this.cAt.setTitle(str);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void eh(boolean z) {
        this.cAs.setVisibility(z ? 0 : 8);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void gV(String str) {
        if (this.cAs.getVisibility() == 0) {
            return;
        }
        eh(true);
        this.cAs.requestFocus();
        this.cAs.setText(str);
        this.cAs.setSelection(TextUtils.isEmpty(str) ? 0 : str.length());
        bgx.bY(this.cAs);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoD() {
        if (this.cAs.getVisibility() == 8) {
            return;
        }
        this.cAs.setText((CharSequence) null);
        this.cAs.clearFocus();
        eh(false);
        bgx.hide(this.cAs);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void ei(boolean z) {
        this.cAu.setVisibility(z ? 0 : 8);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoE() {
        if (this.cAu.getVisibility() == 0) {
            return;
        }
        baw.bK(this.cAu);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoF() {
        if (this.cAu.getVisibility() == 8) {
            return;
        }
        baw.bL(this.cAu);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void ej(boolean z) {
        Menu menu;
        MenuItem findItem;
        if (this.cAt == null || (menu = this.cAt.getMenu()) == null || (findItem = menu.findItem(bbe.i.menu_add_dir)) == null) {
            return;
        }
        findItem.setVisible(z);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void ek(boolean z) {
        Menu menu;
        if (this.cAt == null || (menu = this.cAt.getMenu()) == null || menu.hasVisibleItems() == z) {
            return;
        }
        for (int i = 0; i < menu.size(); i++) {
            menu.getItem(i).setVisible(z);
        }
        aoO();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void mh(@DrawableRes int i) {
        Menu menu;
        MenuItem findItem;
        if (this.cAt == null || (menu = this.cAt.getMenu()) == null || (findItem = menu.findItem(bbe.i.menu_search)) == null) {
            return;
        }
        findItem.setIcon(i);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void el(boolean z) {
        this.cAy.setVisibility(z ? 0 : 8);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void setNavigationIcon(@Nullable Drawable drawable) {
        if (this.cAt == null) {
            return;
        }
        this.cAt.setNavigationIcon(drawable);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void be(List<bau> list) {
        aoG();
        this.cAr.addAll(list);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void f(bau bauVar) {
        if (bauVar == null || this.cAr == null) {
            return;
        }
        List<bau> data = this.cAr.getData();
        Iterator<bau> it = data.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            bau next = it.next();
            if (next.id == bauVar.id) {
                bauVar = next;
                break;
            }
        }
        this.cAr.remove(data.indexOf(bauVar));
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoG() {
        this.cAr.clearAll();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoc() {
        if (this.cAr == null) {
            return;
        }
        this.cAr.aoc();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoe() {
        if (this.cAr == null) {
            return;
        }
        this.cAr.aoe();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aod() {
        if (this.cAr == null) {
            return;
        }
        this.cAr.aod();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void g(final bau bauVar) {
        final String string = getString(bbe.o.note_dialog_more_action_item_delete);
        final String string2 = getString(bbe.o.note_dialog_more_action_item_move);
        final String string3 = getString(bbe.o.note_dialog_more_action_item_rename);
        final String string4 = bauVar.isLocked() ? getString(bbe.o.note_dialog_more_action_item_unlock) : getString(bbe.o.note_dialog_more_action_item_lock);
        final ArrayList arrayList = new ArrayList();
        if (bauVar.aoj()) {
            arrayList.add(string);
        }
        if (bauVar.aoi()) {
            arrayList.add(string2);
        }
        if (bauVar.aok() && bauVar.aoh()) {
            arrayList.add(string3);
        }
        if (bauVar.aol() && bas.cyj) {
            arrayList.add(string4);
        }
        this.mDialog = new bfz.a(getActivity()).l(getString(bbe.o.note_dialog_more_action_title)).a(arrayList, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$sbIZ5TuLC1aSHdr-izrJ9kjj2VE
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                NoteListFragment.this.a(bauVar, arrayList, string, string2, string3, string4, dialogInterface, i);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$3kWNw126Nsc-GKik-EOn2p6zHG8
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                NoteListFragment.this.c(dialogInterface);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(bau bauVar, List list, String str, String str2, String str3, String str4, DialogInterface dialogInterface, int i) {
        bgl.d(TAG, " selected position is  " + i + " note id is " + bauVar.id);
        String str5 = (String) list.get(i);
        if (TextUtils.equals(str5, str)) {
            this.cAC.l(bauVar);
            return;
        }
        if (TextUtils.equals(str5, str2)) {
            this.cAC.b(bauVar, true);
        } else if (TextUtils.equals(str5, str3)) {
            this.cAC.c(bauVar, true);
        } else if (TextUtils.equals(str5, str4)) {
            this.cAC.m(bauVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(DialogInterface dialogInterface) {
        agN();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void h(final bau bauVar) {
        if (aoK()) {
            return;
        }
        dismissDialog();
        bfz.a nR = new bfz.a(this.mContext).nR(bbe.h.ic_image_tip_alert);
        Activity activity = getActivity();
        int i = bbe.o.note_help_delete_tip;
        Object[] objArr = new Object[1];
        objArr[0] = bauVar.aoh() ? "文件夹" : "备忘录";
        this.mDialog = nR.n(activity.getString(i, objArr)).b(R.string.cancel, (DialogInterface.OnClickListener) null).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$cZfTGlWSXqEG9P3H4iw7Bv1VDYs
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                NoteListFragment.this.a(bauVar, dialogInterface, i2);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(bau bauVar, DialogInterface dialogInterface, int i) {
        this.cAC.d(bauVar, true);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void i(final bau bauVar) {
        if (aoK()) {
            return;
        }
        dismissDialog();
        View inflate = LayoutInflater.from(this.mContext).inflate(bbe.l.item_note_edit_dir, (ViewGroup) null);
        final EditText editText = (EditText) inflate.findViewById(bbe.i.edit);
        ((TextView) inflate.findViewById(bbe.i.edit)).setText(getString(bbe.o.note_tip_change_folder));
        editText.setText(bauVar.title);
        editText.setSelection(editText.getText().length());
        editText.requestFocus();
        bgx.bY(editText);
        bfz atN = new bfz.a(this.mContext).bW(inflate).b(R.string.cancel, (DialogInterface.OnClickListener) null).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$qM0N5HZe9o2YZqUZgQNp2-c6yFk
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                NoteListFragment.this.a(editText, bauVar, dialogInterface, i);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$PSxM11aFq86Q2cVp6ecKLVdbqDY
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                NoteListFragment.this.b(editText, dialogInterface);
            }
        }).atN();
        atN.getWindow().setSoftInputMode(5);
        this.mDialog = atN;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(EditText editText, bau bauVar, DialogInterface dialogInterface, int i) {
        this.cAC.a(bauVar, editText.getText().toString().trim());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(EditText editText, DialogInterface dialogInterface) {
        bgx.hide(editText);
        this.mDialog = null;
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoH() {
        if (aoK()) {
            return;
        }
        dismissDialog();
        View inflate = LayoutInflater.from(this.mContext).inflate(bbe.l.item_note_edit_dir, (ViewGroup) null);
        final EditText editText = (EditText) inflate.findViewById(bbe.i.edit);
        editText.requestFocus();
        bgx.bY(editText);
        bfz atN = new bfz.a(this.mContext).bW(inflate).b(R.string.cancel, (DialogInterface.OnClickListener) null).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$qUJYvca9NczofpJGyzz2PLGz-uw
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                NoteListFragment.this.a(editText, dialogInterface, i);
            }
        }).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$Uy2qiV73kZ7UkfkKFonYo_5dxVY
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                NoteListFragment.this.a(editText, dialogInterface);
            }
        }).atN();
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                boolean a;
                a = NoteListFragment.this.a(editText, textView, i, keyEvent);
                return a;
            }
        });
        atN.getWindow().setSoftInputMode(5);
        this.mDialog = atN;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(EditText editText, DialogInterface dialogInterface, int i) {
        this.cAC.gX(editText.getText().toString().trim());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(EditText editText, DialogInterface dialogInterface) {
        bgx.hide(editText);
        this.mDialog = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean a(EditText editText, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 6) {
            return false;
        }
        this.cAC.gX(editText.getText().toString().trim());
        dismissDialog();
        return true;
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public int aoI() {
        return this.cAy.getCurrentCategory();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void a(@Nullable bau bauVar, int i) {
        if (this.cAz == null) {
            this.cAz = new InputPswdLayout(this.mContext);
            this.cAz.setOnEventListener(this);
        }
        aoJ();
        el(false);
        this.cAq.addView(this.cAz);
        this.cAz.setMode(i);
        if (bauVar != null) {
            this.cAz.setModel(bauVar);
        }
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void aoJ() {
        if (this.cAz == null || !this.cAz.isAttachedToWindow()) {
            bgl.d(TAG, " removeInputViewLayout mInputPswdLayout == null ");
        } else {
            this.cAz.reset();
            this.cAq.removeView(this.cAz);
        }
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void a(bav bavVar) {
        bbb.a(getActivity(), bavVar.czw, this.cAv, 10);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void dismissDialog() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
        }
        this.mDialog = null;
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void mj(int i) {
        gW(getString(i));
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void gW(String str) {
        bht.a(getActivity(), str);
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public boolean aoK() {
        return getActivity() == null || getActivity().isDestroyed();
    }

    @Override // android.app.Fragment
    public void onDestroy() {
        this.cAC.onDetach();
        super.onDestroy();
        dismissDialog();
    }

    @Override // com.mimikko.mimikkoui.note.ui.pswd.InputPswdLayout.a
    public void a(boolean z, bau bauVar) {
        this.cAC.aoV();
        if (this.cAz != null || bas.cyj) {
            if (!z) {
                if (this.cAz.apt()) {
                    this.cAC.ape();
                }
                aoJ();
                return;
            }
            if (this.cAz.apk()) {
                this.cAC.n(bauVar);
            } else if (this.cAz.apl()) {
                this.cAC.o(bauVar);
            } else if (this.cAz.apn()) {
                this.cAC.q(bauVar);
            } else if (this.cAz.apo()) {
                this.cAC.p(bauVar);
            } else if (this.cAz.app()) {
                this.cAC.d(bauVar, false);
            } else if (this.cAz.apr()) {
                i(bauVar);
            } else if (this.cAz.apq()) {
                this.cAC.b(bauVar, false);
            } else if (this.cAz.aps()) {
                mj(bbe.o.note_reset_lock_success);
            }
            aoJ();
        }
    }

    public void aoM() {
        this.cAC.aoM();
        aoO();
    }

    public boolean kR() {
        if (isShown()) {
            this.cAz.close();
            return true;
        }
        return this.cAC.kR();
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public Context aoL() {
        return this.mContext;
    }

    @Override // com.mimikko.mimikkoui.note.ui.list.a
    public void mi(@StringRes int i) {
        if (aoK()) {
            return;
        }
        dismissDialog();
        if (this.mDialog == null) {
            this.mDialog = new bfz.a(getActivity()).B(getResources().getDrawable(bbe.h.ic_prompt_success_100dp)).nO(i).eJ(false).a(bbe.o.confirm, (DialogInterface.OnClickListener) null).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$rydn8_Umq_2Q5yvRbBPavPqeI_Q
                @Override // android.content.DialogInterface.OnDismissListener
                public final void onDismiss(DialogInterface dialogInterface) {
                    NoteListFragment.this.b(dialogInterface);
                }
            }).atM();
        }
        this.mDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(DialogInterface dialogInterface) {
        this.mDialog = null;
        this.cAr.notifyDataSetChanged();
    }

    protected String aoN() {
        return bay.eX(getActivity());
    }

    public boolean isShown() {
        return this.cAz != null && this.cAz.isAttachedToWindow();
    }

    private void aoO() {
        Menu menu;
        MenuItem findItem;
        if (this.cAt == null || (menu = this.cAt.getMenu()) == null || (findItem = menu.findItem(bbe.i.menu_store)) == null || bas.cyJ) {
            return;
        }
        findItem.setVisible(false);
    }

    private void aoP() {
        if (aoK()) {
            return;
        }
        dismissDialog();
        final bgg bggVar = new bgg(false);
        final NoteSelectorLetterView noteSelectorLetterView = new NoteSelectorLetterView(getActivity(), getSkinThemeColor(), isVip());
        final bfz atN = new bfz.a(getActivity()).bW(noteSelectorLetterView).a("确定", new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$4ugOL5nL-m5QS8VHQqt9mS-3ejM
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                NoteListFragment.this.a(noteSelectorLetterView, bggVar, dialogInterface, i);
            }
        }).b("取消", (DialogInterface.OnClickListener) null).a(new DialogInterface.OnDismissListener() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$5qd0pG9gQM5UaUO_OE4fmLtU65s
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                NoteListFragment.this.a(bggVar, dialogInterface);
            }
        }).atN();
        a(atN);
        noteSelectorLetterView.setLetterChangedListener(new NoteSelectorLetterView.a() { // from class: com.mimikko.mimikkoui.note.ui.list.-$$Lambda$NoteListFragment$cHtKxER1WV3dVBZlpBdt9US6fl0
            @Override // com.mimikko.mimikkoui.note.widgets.NoteSelectorLetterView.a
            public final void onChangedLetter(boolean z) {
                NoteListFragment.this.a(atN, z);
            }
        });
        this.mDialog = atN;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(NoteSelectorLetterView noteSelectorLetterView, bgg bggVar, DialogInterface dialogInterface, int i) {
        if (TextUtils.equals("开通会员", ((bfz) dialogInterface).getButton(-1).getText().toString().trim())) {
            agI();
        } else {
            bggVar.value = this.cAC.b(noteSelectorLetterView.getSelectedLetter());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(bgg bggVar, DialogInterface dialogInterface) {
        this.mDialog = null;
        if (bggVar.value) {
            agM();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(bfz bfzVar, boolean z) {
        Button button = bfzVar.getButton(-1);
        if (!z) {
            button.setText("确定");
        } else {
            button.setText(isVip() ? "确定" : "开通会员");
        }
    }

    protected int getSkinThemeColor() {
        return getResources().getColor(bbe.f.noteColorPink);
    }

    protected void aoQ() {
        if (this.cAz == null) {
            return;
        }
        this.cAz.aoQ();
    }
}
