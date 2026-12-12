package com.mimikko.mimikkoui.note.ui.edit;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.view.View;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.note.base.BaseFragment;
import com.mimikko.mimikkoui.note.model.enums.FontStyle;
import com.mimikko.mimikkoui.note.ui.edit.NoteEditFragment;
import com.mimikko.mimikkoui.note.widgets.ControllerLayout;
import com.mimikko.mimikkoui.note.widgets.SimpleToolbar;
import com.mimikko.mimikkoui.note.widgets.TextColorLayout;
import com.mimikko.mimikkoui.note.widgets.TextSizeLayout;
import def.bas;
import def.bat;
import def.bau;
import def.baw;
import def.bay;
import def.bba;
import def.bbb;
import def.bbc;
import def.bbe;
import def.bgl;
import def.bgx;
import def.bhr;
import java.lang.ref.WeakReference;

/* loaded from: classes2.dex */
public class NoteEditFragment extends BaseFragment implements TextColorLayout.a, TextSizeLayout.a {
    private static final int NO_ID = -1;
    private static final String TAG = "NoteEditFragment";
    private static final String czU = "android";
    private ImageView cAa;
    private ImageView cAb;
    private ImageView cAc;
    private ImageView cAd;
    private ControllerLayout cAe;
    private LinearLayout cAf;
    private LinearLayout cAg;
    private ImageView cAh;
    private TextView cAi;
    private FrameLayout cAj;
    private boolean cAk = false;
    private boolean cAl = false;
    private FontStyle czV;
    private bbc czW;
    private bat czX;
    private bau czY;
    private bau czZ;
    private WebView mWebView;

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected int getLayoutId() {
        return bbe.l.fragment_note_editor;
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void bG(@Nullable View view) {
        bH(view);
        this.mWebView = (WebView) view.findViewById(bbe.i.webview_editor);
        this.cAg = (LinearLayout) view.findViewById(bbe.i.layout_note_edit_parent);
        this.cAf = (LinearLayout) view.findViewById(bbe.i.layout_function_container);
        this.cAe = (ControllerLayout) view.findViewById(bbe.i.layout_controller);
        this.cAj = (FrameLayout) view.findViewById(bbe.i.layout_note_edit_top_parent);
        this.cAa = (ImageView) view.findViewById(bbe.i.iv_editor_text_color);
        this.cAb = (ImageView) view.findViewById(bbe.i.iv_editor_text_align);
        this.cAc = (ImageView) view.findViewById(bbe.i.iv_editor_text_size);
        this.cAd = (ImageView) view.findViewById(bbe.i.iv_editor_todo);
    }

    private void bH(View view) {
        SimpleToolbar simpleToolbar = (SimpleToolbar) view.findViewById(bbe.i.layout_note_editor_toolbar);
        this.cAh = simpleToolbar.getToolbarBackView();
        this.cAi = simpleToolbar.getToolbarTitleView();
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void aca() {
        bhr.ix("NoteEditFragment#onInitData");
        this.czX = bat.aof();
        bbb.a(getActivity(), this.czX.H(this.mContext, bay.eQ(this.mContext)).czw, this.cAg, 10);
        this.czW = new bbc(this.mWebView);
        aow();
        if (!bas.cyK) {
            this.cAd.setVisibility(8);
        }
        bhr.end("NoteEditFragment#onInitData");
    }

    private void aow() {
        Intent intent = getActivity().getIntent();
        long longExtra = intent.getLongExtra(bas.cyv, -1L);
        long longExtra2 = intent.getLongExtra(bas.cyw, -1L);
        bgl.d(TAG, "onInitData... id = " + longExtra + ", parentId = " + longExtra2);
        if (longExtra == -11) {
            this.czY = bbb.e(getActivity(), longExtra);
        } else {
            this.czY = longExtra >= 0 ? this.czX.ck(longExtra) : this.czX.cm(longExtra2);
        }
        if (this.czY == null) {
            bgl.e(TAG, "processNoteModel mNoteData is null, id=" + longExtra);
            finish();
            return;
        }
        this.cAi.setText(TextUtils.isEmpty(this.czY.title) ? getString(bbe.o.text_note_edit_title) : this.czY.title);
        if (TextUtils.isEmpty(this.czY.content)) {
            this.czW.apE();
            this.cAk = true;
        } else {
            this.czW.a(this.czY.content, new ValueCallback() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$aWjxVZxwlqrNT-Q6BYTrVYo9uEU
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    NoteEditFragment.this.gT((String) obj);
                }
            });
            this.cAg.setFocusable(true);
            this.cAg.setFocusableInTouchMode(true);
            if (!this.czY.canWrite()) {
                this.czW.apF();
            }
        }
        this.czZ = e(this.czY);
        bgl.d(TAG, "onInitData... contents = " + this.czY.content + ", title = " + this.czY.title);
        this.czV = FontStyle.JUSTUFYLEFT;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void gT(String str) {
        this.cAk = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void h(View view, boolean z) {
        eg(z);
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    @SuppressLint({"JavascriptInterface"})
    protected void acf() {
        this.mWebView.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$pHu9GermZbdFoXYdC12Vaq1I0Z8
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                NoteEditFragment.this.h(view, z);
            }
        });
        this.mWebView.addJavascriptInterface(new a(this, this.czZ), czU);
        this.cAa.setOnClickListener(this);
        this.cAb.setOnClickListener(this);
        this.cAc.setOnClickListener(this);
        this.cAd.setOnClickListener(this);
        this.cAh.setOnClickListener(this);
        this.cAe.setOnTextColorChangedListener(this);
        this.cAe.setOnTextSizeChangedListener(this);
        final int dimensionPixelSize = getResources().getDimensionPixelSize(bbe.g.note_editor_padding);
        bba.a(getActivity(), new bba.a() { // from class: com.mimikko.mimikkoui.note.ui.edit.NoteEditFragment.1
            @Override // def.bba.a
            public void mf(int i) {
                NoteEditFragment.this.cAj.setPadding(NoteEditFragment.this.cAj.getPaddingLeft(), NoteEditFragment.this.cAj.getPaddingTop(), NoteEditFragment.this.cAj.getPaddingRight(), 0);
            }

            @Override // def.bba.a
            public void mg(int i) {
                NoteEditFragment.this.cAj.setPadding(NoteEditFragment.this.cAj.getPaddingLeft(), NoteEditFragment.this.cAj.getPaddingTop(), NoteEditFragment.this.cAj.getPaddingRight(), dimensionPixelSize);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final FontStyle fontStyle, boolean z) {
        this.czV = fontStyle;
        this.cAb.setImageResource(a(fontStyle));
        if (z) {
            getActivity().runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$IoGrm5i9g-UJ50N3NMadnjedal0
                @Override // java.lang.Runnable
                public final void run() {
                    NoteEditFragment.this.b(fontStyle);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(FontStyle fontStyle) {
        this.czW.c(fontStyle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o(final int i, final boolean z) {
        getActivity().runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$IMANsJ6wRlxNAM_tCPcFMBSFyvI
            @Override // java.lang.Runnable
            public final void run() {
                NoteEditFragment.this.r(i, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void r(int i, boolean z) {
        this.cAe.setSelectedTextColor(i, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void p(final int i, final boolean z) {
        getActivity().runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$-8fTGSXPIHX1j56ATrmgR--M1BM
            @Override // java.lang.Runnable
            public final void run() {
                NoteEditFragment.this.q(i, z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void q(int i, boolean z) {
        this.cAe.setSelectedTextSize(i, z);
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment, android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.cAa) {
            this.cAe.apJ();
        } else if (view == this.cAd) {
            this.czW.apD();
        } else if (view == this.cAh) {
            finish();
        }
        if (this.cAl) {
            return;
        }
        if (view == this.cAb) {
            aox();
        } else if (view == this.cAc) {
            this.cAe.apK();
        }
    }

    private void eg(boolean z) {
        bgl.d(TAG, "onFocusChanged = " + z);
        if (this.cAf == null || !this.czY.canWrite()) {
            return;
        }
        if (z) {
            baw.bK(this.cAf);
        } else {
            baw.b(this.cAf, new baw.a() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$kBQL5XEHDp9WpmeBM7QIFZw9yxY
                @Override // def.baw.a
                public final void onAnimatorEnd() {
                    NoteEditFragment.this.aoB();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aoB() {
        this.cAe.apI();
    }

    public void gR(String str) {
        if (bas.cyi) {
            bgl.d(TAG, "onTextChanged contents = " + str);
        }
        if (this.cAe == null) {
            return;
        }
        this.czY.content = str;
        getActivity().runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$ODBw0pMUKbXdfbExPmuxGYqkiRo
            @Override // java.lang.Runnable
            public final void run() {
                NoteEditFragment.this.aoA();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aoA() {
        this.cAe.apI();
    }

    @Override // com.mimikko.mimikkoui.note.widgets.TextColorLayout.a
    public void md(int i) {
        bgl.d(TAG, " onTextColorChanged " + i);
        if (this.czW == null) {
            return;
        }
        this.czW.mo(i);
    }

    @Override // com.mimikko.mimikkoui.note.widgets.TextSizeLayout.a
    public void me(int i) {
        bgl.d(TAG, " onTextSizeChanged " + i);
        if (this.czW == null) {
            return;
        }
        this.czW.mp(i);
    }

    private void aox() {
        FontStyle fontStyle = this.czV;
        switch (fontStyle) {
            case JUSTUFYLEFT:
                fontStyle = FontStyle.JUSTIFYCENTER;
                break;
            case JUSTIFYCENTER:
                fontStyle = FontStyle.JUSTIFYRIGHT;
                break;
            case JUSTIFYRIGHT:
                fontStyle = FontStyle.JUSTUFYLEFT;
                break;
        }
        a(fontStyle, true);
    }

    private int a(FontStyle fontStyle) {
        switch (fontStyle) {
            case JUSTUFYLEFT:
                return bbe.h.ic_note_editor_align_left;
            case JUSTIFYCENTER:
                return bbe.h.ic_note_editor_align_center;
            case JUSTIFYRIGHT:
                return bbe.h.ic_note_editor_align_right;
            default:
                return -1;
        }
    }

    private bau e(bau bauVar) {
        return (bau) bauVar.clone();
    }

    @Override // android.app.Fragment
    public void onPause() {
        super.onPause();
        if (bas.cyi) {
            bgl.d(TAG, "NoteEdit - onPause");
        }
        if (this.czW == null) {
            return;
        }
        this.czW.c("getStuff();", new ValueCallback() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$_jHTpbronydmoR3MqOusM84SdqY
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                bgl.d(NoteEditFragment.TAG, "getStuff onReceiveValue");
            }
        });
    }

    public void onBackPressed() {
        aoy();
        finish();
    }

    private void finish() {
        if (getActivity() == null || getActivity().isDestroyed()) {
            return;
        }
        getActivity().finish();
    }

    public void aoy() {
        getActivity().runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$2rVhImyKoIf1kA7evRhhdVZtGj4
            @Override // java.lang.Runnable
            public final void run() {
                NoteEditFragment.this.aoz();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aoz() {
        if (this.cAe != null && this.cAe.getSelectorTextColorsStatus()) {
            this.cAe.apG();
        } else {
            if (this.cAe == null || !this.cAe.getSelectorTextSizeStatus()) {
                return;
            }
            this.cAe.apH();
        }
    }

    public void showSoftInput() {
        bgx.bY(this.mWebView);
    }

    @Override // android.app.Fragment
    public void onDestroy() {
        if (bas.cyi) {
            bgl.d(TAG, "NoteEdit - onDestroy");
        }
        this.czW.clear();
        super.onDestroy();
    }

    public void notifyWhetherIsEditingTodo(boolean z) {
        this.cAl = z;
    }

    class a {
        bau cAp;
        WeakReference<NoteEditFragment> cio;
        Context mContext;

        public a(NoteEditFragment noteEditFragment, bau bauVar) {
            this.cio = new WeakReference<>(noteEditFragment);
            this.cAp = bauVar;
            this.mContext = noteEditFragment.getActivity().getApplicationContext();
        }

        @JavascriptInterface
        public void notifyWhetherIsEditingTodo(boolean z) {
            if (aoC()) {
                this.cio.get().notifyWhetherIsEditingTodo(z);
                this.cio.get().aoy();
            }
        }

        @JavascriptInterface
        public void sendExistingContent(String str) {
            if (aoC()) {
                this.cio.get().gR(str);
            }
        }

        @JavascriptInterface
        public void log(String str) {
            bgl.d(NoteEditFragment.TAG, "log = " + str);
        }

        @JavascriptInterface
        public void sendFontSize(int i) {
            bgl.d(NoteEditFragment.TAG, " sendFontSize " + i);
            if (aoC()) {
                this.cio.get().p(i, false);
            }
        }

        @JavascriptInterface
        public void sendTextColour(String str) {
            bgl.d(NoteEditFragment.TAG, " sendTextColour " + str);
            if (aoC()) {
                try {
                    this.cio.get().o(Color.parseColor(str), false);
                } catch (IllegalArgumentException e) {
                    e.printStackTrace();
                }
            }
        }

        @JavascriptInterface
        public void sendTextAlignment(String str) {
            bgl.d(NoteEditFragment.TAG, "sendTextAlignment = " + str);
            if (aoC()) {
                this.cio.get().a(gU(str), false);
            }
        }

        @JavascriptInterface
        public void showSoftInput() {
            if (aoC()) {
                this.cio.get().showSoftInput();
            }
        }

        @JavascriptInterface
        public void sendStuff(final String str, final String str2) {
            if (bas.cyi) {
                bgl.d(NoteEditFragment.TAG, "sendStuff title=" + str + ", content=" + str2);
            }
            new Thread(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.edit.-$$Lambda$NoteEditFragment$a$b90Z7UIAFUyl0A5hmxN5z5knfto
                @Override // java.lang.Runnable
                public final void run() {
                    NoteEditFragment.a.this.X(str, str2);
                }
            }).start();
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* renamed from: W, reason: merged with bridge method [inline-methods] */
        public void X(String str, String str2) {
            if (bas.cyi) {
                bgl.d(NoteEditFragment.TAG, "verifyData title length = " + str.length() + ", content length = " + str2.length());
                bgl.d(NoteEditFragment.TAG, "verifyData title =" + str + ", content =" + str2 + " , mIsReady = " + NoteEditFragment.this.cAk);
            }
            if (NoteEditFragment.this.cAk) {
                if (TextUtils.equals(str2, this.cAp.content) && TextUtils.equals(str, this.cAp.title)) {
                    return;
                }
                this.cAp.title = str;
                this.cAp.content = str2;
                if (this.cAp.canWrite()) {
                    bat.aof().b(this.cAp);
                }
            }
        }

        private FontStyle gU(String str) {
            if (str.contains("left")) {
                return FontStyle.JUSTUFYLEFT;
            }
            if (str.contains("right")) {
                return FontStyle.JUSTIFYRIGHT;
            }
            if (str.contains("centre")) {
                return FontStyle.JUSTIFYCENTER;
            }
            return null;
        }

        public boolean aoC() {
            return (this.cio == null || this.cio.get() == null) ? false : true;
        }
    }
}
