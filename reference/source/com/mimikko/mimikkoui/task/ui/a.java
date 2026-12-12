package com.mimikko.mimikkoui.task.ui;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.ui.BrowseMaskLayout;
import def.bgl;
import java.util.List;

/* compiled from: BrowseMask.java */
/* loaded from: classes2.dex */
public class a implements com.mimikko.mimikkoui.task.c, BrowseMaskLayout.a {
    private static final String TAG = "a";
    private boolean HG;
    private C0076a cPF;
    private BrowseMaskLayout cPG;
    private b cPH;
    private ViewGroup mParent;

    /* compiled from: BrowseMask.java */
    public interface b {
        void onNextStep(@NonNull a aVar, int i);
    }

    private a(C0076a c0076a) {
        this.HG = false;
        this.cPF = c0076a;
        if (this.cPF.cPJ == null || this.cPF.cPI == null) {
            bgl.d(TAG, " mDrawables == null || mTaskEvent == null ");
            return;
        }
        if (this.cPF.cPI.max < (this.cPF.cPK + this.cPF.cPJ.size()) - 1) {
            bgl.d(TAG, " totalStep > maxStep ");
            return;
        }
        this.cPG = new BrowseMaskLayout(c0076a.mContext);
        this.cPG.setStep(this.cPF.cPK + "");
        this.cPG.setMaxStep(this.cPF.cPI.max + "");
        this.cPG.setDrawable(this.cPF.cPJ);
        this.cPG.setMask(this);
        this.cPG.setOnTaskBrowseEventListener(this);
    }

    @Override // com.mimikko.mimikkoui.task.c
    public Context getContext() {
        if (this.mParent != null) {
            return this.mParent.getContext();
        }
        return null;
    }

    @Override // com.mimikko.mimikkoui.task.c
    public TaskEvent asL() {
        return this.cPF.cPI;
    }

    @Override // com.mimikko.mimikkoui.task.c
    public void close() {
        asR();
    }

    public void aa(@NonNull Activity activity) {
        a(activity, (b) null);
    }

    public void a(@NonNull Activity activity, b bVar) {
        a((ViewGroup) activity.getWindow().getDecorView().findViewById(R.id.content), bVar);
    }

    private void a(@NonNull ViewGroup viewGroup, b bVar) {
        if (this.cPG == null) {
            bgl.d(TAG, " mBuilder.mMaskView == null ");
            return;
        }
        this.cPH = bVar;
        this.mParent = viewGroup;
        this.cPG.setAlpha(0.0f);
        this.mParent.addView(this.cPG, -1, -1);
        if (this.cPF.cPL) {
            this.cPG.animate().alpha(1.0f).setDuration(250L).withStartAction(new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$a$xjMxX14XU_kpTr7kg0CYjGI_dUY
                @Override // java.lang.Runnable
                public final void run() {
                    a.this.akG();
                }
            }).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$a$TRTR1oD7vXvrjyA9R2LP0u6d8_s
                @Override // java.lang.Runnable
                public final void run() {
                    a.this.asU();
                }
            }).start();
        } else {
            this.cPG.setAlpha(1.0f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void akG() {
        this.HG = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void asU() {
        this.HG = false;
    }

    @Override // com.mimikko.mimikkoui.task.ui.BrowseMaskLayout.a
    public void asP() {
        if (this.HG) {
            return;
        }
        asR();
    }

    @Override // com.mimikko.mimikkoui.task.ui.BrowseMaskLayout.a
    public void ny(int i) {
        if (this.HG || this.mParent == null) {
            return;
        }
        if (i == this.cPF.cPJ.size() - 1) {
            asQ();
        } else {
            this.cPG.setViewPagetPosition(i + 1);
        }
    }

    private void asQ() {
        if (this.cPH != null) {
            this.cPH.onNextStep(this, this.cPF.cPI.progress + 1);
        }
    }

    @Override // com.mimikko.mimikkoui.task.ui.BrowseMaskLayout.a
    public void nz(int i) {
        if (this.cPG != null) {
            int i2 = i + this.cPF.cPK;
            this.cPF.cPI.progress = i2;
            this.cPG.setStep(i2 + "");
        }
    }

    public void asR() {
        if (this.mParent != null) {
            if (this.cPF.cPL) {
                this.cPG.animate().alpha(0.0f).setDuration(250L).withStartAction(new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$a$7zW_4vL584yiocZGwTlNyLHed0Y
                    @Override // java.lang.Runnable
                    public final void run() {
                        a.this.asT();
                    }
                }).withEndAction(new Runnable() { // from class: com.mimikko.mimikkoui.task.ui.-$$Lambda$a$1UbSQLP_8f6duMQj-Y21695gIoM
                    @Override // java.lang.Runnable
                    public final void run() {
                        a.this.asS();
                    }
                }).start();
            } else {
                this.mParent.removeView(this.cPG);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void asT() {
        this.HG = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void asS() {
        this.mParent.removeView(this.cPG);
        this.HG = false;
    }

    /* compiled from: BrowseMask.java */
    /* renamed from: com.mimikko.mimikkoui.task.ui.a$a, reason: collision with other inner class name */
    public static class C0076a {
        private TaskEvent cPI;
        private List<Drawable> cPJ;
        private int cPK;
        private boolean cPL = true;
        private Context mContext;

        public C0076a(Context context, TaskEvent taskEvent) {
            this.mContext = context;
            this.cPI = taskEvent;
        }

        public C0076a bh(List<Drawable> list) {
            this.cPJ = list;
            return this;
        }

        public C0076a nA(int i) {
            this.cPK = i;
            return this;
        }

        public C0076a eA(boolean z) {
            this.cPL = z;
            return this;
        }

        public a asV() {
            return new a(this);
        }
    }
}
