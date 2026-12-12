package com.mimikko.user.function.feedback.replenish;

import android.text.TextUtils;
import com.mimikko.user.b;
import com.mimikko.user.function.feedback.edit.a;
import com.mimikko.user.function.feedback.edit.d;
import com.mimikko.user.function.feedback.replenish.a;
import def.bgl;
import def.ib;
import def.is;
import def.jr;
import java.util.List;

/* compiled from: FeedbackRelenishPresenter.java */
/* loaded from: classes2.dex */
public class b extends d implements a.InterfaceC0093a {
    private static final String TAG = "FeedbackRelenishPresenter";
    com.mimikko.common.network.c<Void> dpk;

    @Override // com.mimikko.user.function.feedback.edit.d, com.mimikko.user.function.feedback.edit.a.InterfaceC0092a
    public void ZQ() {
        super.ZQ();
        aAv();
    }

    private void aAv() {
        this.dpk = new com.mimikko.common.network.c<Void>(((a.b) this.cWJ).getContext()) { // from class: com.mimikko.user.function.feedback.replenish.b.1
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r4) {
                bgl.d(b.TAG, " initFeedbackRelenishObserver onSuccess is " + r4);
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                bgl.d(b.TAG, " initFeedbackRelenishObserver onEnd is " + z);
                ((a.b) b.this.cWJ).fn(z);
                if (b.this.cWJ != null) {
                    ((a.b) b.this.cWJ).axt();
                }
            }
        };
    }

    @Override // com.mimikko.user.function.feedback.replenish.a.InterfaceC0093a
    public void H(String str, int i) {
        if (TextUtils.isEmpty(str) || str.length() < 12) {
            ((a.b) this.cWJ).fB(((a.b) this.cWJ).getContext().getString(b.q.msg_feedback_content));
            return;
        }
        if (ib.c(this.doO).d(new jr() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$b$9RFMOXporgicfuPdHYWfHgz4gFg
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean n;
                n = b.n((com.mimikko.user.function.feedback.edit.c) obj);
                return n;
            }
        }).vf().isPresent()) {
            ((a.b) this.cWJ).fB(((a.b) this.cWJ).getContext().getString(b.q.msg_feedback_not_request_annex));
            return;
        }
        if (this.cWJ != 0) {
            ((a.b) this.cWJ).ach();
        }
        List<String> ve = ib.c(this.doO).d(new jr() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$b$BFCsc4Z_twNFMO_wFGovyUc9IYE
            @Override // def.jr
            public final boolean test(Object obj) {
                boolean m;
                m = b.m((com.mimikko.user.function.feedback.edit.c) obj);
                return m;
            }
        }).j(new is() { // from class: com.mimikko.user.function.feedback.replenish.-$$Lambda$b$JvnSnGqKA11hiSt8Q19B266a5S8
            @Override // def.is
            public final Object apply(Object obj) {
                String aAj;
                aAj = ((com.mimikko.user.function.feedback.edit.c) obj).aAj();
                return aAj;
            }
        }).ve();
        bgl.d(TAG, " requestRelenishSuggest issueId = " + i + " content = " + str + " files = " + ve.toString());
        com.mimikko.common.network.a.a(this.dmn.a(ve, str, i), this.dpk, ((a.b) this.cWJ).agL());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean n(com.mimikko.user.function.feedback.edit.c cVar) {
        return cVar.getItemType() == 1 && cVar.aAg();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean m(com.mimikko.user.function.feedback.edit.c cVar) {
        return cVar.getItemType() == 1 && !TextUtils.isEmpty(cVar.aAj());
    }
}
