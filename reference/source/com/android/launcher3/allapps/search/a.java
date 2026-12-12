package com.android.launcher3.allapps.search;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.TextView;
import com.android.launcher3.ExtendedEditText;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.bf;
import com.android.launcher3.discovery.AppDiscoveryUpdateState;
import com.android.launcher3.util.t;
import def.avd;
import java.util.ArrayList;

/* compiled from: AllAppsSearchBarController.java */
/* loaded from: classes.dex */
public class a implements TextWatcher, TextView.OnEditorActionListener, ExtendedEditText.a {
    protected ExtendedEditText QA;
    protected d QB;
    protected InputMethodManager QC;
    protected InterfaceC0013a Qz;
    protected String mQuery;
    protected Launcher pD;

    /* compiled from: AllAppsSearchBarController.java */
    /* renamed from: com.android.launcher3.allapps.search.a$a, reason: collision with other inner class name */
    public interface InterfaceC0013a {
        void a(@Nullable com.android.launcher3.discovery.b bVar, @NonNull AppDiscoveryUpdateState appDiscoveryUpdateState);

        void e(String str, ArrayList<com.android.launcher3.util.b> arrayList);

        void oy();
    }

    @Override // android.text.TextWatcher
    public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    @Override // android.text.TextWatcher
    public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    public void setVisibility(int i) {
        this.QA.setVisibility(i);
    }

    public final void a(d dVar, ExtendedEditText extendedEditText, Launcher launcher, InterfaceC0013a interfaceC0013a) {
        this.Qz = interfaceC0013a;
        this.pD = launcher;
        this.QA = extendedEditText;
        this.QA.addTextChangedListener(this);
        this.QA.setOnEditorActionListener(this);
        this.QA.setOnBackKeyListener(this);
        this.QC = (InputMethodManager) this.QA.getContext().getSystemService("input_method");
        this.QB = dVar;
    }

    @Override // android.text.TextWatcher
    public void afterTextChanged(Editable editable) {
        this.mQuery = editable.toString();
        if (this.mQuery.isEmpty()) {
            this.QB.aG(true);
            this.Qz.oy();
        } else {
            this.QB.aG(false);
            this.QB.a(this.mQuery, this.Qz);
        }
    }

    public void ot() {
        if (TextUtils.isEmpty(this.mQuery)) {
            return;
        }
        this.QB.aG(false);
        this.QB.a(this.mQuery, this.Qz);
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
        return this.pD.a(textView, t.q(this.pD, charSequence), (aa) null);
    }

    @Override // com.android.launcher3.ExtendedEditText.a
    public boolean iv() {
        if (!bf.b(this.QA.getEditableText().toString()).isEmpty()) {
            return false;
        }
        reset();
        return true;
    }

    public void reset() {
        ov();
        this.Qz.oy();
        this.QA.setText("");
        this.mQuery = null;
        ou();
    }

    protected void ou() {
        this.QC.hideSoftInputFromWindow(this.QA.getWindowToken(), 0);
    }

    protected void ov() {
        View focusSearch = this.QA.focusSearch(avd.bTV);
        if (focusSearch != null) {
            focusSearch.requestFocus();
        }
    }

    public void ow() {
        this.QA.is();
    }

    public boolean ox() {
        return this.QA.isFocused();
    }
}
