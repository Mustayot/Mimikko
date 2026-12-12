package com.mimikko.user.function.safecenter;

import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import com.mimikko.common.config.enums.LoginType;
import com.mimikko.common.network.c;
import com.mimikko.user.b;
import com.mimikko.user.beans.LoginMode;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.enums.AuthType;
import com.mimikko.user.enums.VerifyType;
import com.mimikko.user.function.safecenter.a;
import com.mimikko.user.function.safecenter.b;
import com.umeng.socialize.UMAuthListener;
import com.umeng.socialize.UMShareAPI;
import com.umeng.socialize.bean.SHARE_MEDIA;
import def.big;
import def.bjn;
import def.bjo;
import def.blo;
import def.blv;
import def.bma;
import def.yt;
import io.reactivex.Observable;
import io.reactivex.ObservableSource;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: SecurityCenterPresenter.java */
/* loaded from: classes2.dex */
public class b extends big<a.b> implements a.InterfaceC0100a {
    private blo dmG;
    private c<UserEntity> dqp;
    private yt<LoginType> dsZ;
    private Pattern dtb;
    private UserEntity dsY = bma.aCU().aCW();
    private List<LoginMode> dta = new ArrayList();

    @Override // com.mimikko.user.function.safecenter.a.InterfaceC0100a
    public void ZQ() {
        this.dmG = (blo) com.mimikko.common.network.a.cl(((a.b) this.cWJ).getContext()).create(blo.class);
        this.dtb = Pattern.compile("错误信息：(\\S+)");
        this.dsZ = bjo.gH(((a.b) this.cWJ).getContext()).a(bjn.cYk, (String) LoginType.ACCOUNT, (Class<String>) LoginType.class);
        c(this.dsY);
        aAL();
    }

    /* compiled from: SecurityCenterPresenter.java */
    /* renamed from: com.mimikko.user.function.safecenter.b$1, reason: invalid class name */
    class AnonymousClass1 extends c<UserEntity> {
        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
        }

        AnonymousClass1(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            b.this.cWK.add(XI());
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(UserEntity userEntity) {
            ((a.b) b.this.cWJ).fB(b.this.pf(b.q.bind_success));
            b.this.dsY.setQqOpenid(userEntity.getQqOpenid());
            b.this.dsY.setWxOpenid(userEntity.getWxOpenid());
            Observable.just(b.this.dsY).flatMap(new Function() { // from class: com.mimikko.user.function.safecenter.-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    ObservableSource e;
                    e = b.AnonymousClass1.e((UserEntity) obj);
                    return e;
                }
            }).delay(500L, TimeUnit.MILLISECONDS).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.user.function.safecenter.-$$Lambda$b$1$xvLaBp4qlxLn4aM-Nqf62V9XcqA
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.AnonymousClass1.this.d((UserEntity) obj);
                }
            }, new Consumer() { // from class: com.mimikko.user.function.safecenter.-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((Throwable) obj).printStackTrace();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ ObservableSource e(UserEntity userEntity) throws Exception {
            return bma.aCU().g(userEntity).toObservable();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void d(UserEntity userEntity) throws Exception {
            b.this.c(userEntity);
        }
    }

    private void aAL() {
        this.dqp = new AnonymousClass1(((a.b) this.cWJ).getContext());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.mimikko.user.function.safecenter.a.InterfaceC0100a
    public void d(SHARE_MEDIA share_media) {
        UMShareAPI.get(((a.b) this.cWJ).getContext()).getPlatformInfo((Activity) this.cWJ, share_media, new UMAuthListener() { // from class: com.mimikko.user.function.safecenter.b.2
            @Override // com.umeng.socialize.UMAuthListener
            public void onCancel(SHARE_MEDIA share_media2, int i) {
            }

            @Override // com.umeng.socialize.UMAuthListener
            public void onStart(SHARE_MEDIA share_media2) {
            }

            @Override // com.umeng.socialize.UMAuthListener
            public void onComplete(SHARE_MEDIA share_media2, int i, Map<String, String> map) {
                String str = map.get("access_token");
                String str2 = map.get("openid");
                AuthType e = blv.e(share_media2);
                if (e != null) {
                    com.mimikko.common.network.a.a(b.this.dmG.k(e.getTypeName(), str2, str), b.this.dqp);
                }
            }

            @Override // com.umeng.socialize.UMAuthListener
            public void onError(SHARE_MEDIA share_media2, int i, Throwable th) {
                Matcher matcher = b.this.dtb.matcher(th.getMessage());
                if (matcher.find()) {
                    ((a.b) b.this.cWJ).kS(matcher.group(1));
                }
            }
        });
    }

    @Override // com.mimikko.user.function.safecenter.a.InterfaceC0100a
    public void kW(String str) {
        if (str.equals(AuthType.QQ.name()) || str.equals(AuthType.WEIXIN.name())) {
            if (!TextUtils.isEmpty(this.dsY.getPhonenum())) {
                ((a.b) this.cWJ).kU(str);
                return;
            } else if (!TextUtils.isEmpty(this.dsY.getEmail())) {
                ((a.b) this.cWJ).kT(str);
                return;
            } else {
                ((a.b) this.cWJ).aBG();
                ((a.b) this.cWJ).kS(((a.b) this.cWJ).getContext().getString(b.q.msg_not_bind_phone_email_not_unbind_qq_weixin));
                return;
            }
        }
        if (!TextUtils.isEmpty(this.dsY.getPhonenum()) && !TextUtils.isEmpty(this.dsY.getEmail())) {
            if (str.equals(VerifyType.PHONE.name())) {
                ((a.b) this.cWJ).kU(str);
                return;
            } else {
                if (str.equals(VerifyType.EMAIL.name())) {
                    ((a.b) this.cWJ).kT(str);
                    return;
                }
                return;
            }
        }
        ((a.b) this.cWJ).kS(((a.b) this.cWJ).getContext().getString(b.q.msg_not_together_unbind_phone_email));
    }

    @Override // com.mimikko.user.function.safecenter.a.InterfaceC0100a
    public void c(UserEntity userEntity) {
        if (userEntity == null) {
            return;
        }
        this.dsY = userEntity;
        aBM();
        aBL();
        aBK();
    }

    private void aBK() {
        for (int i = 0; i < this.dta.size(); i++) {
            LoginMode loginMode = this.dta.get(i);
            if (i == 0) {
                ((a.b) this.cWJ).b(loginMode);
            } else if (i == 1) {
                ((a.b) this.cWJ).c(loginMode);
            } else if (i == 2) {
                ((a.b) this.cWJ).d(loginMode);
            } else if (i == 3) {
                ((a.b) this.cWJ).e(loginMode);
            }
        }
    }

    private void aBL() {
        Iterator<LoginMode> it = this.dta.iterator();
        while (it.hasNext()) {
            LoginMode next = it.next();
            if (next.getType().equals(this.dsZ.get().name())) {
                ((a.b) this.cWJ).a(next);
                it.remove();
            }
        }
    }

    private void aBM() {
        this.dta.clear();
        this.dta.add(new LoginMode(pf(b.q.email), pg(b.h.ic_line_email), LoginType.EMAIL.name(), !TextUtils.isEmpty(this.dsY.getEmail())));
        this.dta.add(new LoginMode(pf(b.q.phone), pg(b.h.ic_line_phone), LoginType.MOBILE_PHONE.name(), !TextUtils.isEmpty(this.dsY.getPhonenum())));
        this.dta.add(new LoginMode(pf(b.q.qq), pg(b.h.ic_line_qq), LoginType.QQ.name(), !TextUtils.isEmpty(this.dsY.getQqOpenid())));
        this.dta.add(new LoginMode(pf(b.q.weixin), pg(b.h.ic_line_wechat), LoginType.WEIXIN.name(), !TextUtils.isEmpty(this.dsY.getWxOpenid())));
        this.dta.add(new LoginMode(pf(b.q.user_password), pg(b.h.ic_line_lock), LoginType.ACCOUNT.name(), true));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String pf(int i) {
        return ((a.b) this.cWJ).getContext().getString(i);
    }

    public Drawable pg(int i) {
        return ((a.b) this.cWJ).getContext().getResources().getDrawable(i);
    }
}
