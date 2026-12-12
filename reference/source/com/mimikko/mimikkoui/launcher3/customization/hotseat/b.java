package com.mimikko.mimikkoui.launcher3.customization.hotseat;

import android.content.Context;
import com.android.launcher3.CellLayout;
import def.ays;
import def.bhp;

/* compiled from: MimikkoHotseatPresenter.java */
/* loaded from: classes2.dex */
public class b {
    private Context context;
    private a cqF;
    private ays cqG;
    private ays.a cqH = new ays.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.hotseat.b.1
        @Override // def.ays.a
        public boolean h(CellLayout cellLayout) {
            return cellLayout.hy();
        }

        @Override // def.ays.a
        public void bb(float f) {
            CellLayout layout = b.this.cqF.getLayout();
            layout.setY(b.this.cqF.getHotSeatHeight() * f);
            if (f < 1.0f && layout.getVisibility() != 0) {
                layout.setVisibility(0);
            } else {
                if (f < 1.0f || layout.getVisibility() == 8) {
                    return;
                }
                layout.setVisibility(8);
            }
        }
    };

    public b(Context context, a aVar) {
        this.context = context;
        this.cqF = aVar;
    }

    public void aln() {
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.hotseat.-$$Lambda$b$bLBdI8774RbVt-kSFrZxqekV7t4
            @Override // java.lang.Runnable
            public final void run() {
                b.this.alq();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void alq() {
        refresh();
        this.cqG = new ays();
        if (this.cqF.getWorkspace() != null) {
            this.cqG.a(this.cqF.getWorkspace(), this.cqH);
        }
    }

    public void refresh() {
        bhp.F(new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.hotseat.-$$Lambda$b$Iu7SkYbbCxaoHW-bhW5qcpzPtgY
            @Override // java.lang.Runnable
            public final void run() {
                b.this.alp();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void alp() {
        if (this.cqF.getLayout() != null) {
            this.cqF.getLayout().setY(0.0f);
        }
    }

    public void alo() {
        if (this.cqG != null) {
            this.cqG.alC();
        }
    }
}
