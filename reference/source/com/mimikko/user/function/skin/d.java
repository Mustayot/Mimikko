package com.mimikko.user.function.skin;

import android.content.Context;
import com.mimikko.user.b;
import com.mimikko.user.function.skin.c;
import com.mimikko.user.theme.a;
import def.bht;
import def.big;
import def.bja;
import def.bjl;
import def.bma;

/* compiled from: SelectedSkinPresenter.java */
/* loaded from: classes2.dex */
public class d extends big<c.b> implements c.a {
    @Override // com.mimikko.user.function.skin.c.a
    public void aBX() {
        ((c.b) this.cWJ).fA(bja.auY().avd());
    }

    @Override // com.mimikko.user.function.skin.c.a
    public void aCc() {
        final Context applicationContext = ((c.b) this.cWJ).getContext().getApplicationContext();
        if (bma.aCU().Xq()) {
            com.mimikko.user.theme.a.a(((c.b) this.cWJ).getContext(), com.mimikko.user.theme.a.hl(((c.b) this.cWJ).getContext()), new a.InterfaceC0105a() { // from class: com.mimikko.user.function.skin.-$$Lambda$d$0YYRITuj2seqybXh40jdkvTlPZE
                @Override // com.mimikko.user.theme.a.InterfaceC0105a
                public final void onResult(boolean z) {
                    d.this.q(applicationContext, z);
                }
            });
        } else {
            bja.auY().gz(((c.b) this.cWJ).getContext());
            ((c.b) this.cWJ).aCa();
            bjl.avl().avm();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void q(Context context, boolean z) {
        bht.ad(context, context.getString(z ? b.q.msg_change_skin_success : b.q.msg_change_skin_fail));
        bja.auY().gz(((c.b) this.cWJ).getContext());
        ((c.b) this.cWJ).aCa();
        bjl.avl().avm();
    }
}
