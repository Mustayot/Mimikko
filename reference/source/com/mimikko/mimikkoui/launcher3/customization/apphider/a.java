package com.mimikko.mimikkoui.launcher3.customization.apphider;

import android.app.Activity;
import android.text.TextUtils;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.android.launcher3.ba;
import com.mimikko.mimikkoui.launcher3.customization.apphider.dots.DotsContainer;
import com.uchia.patternview.Cell;
import com.uchia.patternview.UltimatePatternView;
import com.uchia.patternview.rules.enums.PatternType;
import def.bhp;
import def.bjo;
import def.ga;
import def.yt;
import def.yw;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Objects;

/* compiled from: AppHiderPasswordPresenter.java */
/* loaded from: classes2.dex */
public class a implements Cell.b, UltimatePatternView.d {
    private static final int cnt = 4;
    private static final String cnu = "AppHiderPassword";
    private static final String cnv = "AppHiderLockType";
    public static final boolean cnw = false;
    private final Activity bUp;
    private String cnA;
    private FrameLayout cnB;
    private Button cnC;
    private Button cnD;
    private TextView cnE;
    private UltimatePatternView cnF;
    private DotsContainer cnG;
    private PatternType cnH;
    private LinkedList<String> cnI = new LinkedList<>();
    private final yt<String> cnx;
    private final yt<PatternType> cny;
    private States cnz;

    a(Activity activity) {
        this.cnH = PatternType.Gesture;
        this.bUp = activity;
        this.cnC = (Button) activity.findViewById(ba.j.button);
        this.cnC.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$a$wLQHgt9NLOVXOF1lBZqiVAylDXk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                a.this.aC(view);
            }
        });
        this.cnD = (Button) activity.findViewById(ba.j.change_pwd);
        this.cnD.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$a$Q5NkRi5fA7H3z7TXKXHlR0MHe3Q
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                a.this.aM(view);
            }
        });
        this.cnE = (TextView) activity.findViewById(ba.j.status_text);
        this.cnG = (DotsContainer) activity.findViewById(ba.j.dot_container);
        this.cnB = (FrameLayout) activity.findViewById(ba.j.buttonGroup);
        this.cnF = (UltimatePatternView) activity.findViewById(ba.j.pattern_view);
        this.cnF.setOnPatternSelectedListener(this);
        this.cnx = yw.b(bjo.gI(activity)).B(cnu, "");
        this.cny = bjo.gH(activity).a(cnv, (String) PatternType.Gesture, (Class<String>) PatternType.class);
        this.cnH = this.cny.get();
        if (ajZ()) {
            a(States.New);
        } else {
            a(States.Normal);
        }
        this.cnF.setPatternType(this.cnH);
        this.cnF.a(3, 2, new $$Lambda$jqtMiCbBScb5iy92aBY3dKQgAxA(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aC(View view) {
        ajX();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aM(View view) {
        ajW();
    }

    public String ajR() {
        switch (ajU()) {
            case New:
            case Normal:
            case SwitchPatternMode:
                if (this.cnH == PatternType.Gesture) {
                    return this.bUp.getString(ba.q.app_hider_number_choice);
                }
                return this.bUp.getString(ba.q.app_hider_gesture_choice);
            case NewConfirm:
            default:
                return "";
        }
    }

    private String ajS() {
        int i = AnonymousClass1.cnJ[ajU().ordinal()];
        if (i == 3 || i == 5) {
            return this.bUp.getString(ba.q.app_hider_cancel);
        }
        return this.bUp.getString(ba.q.app_hider_change_password);
    }

    public String ajT() {
        switch (ajU()) {
            case New:
                return this.bUp.getString(ba.q.app_hider_setup_password);
            case Normal:
                if (this.cnH == PatternType.Gesture) {
                    return this.bUp.getString(ba.q.app_hider_input_password_gesture);
                }
                return this.bUp.getString(ba.q.app_hider_input_password_number);
            case SwitchPatternMode:
                if (ajZ()) {
                    return this.bUp.getString(ba.q.app_hider_setup_password);
                }
                if (this.cnH == PatternType.Gesture) {
                    return this.bUp.getString(ba.q.app_hider_input_prev_password_gesture);
                }
                return this.bUp.getString(ba.q.app_hider_input_prev_password_number);
            case NewConfirm:
                return this.bUp.getString(ba.q.app_hider_confirm_password);
            case Reset:
                return this.bUp.getString(ba.q.app_hider_reset_password);
            default:
                return "";
        }
    }

    public States ajU() {
        return this.cnz;
    }

    public void a(States states) {
        this.cnz = states;
        this.cnE.setText(ajT());
        this.cnC.setText(ajR());
        this.cnD.setText(ajS());
        this.cnG.setVisibility(this.cnH == PatternType.Gesture ? 4 : 0);
        b(states);
    }

    private void b(States states) {
        boolean ajZ = ajZ();
        this.cnD.setVisibility((ajU() == States.New || ajU() == States.NewConfirm || ajZ) ? 8 : 0);
        this.cnC.setVisibility((ajU() == States.Reset || ajU() == States.SwitchPatternMode) ? 8 : 0);
        if (states == States.New || ajZ) {
            ((FrameLayout.LayoutParams) this.cnC.getLayoutParams()).gravity = 17;
            this.cnB.requestLayout();
        } else if (states == States.Reset || states == States.SwitchPatternMode) {
            ((FrameLayout.LayoutParams) this.cnD.getLayoutParams()).gravity = 17;
            this.cnB.requestLayout();
        } else {
            ((FrameLayout.LayoutParams) this.cnC.getLayoutParams()).gravity = 19;
            ((FrameLayout.LayoutParams) this.cnD.getLayoutParams()).gravity = 21;
            this.cnB.requestLayout();
        }
    }

    private void ajV() {
        if (this.cnH == PatternType.Number) {
            this.cnG.setDotsToInputState(0);
            this.cnI.clear();
        } else {
            this.cnF.aEW();
        }
    }

    public void ajW() {
        switch (ajU()) {
            case Normal:
                a(States.Reset);
                ajV();
                break;
            case SwitchPatternMode:
            case Reset:
                a(States.Normal);
                ajV();
                break;
        }
    }

    private void ajX() {
        if (ajZ()) {
            ajY();
            a(States.New);
        } else {
            ajV();
            a(States.SwitchPatternMode);
        }
    }

    private void ajY() {
        this.cnH = this.cnH == PatternType.Gesture ? PatternType.Number : PatternType.Gesture;
        this.cnF.setPatternType(this.cnH);
        this.cnF.a(3, 2, new $$Lambda$jqtMiCbBScb5iy92aBY3dKQgAxA(this));
    }

    private boolean ajZ() {
        return TextUtils.isEmpty(this.cnx.get());
    }

    boolean gv(String str) {
        if (ajU() != States.Normal && this.cnH == PatternType.Number) {
            this.cnG.setDotsToInputState(0);
            this.cnI.clear();
        }
        switch (ajU()) {
            case New:
                this.cnA = str;
                a(States.NewConfirm);
                return true;
            case Normal:
                if (Objects.equals(this.cnx.get(), str)) {
                    this.bUp.setResult(-1);
                    ga.ff().R("/apphider/main").C(this.bUp);
                    bhp.d(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$a$EeJeSIZStVbvV030JWyF0t2isx8
                        @Override // java.lang.Runnable
                        public final void run() {
                            a.this.akb();
                        }
                    }, 500L);
                    return true;
                }
                this.cnG.y(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$a$IsS-YB9piauOkoemPazEnhrNcxY
                    @Override // java.lang.Runnable
                    public final void run() {
                        a.this.aka();
                    }
                });
                return false;
            case SwitchPatternMode:
                String str2 = this.cnx.get();
                if (TextUtils.isEmpty(str2) || Objects.equals(str2, str)) {
                    ajY();
                    a(States.New);
                } else {
                    a(States.Normal);
                }
                return true;
            case NewConfirm:
                if (Objects.equals(this.cnA, str)) {
                    this.cnx.set(str);
                    this.cny.set(this.cnH);
                    a(States.Normal);
                    return true;
                }
                a(States.New);
                return false;
            case Reset:
                if (!Objects.equals(this.cnx.get(), str)) {
                    return false;
                }
                a(States.New);
                return true;
            default:
                return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void akb() {
        this.bUp.finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aka() {
        this.cnG.setDotsToInputState(0);
        this.cnI.clear();
    }

    @Override // com.uchia.patternview.UltimatePatternView.d
    public void gw(String str) {
        if (this.cnI.size() + 1 > 4) {
            return;
        }
        if (this.cnI.size() < 4) {
            this.cnI.add(str);
            this.cnG.akd();
            if (this.cnI.size() < 4) {
                return;
            }
        }
        StringBuilder sb = new StringBuilder();
        Iterator<String> it = this.cnI.iterator();
        while (it.hasNext()) {
            sb.append(it.next());
        }
        gv(sb.toString());
    }

    @Override // com.uchia.patternview.Cell.b
    public void click(Cell cell) {
        if (this.cnI.isEmpty()) {
            return;
        }
        this.cnG.ake();
        this.cnI.removeLast();
    }
}
