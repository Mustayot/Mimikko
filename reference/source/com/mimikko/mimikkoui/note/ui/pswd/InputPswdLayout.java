package com.mimikko.mimikkoui.note.ui.pswd;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.mimikko.mimikkoui.note.ui.pswd.InputPswdView;
import def.bat;
import def.bau;
import def.bay;
import def.bbb;
import def.bbe;
import def.bgl;
import def.bgx;
import def.bhq;
import def.bht;

/* loaded from: classes2.dex */
public class InputPswdLayout extends RelativeLayout {
    private static final String TAG = "InputPswdLayout";
    public static final int VERIFY = 9;
    private static final long cAR = 200;
    public static final int cAS = 1;
    public static final int cAT = 2;
    public static final int cAU = 3;
    public static final int cAV = 4;
    public static final int cAW = 5;
    public static final int cAX = 6;
    public static final int cAY = 7;
    public static final int cAZ = 8;
    private ImageView cBa;
    private InputPswdView cBb;
    private TextView cBc;
    private TextView cBd;
    private TextView cBe;
    private boolean cBf;
    private String cBg;
    private bau cBh;
    private a cBi;
    private bat czX;
    private int mMode;

    /* loaded from: classes.dex */
    public interface a {
        void a(boolean z, bau bauVar);

        void agJ();

        String getUserId();
    }

    public InputPswdLayout(@NonNull Context context) {
        this(context, null);
    }

    public InputPswdLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public InputPswdLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cBf = false;
        this.cBg = null;
        this.cBh = null;
        this.mMode = -1;
        this.czX = bat.aof();
        cB(context);
        ZR();
    }

    private void cB(Context context) {
        View inflate = LayoutInflater.from(context).inflate(bbe.l.layout_note_input_pswd, this);
        this.cBa = (ImageView) inflate.findViewById(bbe.i.iv_note_toolbar_back);
        this.cBe = (TextView) inflate.findViewById(bbe.i.iv_note_toolbar_title);
        this.cBb = (InputPswdView) inflate.findViewById(bbe.i.view_input_pswd);
        this.cBc = (TextView) inflate.findViewById(bbe.i.tv_pswd_input_complete);
        this.cBd = (TextView) inflate.findViewById(bbe.i.tv_forget_pswd);
    }

    private void ZR() {
        this.cBc.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.pswd.-$$Lambda$InputPswdLayout$3tDp8wTgfqmKJEVTNgxd8wtLXBw
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InputPswdLayout.this.aG(view);
            }
        });
        this.cBd.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.pswd.-$$Lambda$InputPswdLayout$awz9Y-ZfEkpcBPT08S6iBLAJlTM
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InputPswdLayout.this.bJ(view);
            }
        });
        this.cBa.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.note.ui.pswd.-$$Lambda$InputPswdLayout$Hqe4BHFI96a8bzj7jMdUVMnb6Jo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InputPswdLayout.this.aF(view);
            }
        });
        this.cBb.setOnKeyBoardListener(new InputPswdView.a() { // from class: com.mimikko.mimikkoui.note.ui.pswd.-$$Lambda$InputPswdLayout$NbHcxLkaGqJYKxPRy79u2YlmdT8
            @Override // com.mimikko.mimikkoui.note.ui.pswd.InputPswdView.a
            public final void onClickConfirm() {
                InputPswdLayout.this.apw();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aG(View view) {
        apw();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bJ(View view) {
        apj();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aF(View view) {
        close();
    }

    public void setMode(int i) {
        bgl.d(TAG, " setMode mode = " + i);
        this.mMode = i;
        apg();
        aph();
    }

    public void setOnEventListener(a aVar) {
        this.cBi = aVar;
    }

    public void setModel(@NonNull bau bauVar) {
        bgl.d(TAG, " setModel model = " + bauVar.toString());
        this.cBh = bauVar;
        setTitle(bauVar.title);
    }

    private void setTitle(@NonNull String str) {
        this.cBe.setText(str);
    }

    private void apg() {
        if (apk() || aps()) {
            this.cBb.setHintText(getContext().getString(bbe.o.note_input_pswd_hint_lock));
        } else if (apm() || apl()) {
            this.cBb.setHintText(getContext().getString(bbe.o.note_input_pswd_hint_locked_or_unlock));
        }
    }

    private void aph() {
        this.cBd.setVisibility((apk() || aps()) ? 8 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: onClickConfirm, reason: merged with bridge method [inline-methods] */
    public void apw() {
        if (bhq.cD(cAR)) {
            return;
        }
        String password = this.cBb.getPassword();
        if (TextUtils.isEmpty(password)) {
            mj(bbe.o.input_pswd_error_imperfect);
            return;
        }
        bgl.d(TAG, " onClickConfirm mode = " + this.mMode);
        if (apk()) {
            setPassword(password);
            return;
        }
        if (apm()) {
            gY(password);
            return;
        }
        if (apl()) {
            gY(password);
        } else if (aps()) {
            setPassword(password);
        } else if (apt()) {
            gY(password);
        }
    }

    private void gY(String str) {
        if (gZ(str)) {
            close(true);
        }
    }

    private void setPassword(String str) {
        if (this.cBf) {
            if (!TextUtils.equals(this.cBg, str)) {
                mj(bbe.o.note_input_pswd_hint_lock_error);
                return;
            }
            if (this.cBi != null) {
                bay.L(getContext(), this.cBi.getUserId());
            }
            bay.K(getContext(), str);
            close(true);
            return;
        }
        this.cBg = str;
        this.cBb.setHintText(getContext().getString(bbe.o.note_input_pswd_hint_lock_again));
        this.cBb.reset();
        this.cBf = true;
    }

    private boolean gZ(String str) {
        if (bay.Y(str, bay.eV(getContext()))) {
            return true;
        }
        mj(bbe.o.input_pswd_error);
        return false;
    }

    private void apj() {
        if (this.cBi == null || bhq.cD(cAR)) {
            return;
        }
        this.cBi.agJ();
    }

    public void aoQ() {
        reset();
        setMode(8);
    }

    public void reset() {
        this.cBb.reset();
        this.mMode = -1;
        this.cBh = null;
        this.cBg = null;
        this.cBf = false;
    }

    private void gW(String str) {
        bht.a(getContext(), str);
    }

    private void mj(@StringRes int i) {
        bht.K(getContext(), i);
    }

    public boolean apk() {
        return this.mMode == 1;
    }

    public boolean apl() {
        return this.mMode == 2;
    }

    public boolean apm() {
        return apn() || apo() || app() || apq() || apr();
    }

    public boolean apn() {
        return this.mMode == 3;
    }

    public boolean apo() {
        return this.mMode == 4;
    }

    public boolean app() {
        return this.mMode == 5;
    }

    public boolean apq() {
        return this.mMode == 6;
    }

    public boolean apr() {
        return this.mMode == 7;
    }

    public boolean aps() {
        return this.mMode == 8;
    }

    public boolean apt() {
        return this.mMode == 9;
    }

    private void close(boolean z) {
        this.cBb.clearFocus();
        bgx.hide(this.cBb);
        if (this.cBi != null) {
            this.cBi.a(z, this.cBh);
        }
    }

    public void close() {
        close(false);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        apu();
        postDelayed(new Runnable() { // from class: com.mimikko.mimikkoui.note.ui.pswd.-$$Lambda$InputPswdLayout$chbzUELikzXLka94YVP6uMrel2w
            @Override // java.lang.Runnable
            public final void run() {
                InputPswdLayout.this.apv();
            }
        }, 100L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void apv() {
        this.cBb.requestFocus();
        bgx.bY(this.cBb);
    }

    private void apu() {
        bbb.a(getContext(), this.czX.H(getContext(), bay.eQ(getContext())).czw, this, 10);
    }
}
