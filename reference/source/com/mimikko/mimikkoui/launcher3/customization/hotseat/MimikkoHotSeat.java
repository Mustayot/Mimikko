package com.mimikko.mimikkoui.launcher3.customization.hotseat;

import android.content.Context;
import android.util.AttributeSet;
import com.android.launcher3.Hotseat;

/* loaded from: classes2.dex */
public class MimikkoHotSeat extends Hotseat implements a {
    private b cqE;

    private void Qz() {
    }

    private void ZR() {
    }

    public MimikkoHotSeat(Context context) {
        super(context);
        init();
    }

    public MimikkoHotSeat(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    public MimikkoHotSeat(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init();
    }

    private void init() {
        Qz();
        ZQ();
        ZR();
    }

    private void ZQ() {
        this.cqE = new b(getContext(), this);
        this.cqE.aln();
    }

    public void onDestroy() {
        this.cqE.alo();
    }

    public b getPresenter() {
        return this.cqE;
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.hotseat.a
    public int getHotSeatHeight() {
        return getHeight();
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.hotseat.a
    public com.mimikko.mimikkoui.launcher3.customization.workspace.a getWorkspace() {
        return (com.mimikko.mimikkoui.launcher3.customization.workspace.a) this.pD.jt();
    }
}
