package com.mimikko.mimikkoui.share_feature;

import android.widget.TextView;
import def.bxo;
import def.bzt;
import kotlin.s;

/* compiled from: ShareActivity.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n¢\u0006\u0002\b\u0003"}, aMD = {"<anonymous>", "Landroid/widget/TextView;", "kotlin.jvm.PlatformType", "invoke"}, k = 3)
/* loaded from: classes2.dex */
final class ShareActivity$mShareMessage$2 extends bzt implements bxo<TextView> {
    final /* synthetic */ ShareActivity this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ShareActivity$mShareMessage$2(ShareActivity shareActivity) {
        super(0);
        this.this$0 = shareActivity;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // def.bxo
    public final TextView invoke() {
        return (TextView) this.this$0.findViewById(R.id.shareMessage);
    }
}
