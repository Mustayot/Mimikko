package com.mimikko.servant.function.debug;

import android.content.Context;
import android.os.Build;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.ScrollView;
import android.widget.TextView;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.mimikko.servant.b;
import com.mimikko.servant.models.ActionCategory;
import com.mimikko.servant.models.ServantAction;
import com.mimikko.servant.utils.d;
import def.atf;
import def.atp;
import def.atr;
import def.avd;
import def.bgl;
import def.bgt;
import def.bhk;
import def.bhm;
import io.reactivex.annotations.NonNull;
import java.util.ArrayList;
import java.util.List;

/* compiled from: ServantDebugWindowManager.java */
/* loaded from: classes.dex */
public class b implements View.OnTouchListener {
    private static final String TAG = "ServantDebugWindowManager";
    private static final int bVt;
    private int bVT;
    private WindowManager bVu;
    private float cgc;
    private float cgd;
    private float cge;
    private float cgf;
    private float cgg;
    private float cgh;
    private ScrollView dcT;
    private View dgJ;
    private TextView dgK;
    private View dgL;
    private List<ServantAction> dgM = new ArrayList();
    private List<ActionCategory> dgN = new ArrayList();
    private Context mContext;
    private WindowManager.LayoutParams mLayoutParams;
    private int mOffsetX;
    private TextView mTextView;

    static {
        bVt = Build.VERSION.SDK_INT >= 26 ? 2038 : 2002;
    }

    /* compiled from: ServantDebugWindowManager.java */
    /* loaded from: classes2.dex */
    private static class a {
        static final b dgO = new b();

        private a() {
        }
    }

    public static b axO() {
        return a.dgO;
    }

    public WindowManager dA(Context context) {
        if (this.bVu == null) {
            this.bVu = (WindowManager) context.getApplicationContext().getSystemService("window");
        }
        return this.bVu;
    }

    public void gX(@NonNull Context context) {
        if (this.dgJ != null) {
            return;
        }
        this.bVT = bhm.fn(context);
        this.mContext = context.getApplicationContext();
        WindowManager dA = dA(this.mContext);
        this.bVu = dA;
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        layoutParams.type = bVt;
        int dip2px = bgt.dip2px(context, 100.0f);
        this.mOffsetX = bgt.dip2px(context, 10.0f);
        layoutParams.gravity = 8388659;
        layoutParams.x = this.mOffsetX;
        layoutParams.y = 0;
        layoutParams.format = 1;
        layoutParams.width = bhk.gl(context) - (this.mOffsetX * 2);
        layoutParams.height = dip2px;
        layoutParams.flags = 40;
        this.dgJ = LayoutInflater.from(context).inflate(b.l.layout_servant_debug_window, (ViewGroup) null);
        this.mTextView = (TextView) this.dgJ.findViewById(b.i.text);
        this.dgL = this.dgJ.findViewById(b.i.btn_reorder);
        this.dgL.setOnTouchListener(this);
        this.dcT = (ScrollView) this.dgJ.findViewById(b.i.scrollView);
        this.dgJ.findViewById(b.i.btn_settings).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$b$e_Ru_QimOMXTKD8fiyZAZTH5o2M
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                b.cy(view);
            }
        });
        this.dgK = (TextView) this.dgJ.findViewById(b.i.btn_play);
        this.dgK.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$b$o3T7uaDb_H5nwPjuG9wP1VDdL2Y
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                b.this.cx(view);
            }
        });
        dA.addView(this.dgJ, layoutParams);
        this.mLayoutParams = layoutParams;
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void cy(View view) {
        atr.XL().eA("/servant/debug").XN();
    }

    public void e(List<ServantAction> list, List<ActionCategory> list2) {
        this.dgM.clear();
        this.dgM.addAll(list);
        this.dgN.clear();
        this.dgN.addAll(list2);
    }

    public List<ServantAction> axP() {
        return this.dgM;
    }

    public List<ActionCategory> axQ() {
        return this.dgN;
    }

    public void gY(@NonNull Context context) {
        if (this.dgJ != null) {
            dA(context).removeView(this.dgJ);
            com.mimikko.common.utils.eventbus.a.XT().aq(this);
            this.dgJ = null;
        }
        this.dgM.clear();
        this.dgN.clear();
        d.hc(context).ayR();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cx(View view) {
        d hc = d.hc(view.getContext());
        if (!hc.isPlaying()) {
            this.dgK.setText("暂停");
            if (hc.ayP()) {
                hc.bx(this.dgM);
                return;
            } else {
                hc.ayO();
                return;
            }
        }
        hc.ayQ();
        this.dgK.setText("开始");
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIr, XW = EventThread.MAIN_THREAD)
    public void b(ServantOrder servantOrder) {
        String str;
        bgl.d(TAG, "onReceiveSound: " + servantOrder);
        if (servantOrder == null || this.mTextView == null) {
            return;
        }
        int cL = cL(servantOrder.getActionId());
        if (cL >= 0) {
            str = (cL + 1) + atp.bKk + this.dgM.size();
        } else {
            str = "LOG";
        }
        this.mTextView.append("\n" + str + ":" + servantOrder.getActionId() + ":" + servantOrder.getActionName() + ":" + servantOrder.getSoundStr());
        this.dcT.post(new Runnable() { // from class: com.mimikko.servant.function.debug.-$$Lambda$b$oSDlAw_7AVseZF8ULr78U4R4VUM
            @Override // java.lang.Runnable
            public final void run() {
                b.this.axR();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void axR() {
        this.dcT.fullScroll(avd.bTV);
    }

    private int cL(long j) {
        for (int i = 0; i < this.dgM.size(); i++) {
            if (this.dgM.get(i).getId() != null && this.dgM.get(i).getId().longValue() == j) {
                return i;
            }
        }
        return -1;
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        if (view != this.dgL) {
            return false;
        }
        switch (motionEvent.getAction()) {
            case 0:
                this.cgg = motionEvent.getX();
                this.cgh = motionEvent.getY();
                this.cge = motionEvent.getRawX();
                this.cgf = motionEvent.getRawY();
                this.cgc = this.cge;
                this.cgd = this.cgf;
                return true;
            case 1:
                this.cgc = motionEvent.getRawX();
                this.cgd = motionEvent.getRawY();
                break;
            case 2:
                this.cgc = motionEvent.getRawX();
                this.cgd = motionEvent.getRawY();
                agV();
                return true;
            case 3:
                break;
            default:
                return true;
        }
        this.cgg = 0.0f;
        this.cgh = 0.0f;
        this.cge = 0.0f;
        this.cgf = 0.0f;
        this.cgc = 0.0f;
        this.cgd = 0.0f;
        return true;
    }

    private void agV() {
        this.mLayoutParams.x = this.mOffsetX;
        this.mLayoutParams.y = ((int) (this.cgd - this.cgh)) - this.bVT;
        this.bVu.updateViewLayout(this.dgJ, this.mLayoutParams);
    }
}
