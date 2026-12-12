package com.mimikko.user.function.login;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.text.TextUtils;
import com.mimikko.common.config.enums.LoginType;
import com.mimikko.common.network.ErrorCode;
import com.mimikko.common.network.a;
import com.mimikko.common.utils.e;
import com.mimikko.common.utils.f;
import com.mimikko.mimikkoui.servant_service.IServantService;
import com.mimikko.user.b;
import com.mimikko.user.beans.MultiTypeLoginForm;
import com.mimikko.user.beans.OAuthPayload;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.models.UserEntity;
import com.mimikko.user.enums.AuthType;
import com.mimikko.user.function.login.a;
import com.mimikko.user.function.login.b;
import com.mimikko.user.theme.ThemeInfo;
import com.mimikko.user.theme.a;
import com.umeng.socialize.UMAuthListener;
import com.umeng.socialize.UMShareAPI;
import com.umeng.socialize.bean.SHARE_MEDIA;
import def.bgl;
import def.bgw;
import def.bhi;
import def.bhj;
import def.big;
import def.bja;
import def.bjm;
import def.bjn;
import def.bjo;
import def.bkm;
import def.blo;
import def.blv;
import def.bma;
import def.bmd;
import def.yt;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.schedulers.Schedulers;
import java.util.Map;

/* compiled from: LoginPresenter.java */
/* loaded from: classes2.dex */
public class b extends big<a.InterfaceC0096a> implements a.b {
    private blo dmn;
    private yt<LoginType> dql;
    private a dqm;
    private com.mimikko.common.network.c<UserEntity> dqo;
    private com.mimikko.common.network.c<UserEntity> dqp;
    private com.mimikko.common.network.c<com.mimikko.common.bean.c<UserInformation>> dqq;
    private UMAuthListener dqr;
    private final String TAG = "LoginPresenter";
    private LoginType dqk = null;
    private OAuthPayload dqn = null;

    @Override // com.mimikko.user.function.login.a.b
    public void init() {
        acl();
        this.dql = bjo.gH(((a.InterfaceC0096a) this.cWJ).getContext()).d(bjn.cYk, LoginType.class);
    }

    @Override // com.mimikko.user.function.login.a.b
    public void a(String str, String str2, OAuthPayload oAuthPayload) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            if (this.cWJ != 0) {
                ((a.InterfaceC0096a) this.cWJ).fB(((a.InterfaceC0096a) this.cWJ).getContext().getString(b.q.login_account_pwd_not_null));
            }
        } else {
            this.dqn = oAuthPayload;
            this.dqk = kL(str);
            c.aAP().kM(str);
            com.mimikko.common.network.a.a(this.dmn.d(new a.b(new MultiTypeLoginForm(str, f.eE(str2))).XH()), this.dqo, ((a.InterfaceC0096a) this.cWJ).agL());
        }
    }

    @Override // com.mimikko.user.function.login.a.b
    public void c(final SHARE_MEDIA share_media) {
        if (this.cWJ != 0) {
            Observable.just(share_media).compose(e.f((Activity) ((a.InterfaceC0096a) this.cWJ).getContext(), "android.permission.ACCESS_WIFI_STATE")).compose(((a.InterfaceC0096a) this.cWJ).agL()).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$b$f0cXcy_zUP0YDMGinUp_lsiGAkU
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.this.a(share_media, (Boolean) obj);
                }
            }, new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((Throwable) obj).printStackTrace();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(SHARE_MEDIA share_media, Boolean bool) throws Exception {
        if (bool.booleanValue()) {
            UMShareAPI.get(((a.InterfaceC0096a) this.cWJ).getContext()).getPlatformInfo((Activity) ((a.InterfaceC0096a) this.cWJ).getContext(), share_media, this.dqr);
        }
    }

    @Override // com.mimikko.user.function.login.a.b
    public void b(OAuthPayload oAuthPayload) {
        com.mimikko.common.network.a.a(this.dmn.c(com.mimikko.common.network.a.a(oAuthPayload).XH()), this.dqo);
    }

    private void acl() {
        this.dmn = (blo) com.mimikko.common.network.a.cl(((a.InterfaceC0096a) this.cWJ).getContext()).create(blo.class);
        aAK();
        aAL();
        aAM();
        aAN();
        this.dqm = new a(((a.InterfaceC0096a) this.cWJ).getContext());
    }

    private void aAG() {
        if (this.cWJ == 0) {
            return;
        }
        if (this.dqn == null) {
            ((a.InterfaceC0096a) this.cWJ).fB(((a.InterfaceC0096a) this.cWJ).getContext().getString(b.q.login_success));
            ((a.InterfaceC0096a) this.cWJ).aAG();
        } else {
            ((a.InterfaceC0096a) this.cWJ).fB(((a.InterfaceC0096a) this.cWJ).getContext().getString(b.q.bind_success));
            ((a.InterfaceC0096a) this.cWJ).aAG();
        }
        this.dql.set(this.dqk);
        bma.aCU().aDa();
    }

    /* JADX INFO: Access modifiers changed from: private */
    @SuppressLint({"CheckResult"})
    public void a(UserInformation userInformation) {
        final Context applicationContext = ((a.InterfaceC0096a) this.cWJ).getContext().getApplicationContext();
        ThemeInfo aCZ = bma.aCU().aCZ();
        ThemeInfo themeInfo = new ThemeInfo(userInformation.getThemeTypeId(), userInformation.getFuzziness(), userInformation.getTransparency(), userInformation.getBackgroundUrl(), userInformation.getThemeColor());
        bgl.d("LoginPresenter", " toUseTheme localThemeInfo : " + aCZ.toString() + " serverThemeInfo : " + themeInfo.toString());
        try {
            Color.parseColor(bkm.dbu + Integer.toHexString(themeInfo.getPrimaryColor()));
        } catch (Exception e) {
            e.printStackTrace();
            bgl.e("LoginPresenter", " toUseTheme ,", e);
            themeInfo.pt(aCZ.getPrimaryColor());
        }
        if (!themeInfo.aCP()) {
            if (TextUtils.isEmpty(themeInfo.getImageUrl())) {
                aAG();
                return;
            }
            Observable.just(themeInfo.getImageUrl()).map(new Function() { // from class: com.mimikko.user.function.login.-$$Lambda$b$GOO5wEgZK11qc6c1wh-6EcHrK90
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    Bitmap am;
                    am = b.am(applicationContext, (String) obj);
                    return am;
                }
            }).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$b$Awy2bIm5g3JWVuHI19aC7O08NhU
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.this.K((Bitmap) obj);
                }
            }, new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$b$6xGYdWt1WgK5hsyTbQjVreZQeQY
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    ((Throwable) obj).printStackTrace();
                }
            });
            com.mimikko.user.theme.a.a(applicationContext, themeInfo);
            aAG();
            return;
        }
        if (aCZ.aCP()) {
            aAG();
        } else if (!bgw.ii(aCZ.getImageUrl())) {
            aAG();
        } else {
            bgl.d("LoginPresenter", "toUseTheme: upload custom theme");
            com.mimikko.user.theme.a.a(applicationContext, aCZ, new a.InterfaceC0105a() { // from class: com.mimikko.user.function.login.-$$Lambda$b$BlcGBv5ojX4Bc-99FxYBKHMep9I
                @Override // com.mimikko.user.theme.a.InterfaceC0105a
                public final void onResult(boolean z) {
                    b.this.fw(z);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Bitmap am(Context context, String str) throws Exception {
        return bja.auY().ag(context, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void K(Bitmap bitmap) throws Exception {
        bja.auY().d(((a.InterfaceC0096a) this.cWJ).getContext(), bitmap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void fw(boolean z) {
        aAG();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reset() {
        this.cWK.clear();
        if (this.cWJ != 0) {
            ((a.InterfaceC0096a) this.cWJ).aAH();
        }
    }

    private LoginType kL(String str) {
        if (bhi.is(str)) {
            return LoginType.EMAIL;
        }
        if (bhi.ir(str)) {
            return LoginType.MOBILE_PHONE;
        }
        return LoginType.ACCOUNT;
    }

    /* compiled from: LoginPresenter.java */
    /* renamed from: com.mimikko.user.function.login.b$1, reason: invalid class name */
    class AnonymousClass1 extends com.mimikko.common.network.c<UserEntity> {
        AnonymousClass1(Context context) {
            super(context);
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            b.this.cWK.add(XI());
            if (b.this.cWJ != null) {
                ((a.InterfaceC0096a) b.this.cWJ).fv(true);
            }
        }

        @Override // com.mimikko.common.network.c
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(UserEntity userEntity) {
            bgl.d("LoginPresenter", "loginObserver onSuccess: userEntity=" + userEntity);
            bmd.ht(((a.InterfaceC0096a) b.this.cWJ).getContext());
            bma.aCU().h(userEntity).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$b$1$K2ROWTUSJ0n0FKN6w1szgjwUxb8
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.AnonymousClass1.this.b((UserEntity) obj);
                }
            });
            if (b.this.dqn != null) {
                com.mimikko.common.network.a.a(b.this.dmn.k(b.this.dqn.getAuthType().getTypeName(), b.this.dqn.getOpenId(), b.this.dqn.getAccessToken()), b.this.dqp, ((a.InterfaceC0096a) b.this.cWJ).agL());
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void b(UserEntity userEntity) throws Exception {
            com.mimikko.common.network.a.a(b.this.dmn.aCD(), b.this.dqq, ((a.InterfaceC0096a) b.this.cWJ).agL());
        }

        @Override // com.mimikko.common.network.c, io.reactivex.Observer
        public void onError(Throwable th) {
            super.onError(th);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            if (z) {
                return;
            }
            b.this.reset();
        }
    }

    private void aAK() {
        if (this.dqo == null) {
            this.dqo = new AnonymousClass1(((a.InterfaceC0096a) this.cWJ).getContext());
        }
    }

    private void aAL() {
        this.dqp = new com.mimikko.common.network.c<UserEntity>(((a.InterfaceC0096a) this.cWJ).getContext()) { // from class: com.mimikko.user.function.login.b.2
            @Override // com.mimikko.common.network.c
            public void onStart() {
                b.this.cWK.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(UserEntity userEntity) {
                if (b.this.dqn.getAuthType().getTypeName().equals(AuthType.QQ.getTypeName())) {
                    bma.aCU().lE(userEntity.getQqOpenid());
                    b.this.dqk = LoginType.QQ;
                } else {
                    bma.aCU().lD(userEntity.getWxOpenid());
                    b.this.dqk = LoginType.WEIXIN;
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                b.this.reset();
            }
        };
    }

    private void aAM() {
        this.dqq = new com.mimikko.common.network.c<com.mimikko.common.bean.c<UserInformation>>(((a.InterfaceC0096a) this.cWJ).getContext()) { // from class: com.mimikko.user.function.login.b.3
            @Override // com.mimikko.common.network.c
            public void onStart() {
                b.this.cWK.add(XI());
            }

            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<UserInformation> cVar) {
                bgl.d("LoginPresenter", "UserInformationOberver onSuccess=" + cVar.getValue());
                UserInformation value = cVar.getValue();
                if (b.this.cWJ != null) {
                    bma.aCU().f(cVar.getValue());
                    IServantService iServantService = (IServantService) bhj.ac(IServantService.class);
                    if (iServantService != null) {
                        bgl.d("LoginPresenter", "requestLoginServantData...");
                        iServantService.requestLoginServantData();
                    }
                    b.this.a(value);
                }
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                if (z) {
                    return;
                }
                b.this.reset();
            }
        };
    }

    private void aAN() {
        this.dqr = new UMAuthListener() { // from class: com.mimikko.user.function.login.b.4
            @Override // com.umeng.socialize.UMAuthListener
            public void onStart(SHARE_MEDIA share_media) {
                if (b.this.cWJ != null) {
                    ((a.InterfaceC0096a) b.this.cWJ).fv(true);
                }
            }

            @Override // com.umeng.socialize.UMAuthListener
            public void onComplete(SHARE_MEDIA share_media, int i, Map<String, String> map) {
                String str = map.get("access_token");
                String str2 = map.get("openid");
                bgl.d("LoginPresenter", " initUMAuthListener onComplete accessToken = " + str + " openid = " + str2);
                AuthType e = blv.e(share_media);
                if (e != null) {
                    b.this.dqk = e.getTypeName().equals(AuthType.QQ.getTypeName()) ? LoginType.QQ : LoginType.WEIXIN;
                    OAuthPayload oAuthPayload = new OAuthPayload(e, str2, str);
                    b.this.dqm.c(oAuthPayload);
                    com.mimikko.common.network.a.a(b.this.dmn.e(com.mimikko.common.network.a.a(oAuthPayload).XH()), b.this.dqm, ((a.InterfaceC0096a) b.this.cWJ).agL());
                }
            }

            @Override // com.umeng.socialize.UMAuthListener
            public void onError(SHARE_MEDIA share_media, int i, Throwable th) {
                bjm.e("LoginPresenter", "i=" + i + ", throwable=" + th.getCause());
                if (b.this.cWJ != null) {
                    ((a.InterfaceC0096a) b.this.cWJ).fB(((a.InterfaceC0096a) b.this.cWJ).getContext().getString(b.q.oauth_failed));
                    ((a.InterfaceC0096a) b.this.cWJ).aAH();
                }
            }

            @Override // com.umeng.socialize.UMAuthListener
            public void onCancel(SHARE_MEDIA share_media, int i) {
                b.this.reset();
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* compiled from: LoginPresenter.java */
    class a extends com.mimikko.common.network.c<UserEntity> {
        private OAuthPayload dpO;

        a(Context context) {
            super(context);
        }

        public OAuthPayload aAO() {
            return this.dpO;
        }

        public void c(OAuthPayload oAuthPayload) {
            this.dpO = oAuthPayload;
        }

        @Override // com.mimikko.common.network.c
        public void onStart() {
            b.this.cWK.add(XI());
        }

        @Override // com.mimikko.common.network.c
        @SuppressLint({"CheckResult"})
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onSuccess(UserEntity userEntity) {
            bgl.d("LoginPresenter", " OAuthObserver onSuccess userEntity = " + userEntity);
            bma.aCU().h(userEntity).subscribe(new Consumer() { // from class: com.mimikko.user.function.login.-$$Lambda$b$a$jlC3F62TAHSWvoCQCrks0trwz0s
                @Override // io.reactivex.functions.Consumer
                public final void accept(Object obj) {
                    b.a.this.b((UserEntity) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void b(UserEntity userEntity) throws Exception {
            com.mimikko.common.network.a.a(b.this.dmn.aCD(), b.this.dqq);
        }

        @Override // com.mimikko.common.network.c
        public void a(ErrorCode.Error error) {
            if (error != ErrorCode.Error.NO_USER || this.dpO == null || b.this.cWJ == null) {
                return;
            }
            ((a.InterfaceC0096a) b.this.cWJ).a(this.dpO);
        }

        @Override // com.mimikko.common.network.c, io.reactivex.Observer
        public void onError(Throwable th) {
            super.onError(th);
        }

        @Override // com.mimikko.common.network.c
        public void cE(boolean z) {
            if (z) {
                return;
            }
            b.this.reset();
        }
    }
}
