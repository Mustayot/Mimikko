package com.mimikko.mimikkoui.note.ui.todo;

import android.content.Context;
import android.content.Intent;
import android.support.annotation.Nullable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.View;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import android.widget.EditText;
import com.mimikko.mimikkoui.note.base.BaseFragment;
import com.mimikko.mimikkoui.note.ui.todo.NoteTodoFragment;
import com.mimikko.mimikkoui.note.widgets.SimpleToolbar;
import def.bas;
import def.bat;
import def.bau;
import def.bay;
import def.bba;
import def.bbb;
import def.bbc;
import def.bbe;
import def.bgl;
import java.lang.ref.WeakReference;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class NoteTodoFragment extends BaseFragment {
    private static final String TAG = "NoteTodoFragment";
    private static final String czU = "android";
    private boolean cAk = false;
    View cBF;
    View cBG;
    SimpleToolbar cBH;
    EditText cBI;
    bau cBJ;
    bau cBK;
    private bbc czW;
    bat czX;
    WebView mWebView;

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected int getLayoutId() {
        return bbe.l.fragment_note_todo;
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void bG(@Nullable View view) {
        this.cBH = (SimpleToolbar) view.findViewById(bbe.i.layout_note_todo_toolbar);
        this.cBI = (EditText) view.findViewById(bbe.i.et_note_todo_title);
        this.mWebView = (WebView) view.findViewById(bbe.i.webview_todo_editor);
        this.cBF = view.findViewById(bbe.i.layout_note_todo_parent);
        this.cBG = view.findViewById(bbe.i.layout_note_todo_parent_wrap);
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void aca() {
        this.czX = bat.aof();
        this.czW = new bbc(this.mWebView, bbc.cCf);
        this.czW.hl("todo");
        apy();
        Intent intent = getActivity().getIntent();
        long longExtra = intent.getLongExtra(bas.cyv, -1L);
        long longExtra2 = intent.getLongExtra(bas.cyw, -101L);
        bgl.d(TAG, "onInitData... id = " + longExtra + ", parentId = " + longExtra2);
        this.cBJ = longExtra >= 0 ? this.czX.ck(longExtra) : this.czX.cn(longExtra2);
        if (this.cBJ == null) {
            bgl.e(TAG, "onInitData mTodoData is null, id=" + longExtra);
            getActivity().finish();
            return;
        }
        this.cBH.getToolbarTitleView().setText(longExtra >= 0 ? this.cBJ.title : getString(bbe.o.text_note_todo_title));
        if (longExtra >= 0) {
            this.cBF.setFocusable(true);
            this.cBF.setFocusableInTouchMode(true);
        } else {
            this.czW.apE();
        }
        this.cBI.setText(this.cBJ.title);
        if (!TextUtils.isEmpty(this.cBJ.content)) {
            this.czW.a(this.cBJ.content, new ValueCallback() { // from class: com.mimikko.mimikkoui.note.ui.todo.-$$Lambda$NoteTodoFragment$e31RSngqdpVy8eiJKqm5FgEs8Co
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    NoteTodoFragment.this.hd((String) obj);
                }
            });
        } else {
            this.cAk = true;
        }
        this.cBK = (bau) this.cBJ.clone();
        bgl.d(TAG, "onInitData... contents = " + this.cBJ.content + ", title = " + this.cBJ.title);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void hd(String str) {
        this.cAk = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        getActivity().finish();
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseFragment
    protected void acf() {
        this.cBH.getToolbarBackView().setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.todo.-$$Lambda$NoteTodoFragment$NP4pUC0zckQJtHm2jbnLwnVQeVI
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                NoteTodoFragment.this.aL(view);
            }
        });
        apz();
        this.mWebView.addJavascriptInterface(new a(this, this.cBK, this.cBJ), czU);
        this.cBI.addTextChangedListener(new TextWatcher() { // from class: com.mimikko.mimikkoui.note.ui.todo.NoteTodoFragment.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                NoteTodoFragment.this.cBJ.title = NoteTodoFragment.this.cBI.getText().toString();
            }
        });
    }

    @Override // android.app.Fragment
    public void onPause() {
        super.onPause();
        if (bas.cyi) {
            bgl.d(TAG, " - onPause");
        }
        if (this.czW == null) {
            return;
        }
        this.czW.c("requestContent();", new ValueCallback() { // from class: com.mimikko.mimikkoui.note.ui.todo.-$$Lambda$NoteTodoFragment$cDX2dbAXRm9-BJvFn3RnSi1J0D0
            @Override // android.webkit.ValueCallback
            public final void onReceiveValue(Object obj) {
                NoteTodoFragment.hc((String) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void hc(String str) {
        bgl.d(TAG, "requestContent onReceiveValue=" + str);
    }

    @Override // android.app.Fragment
    public void onDestroy() {
        if (bas.cyi) {
            bgl.d(TAG, " onDestroy");
        }
        if (this.mWebView == null) {
            return;
        }
        this.mWebView.clearCache(true);
        this.mWebView.clearFormData();
        this.mWebView.clearMatches();
        this.mWebView.clearSslPreferences();
        this.mWebView.clearDisappearingChildren();
        this.mWebView.clearHistory();
        this.mWebView.clearAnimation();
        this.mWebView.removeAllViews();
        this.mWebView.freeMemory();
        this.mWebView = null;
        super.onDestroy();
    }

    private void apy() {
        bbb.a(getActivity(), this.czX.H(getActivity(), bay.eQ(this.mContext)).czw, this.cBF, 10);
    }

    private void apz() {
        final int dimensionPixelSize = getResources().getDimensionPixelSize(bbe.g.note_editor_padding);
        bba.a(getActivity(), new bba.a() { // from class: com.mimikko.mimikkoui.note.ui.todo.NoteTodoFragment.2
            @Override // def.bba.a
            public void mf(int i) {
                NoteTodoFragment.this.cBG.setPadding(NoteTodoFragment.this.cBG.getPaddingLeft(), NoteTodoFragment.this.cBG.getPaddingTop(), NoteTodoFragment.this.cBG.getPaddingRight(), 0);
            }

            @Override // def.bba.a
            public void mg(int i) {
                NoteTodoFragment.this.cBG.setPadding(NoteTodoFragment.this.cBG.getPaddingLeft(), NoteTodoFragment.this.cBG.getPaddingTop(), NoteTodoFragment.this.cBG.getPaddingRight(), dimensionPixelSize);
            }
        });
    }

    public void gR(String str) {
        if (bas.cyi) {
            bgl.d(TAG, "onTextChanged contents = " + str);
        }
    }

    class a {
        bau cAp;
        bau cBM;
        WeakReference<NoteTodoFragment> cio;
        Context mContext;

        public a(NoteTodoFragment noteTodoFragment, bau bauVar, bau bauVar2) {
            this.cio = new WeakReference<>(noteTodoFragment);
            this.cAp = bauVar;
            this.cBM = bauVar2;
            this.mContext = noteTodoFragment.getActivity().getApplicationContext();
        }

        @JavascriptInterface
        public void sendExistingContent(String str) {
            if (aoC()) {
                this.cio.get().gR(str);
            }
        }

        @JavascriptInterface
        public void documentSent(final String str) {
            if (bas.cyi) {
                bgl.d(NoteTodoFragment.TAG, "documentSent jsonContent=" + str);
            }
            new Thread(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.todo.-$$Lambda$NoteTodoFragment$a$SeHQSPRpoVDGqNriWNkXkxxjdBY
                @Override // java.lang.Runnable
                public final void run() {
                    NoteTodoFragment.a.this.hg(str);
                }
            }).start();
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* renamed from: he, reason: merged with bridge method [inline-methods] */
        public void hg(String str) {
            if (bas.cyi) {
                bgl.d(NoteTodoFragment.TAG, "verifyData jsonContent =" + str + ", mIsReady = " + NoteTodoFragment.this.cAk);
            }
            if (NoteTodoFragment.this.cAk) {
                String str2 = this.cBM.title;
                if (TextUtils.isEmpty(str2)) {
                    str2 = hf(str);
                }
                if (bas.cyi) {
                    bgl.d(NoteTodoFragment.TAG, "verifyData title =" + str2);
                }
                if (TextUtils.isEmpty(str2)) {
                    return;
                }
                if (TextUtils.equals(str2, this.cAp.title) && TextUtils.equals(str, this.cAp.content)) {
                    return;
                }
                this.cBM.title = str2;
                this.cBM.content = str;
                this.cAp.title = this.cBM.title;
                this.cAp.content = str;
                NoteTodoFragment.this.czX.b(this.cAp);
            }
        }

        private String hf(String str) {
            try {
                return new JSONObject(str).getString("title");
            } catch (Exception e) {
                bgl.e(NoteTodoFragment.TAG, "getTitle: ", e);
                return null;
            }
        }

        @JavascriptInterface
        public void documentEmpty() {
            if (bas.cyi) {
                bgl.d(NoteTodoFragment.TAG, "documentEmpty ");
            }
        }

        @JavascriptInterface
        public void contentFilled() {
            if (bas.cyi) {
                bgl.d(NoteTodoFragment.TAG, "contentFilled ");
            }
        }

        @JavascriptInterface
        public void contentInvalid(String str) {
            if (bas.cyi) {
                bgl.d(NoteTodoFragment.TAG, "contentInvalid reason=" + str);
            }
        }

        @JavascriptInterface
        public void log(String str) {
            bgl.d(NoteTodoFragment.TAG, "log = " + str);
        }

        public boolean aoC() {
            return (this.cio == null || this.cio.get() == null) ? false : true;
        }
    }
}
