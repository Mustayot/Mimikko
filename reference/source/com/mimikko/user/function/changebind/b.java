package com.mimikko.user.function.changebind;

import com.mimikko.common.config.enums.LoginType;
import com.mimikko.common.network.c;
import com.mimikko.user.b;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.function.changebind.a;
import def.bhi;
import def.bhl;
import def.big;
import def.blo;
import def.bma;

/* compiled from: ChangeBindPresenter.java */
/* loaded from: classes2.dex */
public class b extends big<a.b> implements a.InterfaceC0091a {
    blo dmG;
    private c<Void> dmH;
    private c<UserEntity> dmZ;
    private String type;

    @Override // com.mimikko.user.function.changebind.a.InterfaceC0091a
    public void kp(String str) {
        this.type = str;
        acl();
    }

    @Override // com.mimikko.user.function.changebind.a.InterfaceC0091a
    public void h(String str, String str2, String str3) {
        if (bhl.ij(str2) || bhl.ij(str3)) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.q.msg_empty));
            return;
        }
        if (str2.equals(str3)) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.q.msg_info_same));
            return;
        }
        if (str.equals(LoginType.MOBILE_PHONE.name())) {
            if (!bhi.ir(str2) || !bhi.ir(str3)) {
                ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.q.msg_info_regex_wrong_phone));
                return;
            } else {
                com.mimikko.common.network.a.a(this.dmG.ln(str3), this.dmH);
                return;
            }
        }
        if (str.equals(LoginType.EMAIL.name())) {
            if (!bhi.is(str2) || !bhi.is(str3)) {
                ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.q.msg_info_regex_wrong_email));
            } else {
                com.mimikko.common.network.a.a(this.dmG.lr(str3), this.dmH);
            }
        }
    }

    @Override // com.mimikko.user.function.changebind.a.InterfaceC0091a
    public void c(String str, String str2, String str3, String str4) {
        if (bhl.ij(str2) || bhl.ij(str3) || bhl.ij(str4)) {
            ((a.b) this.cWJ).fB(bhl.J(((a.b) this.cWJ).getContext(), b.q.msg_empty));
        } else if (str.equals(LoginType.MOBILE_PHONE.name())) {
            com.mimikko.common.network.a.a(this.dmG.m(str3, str2, str4), this.dmZ);
        } else if (str.equals(LoginType.EMAIL.name())) {
            com.mimikko.common.network.a.a(this.dmG.l(str3, str2, str4), this.dmZ);
        }
    }

    private void acl() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(((a.b) this.cWJ).getContext()).create(blo.class);
        azL();
        azK();
    }

    private void azK() {
        this.dmZ = new c<UserEntity>(((a.b) this.cWJ).getContext()) { // from class: com.mimikko.user.function.changebind.b.1
            @Override // com.mimikko.common.network.c
            public void onStart() {
                b.this.cWK.add(XI());
                if (b.this.cWJ != null) {
                    ((a.b) b.this.cWJ).fm(true);
                }
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                if (b.this.a(b.this.type, userEntity)) {
                    if (b.this.cWJ != null) {
                        ((a.b) b.this.cWJ).fB(bhl.J(((a.b) b.this.cWJ).getContext(), b.q.msg_change_bind_success));
                    }
                    ((a.b) b.this.cWJ).azJ();
                } else if (b.this.cWJ != null) {
                    ((a.b) b.this.cWJ).fm(false);
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z || b.this.cWJ == null) {
                    return;
                }
                ((a.b) b.this.cWJ).fm(false);
            }
        };
    }

    private void azL() {
        this.dmH = new c<Void>(((a.b) this.cWJ).getContext()) { // from class: com.mimikko.user.function.changebind.b.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                b.this.cWK.add(XI());
                if (b.this.cWJ != null) {
                    ((a.b) b.this.cWJ).fl(false);
                }
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r3) {
                if (b.this.cWJ != null) {
                    ((a.b) b.this.cWJ).fB(bhl.J(((a.b) b.this.cWJ).getContext(), b.q.send_verify_code_success));
                    ((a.b) b.this.cWJ).azI();
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z || b.this.cWJ == null) {
                    return;
                }
                ((a.b) b.this.cWJ).fl(true);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(String str, UserEntity userEntity) {
        if (str.equals(LoginType.MOBILE_PHONE.name())) {
            return bma.aCU().lG(userEntity.getPhonenum());
        }
        if (str.equals(LoginType.EMAIL.name())) {
            return bma.aCU().lF(userEntity.getEmail());
        }
        return false;
    }
}
